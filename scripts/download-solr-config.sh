#!/bin/bash

# Configuration
STORMCRAWLER_VERSION="1.4"
CONFIG_DIR="solr-config"

# Create configuration directory
mkdir -p "${CONFIG_DIR}"

# Download StormCrawler
echo "Downloading StormCrawler ${STORMCRAWLER_VERSION}..."
wget -q "https://github.com/apache/stormcrawler/archive/refs/tags/${STORMCRAWLER_VERSION}.tar.gz" -O "stormcrawler-${STORMCRAWLER_VERSION}.tar.gz"

# Extract the archive
echo "Extracting StormCrawler..."
tar -xzf "stormcrawler-${STORMCRAWLER_VERSION}.tar.gz"

# Copy Solr configuration
echo "Copying Solr configuration..."
cp -r "stormcrawler-${STORMCRAWLER_VERSION}/external/solr/cores/"* "${CONFIG_DIR}/"

# Clean up
echo "Cleaning up..."
rm -rf "stormcrawler-${STORMCRAWLER_VERSION}.tar.gz" "stormcrawler-${STORMCRAWLER_VERSION}"

echo "Solr configuration has been copied to ${CONFIG_DIR}/"
