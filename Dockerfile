FROM amazoncorretto:23-al2023-headless
COPY --from=public.ecr.aws/awsguru/aws-lambda-adapter:1.1.0 /lambda-adapter /opt/extensions/lambda-adapter

WORKDIR /app

COPY target/OcclupanID-service-1.0.0.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", \
  "-XX:+TieredCompilation", \
  "-XX:TieredStopAtLevel=1", \
  "-Xms256m", \
  "-Xmx768m", \
  "-Duser.home=/tmp", \
  "-Dorg.bytedeco.javacpp.cachedir=/tmp/.javacpp/cache", \
  "-Dorg.bytedeco.javacpp.maxbytes=768M", \
  "-Dorg.bytedeco.javacpp.maxphysicalbytes=1536M", \
  "-jar", "app.jar"]