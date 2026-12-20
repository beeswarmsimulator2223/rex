-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.getExperienceDetailsUrl
-- Decompile time: 1.94 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = require(Parent.Http).Url
local SduiCapabilities = require(Parent.SduiSharedUtilities).SduiCapabilities
local FFlagSduiCapabilityBindings = require(Parent.SharedFlags).FFlagSduiCapabilityBindings
local FFlagSduiEdpClientTemplateCache = require(Parent.SharedFlags).FFlagSduiEdpClientTemplateCache
local FFlagInfoTableStableItemKeys = require(Parent.SharedFlags).FFlagInfoTableStableItemKeys
local FFlagLuaAppEdpMomentVideo = require(Parent.SharedFlags).FFlagLuaAppEdpMomentVideo
local FFlagSduiContentRatingLabelIarcSupport = (require(Parent.SharedFlags)).FFlagSduiContentRatingLabelIarcSupport

return function(a1)
    -- Line: 13
    -- upvalues: UrlBuilder (val), Url (val), FFlagSduiCapabilityBindings (val), FFlagSduiEdpClientTemplateCache (val)
    -- upvalues: Parent (val), FFlagLuaAppEdpMomentVideo (val), FFlagInfoTableStableItemKeys (val)
    -- upvalues: FFlagSduiContentRatingLabelIarcSupport (val), SduiCapabilities (val)
    -- types: a1: string
    local v1 = UrlBuilder.new({
        path = "experience-details-api/v2/universes/{universeId}/experience-details",
        base = Url.APIS_URL,
    })({universeId = a1})

    if FFlagSduiCapabilityBindings and not FFlagSduiEdpClientTemplateCache then
        require(Parent.ServiceContractsProto)

        local v2 = {
            "CAPABILITY_SUPPORTS_EDP_PERSISTENT_ACTION_BAR_PLAY_BUTTON",
            "CAPABILITY_SUPPORTS_EDP_BUILD_TAG",
            "CAPABILITY_SUPPORTS_OPEN_EXPERIENCE_STORE_SEE_ALL_WITH_WEBVIEW_FALLBACK_ACTION",
            "CAPABILITY_SUPPORTS_PIN_SHORTCUT_ACTION",
            "CAPABILITY_SUPPORTS_SCALED_PLAY_BUTTON_AND_IMAGE_SIZES",
            "CAPABILITY_SUPPORTS_CONTAINER_QUERIES",
            "CAPABILITY_SUPPORTS_EDP_EARLY_ACCESS_UPSELL",
            if not FFlagLuaAppEdpMomentVideo then nil else "CAPABILITY_SUPPORTS_EDP_MEDIA_GALLERY_MOMENT_VIDEO",
        }

        if FFlagInfoTableStableItemKeys then
            table.insert(v2, "CAPABILITY_SUPPORTS_EDP_INFO_TABLE_STABLE_ITEM_KEYS")
        end

        if FFlagSduiContentRatingLabelIarcSupport then
            table.insert(v2, "CAPABILITY_SUPPORTS_CONTENT_RATING_LABEL_IARC")
        end

        local v3 = {}
        SduiCapabilities.addToQueryParams(v3, v2)

        if next(v3) ~= nil then
            v1 = UrlBuilder.addQueryString(v1, v3)
        end
    end

    return v1
end