-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.fetchExperienceDetailsPage
-- Decompile time: 2.58 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilities.SduiCapabilities
local getExperienceDetailsUrl = require(script.Parent.getExperienceDetailsUrl)
local getExperienceDetailsPageKey = require(script.Parent.getExperienceDetailsPageKey)
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiEdpClientTemplateCache = SharedFlags.FFlagSduiEdpClientTemplateCache
local FFlagLuaAppEdpPrefetch = SharedFlags.FFlagLuaAppEdpPrefetch
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local EDPTTIConstants = require(Parent.GameDetailTelemetry).EDPTTIConstants
local buildExperienceDetailsPageRequest = require(script.Parent.buildExperienceDetailsPageRequest)
local ExperienceDetailsPrefetch = require(script.Parent.ExperienceDetailsPrefetch)
local u55 = if not FFlagLuaAppEdpPrefetch then nil else setmetatable(
    {},
    {__mode = "k"}
)

local function fetchWithPrefetchStatus(a1, a2, a3)
    -- Line: 30
    -- upvalues: buildExperienceDetailsPageRequest (val), ExperienceDetailsPrefetch (val), getSduiApiStore (val)
    -- upvalues: u55 (val), TimeToInteractiveTracker (val), EDPTTIConstants (val)
    -- types: a1: string, a3: boolean?
    local v1 = buildExperienceDetailsPageRequest(a1, a2)
    local v2 = ExperienceDetailsPrefetch.takePrefetchStatus(v1.configKey)
    local v3 = getSduiApiStore().fetchIfNeeded(v1, if v2 ~= "failed" then a3 else true)

    if not u55[a2] then
        u55[a2] = true
        TimeToInteractiveTracker.updateMetadata(
            EDPTTIConstants.EDP_TTI_EVENT_NAME,
            {prefetch = v2}
        )
    end

    return v3
end

return function(a1, a2, a3)
    -- Line: 47
    -- upvalues: FFlagLuaAppEdpPrefetch (val), fetchWithPrefetchStatus (val), getExperienceDetailsUrl (val)
    -- upvalues: Parent (val), FFlagSduiEdpClientTemplateCache (val), SduiCapabilities (val), getSduiTemplateStore (val)
    -- upvalues: AppPage (val), SduiApiStorePostConfigContentType (val), getSduiApiStore (val), SduiResponseType (val)
    -- upvalues: getExperienceDetailsPageKey (val)
    -- types: a1: string, a3: boolean?
    if FFlagLuaAppEdpPrefetch then
        return (fetchWithPrefetchStatus(a1, a2, a3))
    end

    local v1 = getExperienceDetailsUrl(a1)
    local experience_details_page = require(Parent.ServiceContractsProto).apppageplatform.experiencedetails.experience_details_page
    local v2 = nil

    if FFlagSduiEdpClientTemplateCache then
        local v3 = SduiCapabilities.buildClientCapabilities()
        v2 = {
            contentType = SduiApiStorePostConfigContentType.Proto,
            protoMessage = experience_details_page.ExperienceDetailsPageRequest,
            body = {
                cached_roblox_component_to_template_id = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage.ExperienceDetail),
                client_capabilities = v3,
            },
        }
    end

    getSduiApiStore().fetchIfNeeded(
        {
            responseType = SduiResponseType.Protobuf,
            url = v1,
            surfaceKey = AppPage.ExperienceDetail,
            configKey = getExperienceDetailsPageKey(a1),
            loadTimer = a2,
            apiProto = experience_details_page.ExperienceDetailsPageResponse,
            postConfig = if not FFlagSduiEdpClientTemplateCache then nil else v2,
            enableTemplateCache = if not FFlagSduiEdpClientTemplateCache then nil else true,
        },
        a3
    )

    return nil
end