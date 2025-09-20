#!/bin/bash

KAFKA_DATA_DIR="/var/lib/kafka/data"
CONFIG_FILE="/etc/kafka/kafka.properties"
CLUSTER_ID=${CLUSTER_ID:-"kraft-cluster-id"}

# Only format if directory is empty (not yet initialized)
if [ -z "$(ls -A $KAFKA_DATA_DIR/meta)" ]; then
  echo "📦 Formatting storage with cluster ID: $CLUSTER_ID"
  kafka-storage format --ignore-formatted --cluster-id "$CLUSTER_ID" --config "$CONFIG_FILE"
else
  echo "✅ Storage already formatted"
fi

# Start Kafka
exec /etc/confluent/docker/run
