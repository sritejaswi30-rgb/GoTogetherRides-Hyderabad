import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class RideEndpoint extends Endpoint {
  List<(double, double)> _decodePolyline(String encoded) {
    var index = 0;
    var latitude = 0;
    var longitude = 0;
    final points = <(double, double)>[];

    int readDelta() {
      var result = 0;
      var shift = 0;
      while (true) {
        if (index >= encoded.length || shift > 30) {
          throw const FormatException('Invalid encoded polyline');
        }
        final value = encoded.codeUnitAt(index++) - 63;
        if (value < 0 || value > 63) {
          throw const FormatException('Invalid encoded polyline');
        }
        result |= (value & 31) << shift;
        if (value < 32) break;
        shift += 5;
      }
      return (result & 1) != 0 ? ~(result >> 1) : result >> 1;
    }

    while (index < encoded.length) {
      latitude += readDelta();
      longitude += readDelta();
      final lat = latitude / 100000;
      final lng = longitude / 100000;
      if (lat.abs() > 90 || lng.abs() > 180) {
        throw const FormatException('Invalid polyline coordinates');
      }
      points.add((lat, lng));
    }
    if (points.length < 2) {
      throw const FormatException('A route requires at least two points');
    }
    return points;
  }

  Future<RideOffer> createRideOffer(Session session, RideOffer offer) async {
    final points = _decodePolyline(offer.encodedPolyline);
    final wkt = 'LINESTRING(${points.map((p) => '${p.$2} ${p.$1}').join(',')})';
    await session.db.unsafeExecute('CREATE EXTENSION IF NOT EXISTS postgis');
    await session.db.unsafeExecute(
      'ALTER TABLE ride_offers ADD COLUMN IF NOT EXISTS route_geog GEOGRAPHY(LineString, 4326)',
    );
    return session.db.transaction((transaction) async {
      final saved = await RideOffer.db.insertRow(session, offer, transaction: transaction);
      await session.db.unsafeExecute(
        'UPDATE ride_offers SET route_geog = ST_GeogFromText(@wkt) WHERE id = @id',
        parameters: QueryParameters.named({'wkt': wkt, 'id': saved.id}),
        transaction: transaction,
      );
      return saved;
    });
  }

  Future<List<RideOffer>> searchMatchingRides(
    Session session, {
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    required DateTime preferredTime,
    bool womenOnly = false,
  }) async {
    if (!pickupLat.isFinite || !pickupLng.isFinite ||
        !dropLat.isFinite || !dropLng.isFinite ||
        pickupLat.abs() > 90 || dropLat.abs() > 90 ||
        pickupLng.abs() > 180 || dropLng.abs() > 180) {
      throw ArgumentError('Invalid coordinates');
    }
    final result = await session.db.unsafeQuery(
      '''
      SELECT id FROM ride_offers
      WHERE ST_DWithin(route_geog, ST_SetSRID(ST_MakePoint(@pickupLng, @pickupLat), 4326)::geography, 800)
        AND ST_DWithin(route_geog, ST_SetSRID(ST_MakePoint(@dropLng, @dropLat), 4326)::geography, 800)
        AND ST_LineLocatePoint(route_geog::geometry, ST_SetSRID(ST_MakePoint(@pickupLng, @pickupLat), 4326))
          < ST_LineLocatePoint(route_geog::geometry, ST_SetSRID(ST_MakePoint(@dropLng, @dropLat), 4326))
        AND status = 'scheduled' AND "availableSeats" > 0
        AND "departureTime" BETWEEN @earliest AND @latest
        AND (NOT @womenOnly OR "womenOnly" = true)
      ORDER BY "departureTime"
      ''',
      parameters: QueryParameters.named({
        'pickupLat': pickupLat,
        'pickupLng': pickupLng,
        'dropLat': dropLat,
        'dropLng': dropLng,
        'earliest': preferredTime.toUtc().subtract(const Duration(minutes: 20)),
        'latest': preferredTime.toUtc().add(const Duration(minutes: 20)),
        'womenOnly': womenOnly,
      }),
    );
    final rides = <RideOffer>[];
    for (final row in result) {
      final ride = await RideOffer.db.findById(session, row[0] as int);
      if (ride != null) rides.add(ride);
    }
    return rides;
  }
}
