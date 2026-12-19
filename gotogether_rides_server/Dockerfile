FROM dart:3.5.4 AS build
WORKDIR /app
COPY pubspec.* ./
RUN dart pub get
COPY . .
RUN dart pub get --offline
RUN dart compile exe bin/main.dart -o /app/server

FROM scratch
COPY --from=build /runtime/ /
WORKDIR /app
COPY --from=build /app/server /app/server
COPY --from=build /app/config /app/config
EXPOSE 8080 8081 8082
ENTRYPOINT ["/app/server"]
