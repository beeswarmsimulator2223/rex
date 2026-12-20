-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Presence
-- Decompile time: 0.45 ms

local Enums = require(script.Enums)
require(script.createPresenceStore)

local isPresenceInBuild = require(script.isPresenceInBuild)
local normalizePresenceRawData = require(script.normalizePresenceRawData)

return {
    PresenceStore = require(script.PresenceStore),
    PresenceEnums = Enums,
    isPresenceInBuild = isPresenceInBuild,
    normalizePresenceRawData = normalizePresenceRawData,
}