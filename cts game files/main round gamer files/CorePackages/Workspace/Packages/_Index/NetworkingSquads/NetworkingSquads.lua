-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingSquads.NetworkingSquads
-- Decompile time: 0.72 ms

local createRequestThunks = require(script.createRequestThunks)
local networkingSquadTypes = require(script.networkingSquadTypes)

return {
    ["jest.config"] = script["jest.config"],
    config = createRequestThunks,
    networkingSquadTypes = networkingSquadTypes,
}