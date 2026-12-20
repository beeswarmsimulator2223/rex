-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GamePass.GamePassUrlBuilder
-- Decompile time: 1.42 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = Http.Url
local v1 = UrlBuilder.new({
    path = "game-passes/v1/universes/{universeId}/game-passes",
    query = "pageSize=50&passView=Full",
    base = Url.APIS_URL,
})
local u21 = UrlBuilder.new({path = "game-passes/v1/game-passes/{gamePassId}", base = Url.APIS_URL})

return {
    REVOKE_OWNERSHIP_ENDPOINT = "game-passes/v1/game-passes/...:revokeOwnership",
    buildGamePassesUrl = v1,
    buildRevokeOwnershipUrl = function(a1) -- Line: 29; upvalues: u21 (val); types: a1: string
        return (u21({gamePassId = a1})) .. ":revokeOwnership"
    end,
}