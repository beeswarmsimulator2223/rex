-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GameIcon.fetchGameIcons
-- Decompile time: 4.28 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Url = require(Parent.Http).Url
local HttpClient = require(Parent.HttpClient)
local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local GameIconConstants = require(script.Parent.GameIconConstants)
local sizeString = GameIconConstants.sizeString
local SharedFlags = require(Parent.SharedFlags)
local FFlagGetGameIconsFromThumbnailsDeliveryApiIxp = SharedFlags.FFlagGetGameIconsFromThumbnailsDeliveryApiIxp
local FFlagForceGetGameIconsFromThumbnailsDeliveryApi = SharedFlags.FFlagForceGetGameIconsFromThumbnailsDeliveryApi
local FIntGameIconSmallSizePx = GameIconConstants.FIntGameIconSmallSizePx

local function resolveThumbnailHost()
    -- Line: 27
    -- upvalues: FFlagForceGetGameIconsFromThumbnailsDeliveryApi (val), Url (val)
    -- upvalues: FFlagGetGameIconsFromThumbnailsDeliveryApiIxp (val), IXPServiceWrapper (val), AppUserLayers (val)
    if FFlagForceGetGameIconsFromThumbnailsDeliveryApi then
        return Url.THUMBNAILSDELIVERY_URL
    end

    if FFlagGetGameIconsFromThumbnailsDeliveryApiIxp then
        local LayerData = IXPServiceWrapper:GetLayerData(AppUserLayers.ServeThumbnailsFromEdge)

        if LayerData and LayerData.get_gamesicons_from_edge then
            return Url.THUMBNAILSDELIVERY_URL
        end
    end

    return Url.THUMBNAILS_URL
end

return function(a1, a2, a3)
    -- Line: 39
    -- upvalues: UrlBuilder (val), FFlagForceGetGameIconsFromThumbnailsDeliveryApi (val), Url (val)
    -- upvalues: FFlagGetGameIconsFromThumbnailsDeliveryApiIxp (val), IXPServiceWrapper (val), AppUserLayers (val)
    -- upvalues: sizeString (val), FIntGameIconSmallSizePx (val), fetch (val), asPromise (val)
    -- types: a1: table, a2: string?, a3: table?
    local THUMBNAILSDELIVERY_URL
    local addQueryString = UrlBuilder.addQueryString
    local format = string.format

    if FFlagForceGetGameIconsFromThumbnailsDeliveryApi then
        THUMBNAILSDELIVERY_URL = Url.THUMBNAILSDELIVERY_URL
    elseif not FFlagGetGameIconsFromThumbnailsDeliveryApiIxp then
        THUMBNAILSDELIVERY_URL = Url.THUMBNAILS_URL
    else
        local LayerData = IXPServiceWrapper:GetLayerData(AppUserLayers.ServeThumbnailsFromEdge)
        THUMBNAILSDELIVERY_URL = if not LayerData then
            Url.THUMBNAILS_URL
        else
            if not LayerData.get_gamesicons_from_edge then
                Url.THUMBNAILS_URL
            else
                Url.THUMBNAILSDELIVERY_URL
    end

    return asPromise(
        (fetch({
            method = "GET",
            analyticsKey = "games-icons.get",
            network = (a3 or {}).network,
            url = addQueryString(
                format("%sv1/games/icons", THUMBNAILSDELIVERY_URL),
                {
                    format = "png",
                    universeIds = table.concat(a1, ","),
                    size = a2 or sizeString(FIntGameIconSmallSizePx),
                }
            ),
            decode = function(a1) -- Line: 56
                return a1.data or {}
            end,
        }))
    )
end