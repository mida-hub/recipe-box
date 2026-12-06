#!/bin/bash
set -euo pipefail

# --- Configuration ---
PROJECT_ID="${PROJECT_ID:-recipe-box-474414}"
BUCKET="gs://firestore-backup-${PROJECT_ID}"
TIMESTAMP=$(date +%Y%m%d-%H%M%S)
BACKUP_URI="${BUCKET}/${TIMESTAMP}"

# --- Export Firestore ---
echo "Exporting Firestore database (project: ${PROJECT_ID})..."
echo "Destination: ${BACKUP_URI}"

gcloud firestore export "${BACKUP_URI}" --project="${PROJECT_ID}"

echo "----------------------------------------"
echo "Backup complete."
echo "Location: ${BACKUP_URI}"
echo ""
echo "To restore from this backup:"
echo "  gcloud firestore import ${BACKUP_URI} --project=${PROJECT_ID}"
echo "----------------------------------------"
