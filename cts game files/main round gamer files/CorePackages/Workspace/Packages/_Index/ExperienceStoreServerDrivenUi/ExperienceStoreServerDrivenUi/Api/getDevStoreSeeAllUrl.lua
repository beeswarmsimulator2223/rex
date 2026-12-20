-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Api.getDevStoreSeeAllUrl
-- Decompile time: 1.70 ms

local Parent = script:FindFirstAncestor("ExperienceStoreServerDrivenUi").Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = (require(Parent.Http)).Url
local SduiCapabilities = require(Parent.SduiSharedUtilities).SduiCapabilities
local FFlagLuaAppDevStoreSeeAllAdvertiseOpenGameItemDetails = require(Parent.SharedFlags).FFlagLuaAppDevStoreSeeAllAdvertiseOpenGameItemDetails
local u25 = UrlBuilder.new({path = "experience-store/v1beta1/universes/{universeId}/dev-store-see-all", base = Url.APIS_URL})

return function(a1)
    -- Line: 15
    -- upvalues: u25 (val), FFlagLuaAppDevStoreSeeAllAdvertiseOpenGameItemDetails (val), SduiCapabilities (val)
    -- upvalues: UrlBuilder (val)
    -- types: a1: string
    local v1 = u25({universeId = a1})
    local v2 = {}
    local v3 = {
        "CAPABILITY_SUPPORTS_FOUNDATION_BADGE_OVERMEDIA_LIGHT",
        "CAPABILITY_SUPPORTS_EXPERIENCE_STORE_PURCHASE_SURFACE",
    }

    if FFlagLuaAppDevStoreSeeAllAdvertiseOpenGameItemDetails then
        table.insert(v3, "CAPABILITY_SUPPORTS_OPEN_GAME_ITEM_DETAILS_ACTION")
    end

    SduiCapabilities.addToQueryParams(v2, v3)

    if next(v2) ~= nil then
        v1 = UrlBuilder.addQueryString(v1, v2)
    end

    return v1
end