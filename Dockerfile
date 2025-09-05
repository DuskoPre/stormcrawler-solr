FROM ubuntu:18.04

# Set environment variables
ENV STORM_VERSION=1.2.2
ENV STORMCRAWLER_VERSION=1.14
ENV JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
ENV PATH=$PATH:$JAVA_HOME/bin

# Install dependencies
RUN apt-get update && \
    apt-get install -y \
    openjdk-8-jdk \
    maven \
    wget \
    git \
    netcat-openbsd \
    procps && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Install Apache Storm
RUN wget https://archive.apache.org/dist/storm/apache-storm-${STORM_VERSION}/apache-storm-${STORM_VERSION}.tar.gz && \
    tar -xzf apache-storm-${STORM_VERSION}.tar.gz && \
    mv apache-storm-${STORM_VERSION} /opt/storm && \
    rm apache-storm-${STORM_VERSION}.tar.gz

# Set Storm environment variables
ENV STORM_HOME=/opt/storm
ENV PATH=$PATH:$STORM_HOME/bin

# Create working directory
WORKDIR /app

# Create StormCrawler project using Maven archetype
RUN mvn archetype:generate \
    -DarchetypeGroupId=com.digitalpebble.stormcrawler \
    -DarchetypeArtifactId=storm-crawler-archetype \
    -DarchetypeVersion=${STORMCRAWLER_VERSION} \
    -DgroupId=com.dipe \
    -DartifactId=solrDemo \
    -Dversion=1.0-SNAPSHOT \
    -Dpackage=com.dipe \
    -DinteractiveMode=false

# Add Solr dependency to pom.xml
WORKDIR /app/solrDemo
RUN sed -i '/<dependencies>/a \
    <dependency>\
        <groupId>com.digitalpebble.stormcrawler</groupId>\
        <artifactId>storm-crawler-solr</artifactId>\
        <version>${stormcrawler.version}</version>\
    </dependency>' pom.xml

# Build the project
RUN mvn clean package

# Copy initialization script
COPY scripts/init-crawler.sh /app/init-crawler.sh
RUN chmod +x /app/init-crawler.sh

# Copy configuration files
COPY crawler-config/ /app/solrDemo/

# Expose ports
EXPOSE 3772 3773 6620

# Start script
CMD ["/app/init-crawler.sh"]
