-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.fetchCatalogPage
-- Decompile time: 2.76 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local Promise = require(Parent.Promise)

require(Parent.LuauPolyfill)

local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen
local FFlagAXFetchCatalogPageReturnsPromise = (require(Parent.AvatarExperienceFlags)).FFlagAXFetchCatalogPageReturnsPromise
local getCatalogPageUrl = require(script.Parent.Utils.getCatalogPageUrl)
local getCatalogConfigKey = require(script.Parent.Utils.getCatalogConfigKey)
local normalizeScreenSizeForWire = (require(Parent.AvatarExperienceCommon)).Utils.normalizeScreenSizeForWire

return function(a1, a2, a3)
    -- Line: 36
    -- upvalues: Parent (val), normalizeScreenSizeForWire (val), getSduiApiStore (val), SduiResponseType (val)
    -- upvalues: getCatalogPageUrl (val), AvatarScreen (val), getCatalogConfigKey (val)
    -- upvalues: SduiApiStorePostConfigContentType (val), FFlagAXFetchCatalogPageReturnsPromise (val), Promise (val)
    -- types: a1: table, a3: table?
    local marketplace_catalog_page = require(Parent.ServiceContractsProto).apppageplatform.marketplacecatalog.marketplace_catalog_page
    local v1 = table.clone(a1)
    v1.screenSize = normalizeScreenSizeForWire(a1.screenSize)
    local v2 = false

    if a3 ~= nil then
        v2 = a3.forceRefresh == true
    end

    local v3 = (getSduiApiStore()).fetchIfNeeded(
        {
            responseType = SduiResponseType.Protobuf,
            url = getCatalogPageUrl(),
            surfaceKey = AvatarScreen.Catalog,
            configKey = getCatalogConfigKey(v1.context, v1.screenSize),
            loadTimer = a2,
            apiProto = marketplace_catalog_page.MarketplaceCatalogPageResponse,
            postConfig = {body = v1, contentType = SduiApiStorePostConfigContentType.Json},
        },
        v2
    )

    if FFlagAXFetchCatalogPageReturnsPromise then
        return v3 or Promise.resolve()
    end

    return nil
end