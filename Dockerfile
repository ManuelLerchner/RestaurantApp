FROM eclipse-temurin:17-jdk AS build
WORKDIR /app
COPY . .
RUN ./gradlew bootJar --no-daemon

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/build/libs/EIST22t02-Four0Four-1.0.0.jar app.jar
# RestaurantService reads the layouts from this path on disk, not from the jar.
COPY src/main/resources/restaurantLayouts src/main/resources/restaurantLayouts
ENV SPRING_DATASOURCE_URL=jdbc:h2:file:/data/restaurantDatabase.h2
VOLUME /data
CMD ["java", "-jar", "app.jar"]
