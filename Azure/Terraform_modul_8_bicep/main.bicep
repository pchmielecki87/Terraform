@minLength(3)
@maxLength(24)
param name string
param location string = resourceGroup().location
param sku string = 'Standard_LRS'

resource sa 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: name
  location: location
  sku: { name: sku }
  kind: 'StorageV2'
  properties: { minimumTlsVersion: 'TLS1_2' }
}
output id string = sa.id
