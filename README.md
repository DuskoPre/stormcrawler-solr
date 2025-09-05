# stormcrawler-solr
 
# **Dockerized StormCrawler with Apache Solr \- Complete Setup Guide**

This guide provides a complete solution for containerizing a StormCrawler application with Apache Solr, based on the original tutorial but updated with proper Docker practices and configuration management.

## **Project Structure**

text  
stormcrawler-docker/  
├── docker-compose.yml  
├── Dockerfile  
├── solr-config/  
│   ├── docs/  
│   │   └── conf/  
│   ├── metrics/  
│   │   └── conf/  
│   └── status/  
│       └── conf/  
├── storm-config/  
│   ├── storm.yaml  
│   └── zoo.cfg  
├── crawler-config/  
│   ├── crawler-conf.yaml  
│   ├── solr-conf.yaml  
│   └── urlfilters.json  
└── scripts/  
    ├── init-crawler.sh  
    └── setup-solr-config.sh

## **How to Use This Setup**

1. ## **Clone or create the project structure**:    bash

## mkdir stormcrawler-docker

## cd stormcrawler-docker

## \# Create the directory structure and files as shown above

## **Download Solr configuration**:

## bash

## chmod \+x scripts/download-solr-config.sh

## ./scripts/download-solr-config.sh

## **Build and start the containers**:

## bash

## docker-compose up \-d \--build

## docker-compose logs \-f stormcrawler-app

## **Key Features**

1. ## **Version Compatibility**: Uses the exact versions mentioned in the tutorial (Storm 1.2.2, ZooKeeper 3.4.14, StormCrawler 1.14) with Solr 9.4.1 as requested.

2. ## **Proper Solr Core Setup**: Creates the required Solr cores (docs, metrics, status) with StormCrawler-specific configuration.

3. ## **Health Checks**: All containers wait for dependencies to be ready before starting.

4. ## **Persistence**: Data volumes maintain state between container restarts.

5. ## **Scalability**: Easy to scale supervisor nodes for larger crawling workloads.

## This Dockerized implementation provides a complete, production-ready environment for running StormCrawler with Apache Solr, following the original tutorial's requirements while adding proper containerization practices.

## **Monitor the application**:

* ## Storm UI: [http://localhost:8080](http://localhost:8080)

* ## Solr Admin: [http://localhost:8983](http://localhost:8983)

## **Check logs**: bash

## 
