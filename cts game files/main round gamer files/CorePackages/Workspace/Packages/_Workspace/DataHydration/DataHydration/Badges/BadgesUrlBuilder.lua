-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Badges.BadgesUrlBuilder
-- Decompile time: 1.07 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = Http.Url
local v1 = UrlBuilder.new({path = "v1/user/badges/", base = Url.BADGES_URL})()

return {
    buildBadgeRemoveUrl = function(a1) -- Line: 13; upvalues: UrlBuilder (val), Url (val); types: a1: string
        return UrlBuilder.new({path = "v1/user/badges/{assetId}", base = Url.BADGES_URL})({assetId = a1})
    end,
    BADGE_REMOVE_URL = v1,
}