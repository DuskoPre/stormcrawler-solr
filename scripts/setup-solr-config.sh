#!/bin/bash

# Wait for Solr to start
echo "Waiting for Solr to start..."
while ! curl -s http://localhost:8983/solr/admin/cores > /dev/null; do
  sleep 1
done

# Create cores if they don't exist
if [ ! -d "/var/solr/data/docs" ]; then
  echo "Creating docs core..."
  solr create_core -c docs -d /solr-config/docs
fi

if [ ! -d "/var/solr/data/metrics" ]; then
  echo "Creating metrics core..."
  solr create_core -c metrics -d /solr-config/metrics
fi

if [ ! -d "/var/solr/data/status" ]; then
  echo "Creating status core..."
  solr create_core -c status -d /solr-config/status
fi

echo "Solr cores created successfully!"
