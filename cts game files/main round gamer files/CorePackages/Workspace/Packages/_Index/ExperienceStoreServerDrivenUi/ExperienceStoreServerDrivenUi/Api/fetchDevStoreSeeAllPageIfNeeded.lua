-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Api.fetchDevStoreSeeAllPageIfNeeded
-- Decompile time: 1.58 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getDevStoreSeeAllUrl = require(ExperienceStoreServerDrivenUi.Api.getDevStoreSeeAllUrl)
local getDevStoreSeeAllPageKey = require(ExperienceStoreServerDrivenUi.Utils.getDevStoreSeeAllPageKey)

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: getDevStoreSeeAllUrl (val), getDevStoreSeeAllPageKey (val), Parent (val), getSduiApiStore (val)
    -- upvalues: SduiResponseType (val), AppPage (val)
    -- types: a1: string, a3: boolean?
    local v1 = getDevStoreSeeAllUrl(a1)
    local v2 = getDevStoreSeeAllPageKey(a1)
    local dev_store_see_all = (require(Parent.ServiceContractsProto)).apppageplatform.devstore.dev_store_see_all

    ;(getSduiApiStore()).fetchIfNeeded(
        {
            responseType = SduiResponseType.Protobuf,
            url = v1,
            surfaceKey = AppPage.DevStoreSeeAll,
            configKey = v2,
            loadTimer = a2,
            apiProto = dev_store_see_all.DevStoreSeeAllResponse,
        },
        a3
    )

    return v1
end