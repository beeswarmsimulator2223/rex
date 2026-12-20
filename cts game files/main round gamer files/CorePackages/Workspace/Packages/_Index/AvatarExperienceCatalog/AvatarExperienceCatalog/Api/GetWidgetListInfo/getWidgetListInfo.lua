-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetWidgetListInfo.getWidgetListInfo
-- Decompile time: 2.47 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Url = (require(Parent.Http)).Url

require(Parent.LuauPolyfill)

local normalizeWidgetListInfoResponseToWidgetListInfo = require(script.Parent.normalizeWidgetListInfoResponseToWidgetListInfo)
local constants = require(script.Parent.constants)

require(AvatarExperienceCatalog.Models.WidgetListInfo)

local makeAXResponseHandler = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)
require(AvatarExperienceCatalog.Components.ResultsList.WidgetListBreakPointEnum)

local WidgetListBreakPointSizeMap = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListBreakPointSizeMap)
local FFlagAXPassScreenSizeToWidgetApi = (require(Parent.AvatarExperienceFlags)).FFlagAXPassScreenSizeToWidgetApi

return function(a1, a2, a3, a4)
    -- Line: 22
    -- upvalues: Url (val), FFlagAXPassScreenSizeToWidgetApi (val), WidgetListBreakPointSizeMap (val)
    -- upvalues: makeAXResponseHandler (val), normalizeWidgetListInfoResponseToWidgetListInfo (val), constants (val)
    -- types: a1: function, a2: string, a3: string?
    local v1
    local v2 = {requestId = a2, context = a3}
    v2.screenSize = if not FFlagAXPassScreenSizeToWidgetApi then
        nil
    else
        if not a4 then nil else WidgetListBreakPointSizeMap[a4]
    v1, v2 = a1(("%*marketplace-widgets/v1/widgets?%*"):format(Url.APIS_URL, (Url:makeQueryString(v2))), "GET")

    return makeAXResponseHandler(
        v1,
        normalizeWidgetListInfoResponseToWidgetListInfo,
        {
            modelMismatchCounter = constants.FETCH_WIDGET_INFO_MODEL_MISMATCH_COUNTER_NAME,
            latencyCounter = constants.FETCH_WIDGET_INFO_LATENCY_COUNTER_NAME,
        }
    ), v2
end