-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetWidgetListInfo.getWidgetListInfoSearch
-- Decompile time: 1.03 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Url = (require(Parent.Http)).Url

require(Parent.LuauPolyfill)

local normalizeWidgetListInfoResponseToWidgetListInfo = require(script.Parent.normalizeWidgetListInfoResponseToWidgetListInfo)
local constants = require(script.Parent.constants)

require(AvatarExperienceCatalog.Models.WidgetListInfo)

local makeAXResponseHandler = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: Url (val), makeAXResponseHandler (val), normalizeWidgetListInfoResponseToWidgetListInfo (val)
    -- upvalues: constants (val)
    -- types: a1: function, a2: string, a3: string
    local v1, v2 = a1(
        ("%*marketplace-widgets/v1/widgets/search?%*"):format(
            Url.APIS_URL,
            (Url:makeQueryString({requestId = a2, query = a3}))
        ),
        "GET"
    )
    return makeAXResponseHandler(
        v1,
        normalizeWidgetListInfoResponseToWidgetListInfo,
        {
            modelMismatchCounter = constants.FETCH_WIDGET_INFO_MODEL_MISMATCH_COUNTER_NAME,
            latencyCounter = constants.FETCH_WIDGET_INFO_LATENCY_COUNTER_NAME,
        }
    ), v2
end