#!/bin/bash

# Wait for ZooKeeper to be ready
echo "Waiting for ZooKeeper to start..."
while ! nc -z zookeeper 2181; do
  sleep 1
done

# Wait for Nimbus to be ready
echo "Waiting for Nimbus to start..."
while ! nc -z nimbus 6627; do
  sleep 1
done

# Wait for Solr to be ready
echo "Waiting for Solr to start..."
while ! curl -s http://solr:8983/solr/admin/cores > /dev/null; do
  sleep 1
done

# Check if Solr cores exist
if curl -s http://solr:8983/solr/admin/cores | grep -q '"name":"docs"'; then
  echo "Solr cores are ready."
else
  echo "ERROR: Solr cores not found. Please check Solr configuration."
  exit 1
fi

# Start the crawler
echo "Starting StormCrawler..."
cd /app/solrDemo
storm jar target/solrDemo-1.0-SNAPSHOT.jar org.apache.storm.flux.Flux --remote crawler.flux

# Keep the container running
tail -f /dev/null
