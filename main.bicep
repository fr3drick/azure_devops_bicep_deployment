@description('Prefix for the storage account name. Lowercase letters and numbers only; max 11 characters because a 13-character unique suffix is appended and storage account names are capped at 24.')
@minLength(1)
@maxLength(11)
param storagePrefix string = 'storage'

param location string = resourceGroup().location

var storageName = '${toLower(storagePrefix)}${uniqueString(resourceGroup().id)}'

resource storageaccount 'Microsoft.Storage/storageAccounts@2021-02-01' = {
    name: storageName
    location: location
    kind: 'StorageV2'
    sku: {
        name: 'Premium_LRS'
    }
}
