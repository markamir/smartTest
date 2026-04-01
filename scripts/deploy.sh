#!/bin/bash

set -e

RESOURCE_GROUP="rg-free-bicep-lab"
LOCATION="eastus"

echo "Creating resource group..."
az group create \
  --name $RESOURCE_GROUP \
  --location $LOCATION

echo "Deploying Bicep..."
az deployment group create \
  --resource-group $RESOURCE_GROUP \
  --template-file bicep/main.bicep

echo "Deployment complete."