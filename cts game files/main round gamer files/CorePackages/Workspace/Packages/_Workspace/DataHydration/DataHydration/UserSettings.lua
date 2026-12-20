-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UserSettings
-- Decompile time: 0.56 ms

require(script.UserSettingsStoreTypes)
return {
    createUserSettingsStore = require(script.createUserSettingsStore),
    getUserSettingsStore = require(script.getUserSettingsStore),
    fetchSettingsAndOptions = require(script.userSettingsRequests).fetchSettingsAndOptions,
}