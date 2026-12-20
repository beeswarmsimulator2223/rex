-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AvatarBackground.fetchAvatarBackground
-- Decompile time: 2.43 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)

require(script.Parent.AvatarBackgroundStoreTypes)

local function parseAvatarBackground(a1) -- Line: 18
    local avatarConfigurations = if typeof(a1) ~= "table" then nil else a1.avatarConfigurations
    local background = if typeof(avatarConfigurations) ~= "table" then
        nil
    else
        avatarConfigurations.background
    local backgroundAsset = if typeof(background) ~= "table" then nil else background.backgroundAsset
    local v1 = if typeof(backgroundAsset) ~= "table" then nil else tonumber(backgroundAsset.id)

    return {assetId = if not v1 then nil else if not (v1 > 0) then nil else v1}
end

return function(a1, a2)
    -- Line: 28
    -- upvalues: Http (val), HttpClient (val), parseAvatarBackground (val)
    -- types: a1: number, a2: table?
    local v1 = a2 or {}
    return HttpClient.asPromise(
        (HttpClient.fetch({
            method = "GET",
            analyticsKey = "avatar.avatar-background.get",
            network = v1.network,
            url = ("%*/v4/avatar/users/%*?selectionTypes=Background"):format(string.gsub(v1.baseUrl or Http.Url.AVATAR_URL, "/$", ""), a1),
            decode = parseAvatarBackground,
        }))
    )
end