-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetWidgetListInfo.getLooksFromWidgetListInfo
-- Decompile time: 1.39 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Url = (require(Parent.Http)).Url

require(Parent.LuauPolyfill)

local normalizeWidgetListInfoResponseToWidgetListInfo = require(script.Parent.normalizeWidgetListInfoResponseToWidgetListInfo)
local constants = require(script.Parent.constants)

require(AvatarExperienceCatalog.Models.WidgetListInfo)

local makeAXResponseHandler = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)
require(Parent.AvatarExperienceCommon)

local FFlagAXAvatarTabLooksYouMayAlsoLike = require(Parent.AvatarExperienceFlags).FFlagAXAvatarTabLooksYouMayAlsoLike

return function(a1, a2, a3, a4, a5)
    -- Line: 22
    -- upvalues: FFlagAXAvatarTabLooksYouMayAlsoLike (val), Url (val), makeAXResponseHandler (val)
    -- upvalues: normalizeWidgetListInfoResponseToWidgetListInfo (val), constants (val)
    -- types: a1: function, a2: string, a3: string?, a5: string?
    local LooksWidgetContextForOrganicContent = "avatarTab"

    if a4 and a4.LooksWidgetContextForOrganicContent then
        LooksWidgetContextForOrganicContent = a4.LooksWidgetContextForOrganicContent
    end

    if FFlagAXAvatarTabLooksYouMayAlsoLike and a5 then
        LooksWidgetContextForOrganicContent = a5
    end

    local v1, v2 = a1(
        ("%*marketplace-widgets/v1/widgets?%*"):format(
            Url.APIS_URL,
            (Url:makeQueryString({query = a3, context = LooksWidgetContextForOrganicContent, requestId = a2}))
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