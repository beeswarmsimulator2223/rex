-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AvatarInventory.fetchCurrentAvatar
-- Decompile time: 1.94 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)

require(script.Parent.AvatarInventoryStoreTypes)

local function parseCurrentAvatarResponse(a1) -- Line: 23
    if typeof(a1) ~= "table" then
        error("AvatarInventory: the current avatar response isn't an object")
    end

    local v1 = {playerAvatarType = a1.playerAvatarType or "R15"}
    local bodyColor3s = a1.bodyColor3s or {}
    v1.bodyColor3s = bodyColor3s
    local scales = a1.scales or {}
    v1.scales = scales
    local assets = a1.assets or {}
    v1.assets = assets
    local emotes = a1.emotes or {}
    v1.emotes = emotes

    return v1
end

return function(a1)
    -- Line: 37
    -- upvalues: Http (val), HttpClient (val), parseCurrentAvatarResponse (val)
    -- types: a1: table?
    local v1 = a1 or {}
    return HttpClient.asPromise(
        (HttpClient.fetch({
            method = "GET",
            analyticsKey = "avatar.avatar.get",
            network = v1.network,
            url = ("%*/v2/avatar/avatar"):format((string.gsub(v1.baseUrl or Http.Url.AVATAR_URL, "/$", ""))),
            decode = parseCurrentAvatarResponse,
        }))
    )
end