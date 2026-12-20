-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseConfiguration
-- Decompile time: 0.67 ms

local UniverseConfigurationStoreTypes = require(script.UniverseConfigurationStoreTypes)
return {
    PrivacyType = UniverseConfigurationStoreTypes.PrivacyType,
    getPrivacyTypeForAudiences = require(script.getPrivacyTypeForAudiences),
    createUniverseConfigurationStore = require(script.createUniverseConfigurationStore),
    getUniverseConfigurationStore = require(script.getUniverseConfigurationStore),
    UniverseConfigurationStoreTypes = UniverseConfigurationStoreTypes,
}