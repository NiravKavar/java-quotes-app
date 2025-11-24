# base image (os)
FROM eclipse-temurin:17-jdk-alpine

# working directory
WORKDIR app/

# copy file from your sytem to file
COPY src/Main.java /app/Main.java
COPY quotes.txt quotes.txt

# command for run java
RUN javac Main.java

# expose port where app run 
EXPOSE 8000

# run app
CMD ["java","Main"]


