-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.buildExperienceDetailsPageRequest
-- Decompile time: 1.76 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilities.SduiCapabilities
local getExperienceDetailsUrl = require(script.Parent.getExperienceDetailsUrl)
local getExperienceDetailsPageKey = require(script.Parent.getExperienceDetailsPageKey)
local FFlagSduiEdpClientTemplateCache = (require(Parent.SharedFlags)).FFlagSduiEdpClientTemplateCache

return function(a1, a2)
    -- Line: 18
    -- upvalues: Parent (val), FFlagSduiEdpClientTemplateCache (val), SduiCapabilities (val), getSduiTemplateStore (val)
    -- upvalues: AppPage (val), SduiApiStorePostConfigContentType (val), SduiResponseType (val)
    -- upvalues: getExperienceDetailsUrl (val), getExperienceDetailsPageKey (val)
    -- types: a1: string
    local experience_details_page = require(Parent.ServiceContractsProto).apppageplatform.experiencedetails.experience_details_page
    local v1 = nil

    if FFlagSduiEdpClientTemplateCache then
        local v2 = SduiCapabilities.buildClientCapabilities()
        v1 = {
            contentType = SduiApiStorePostConfigContentType.Proto,
            protoMessage = experience_details_page.ExperienceDetailsPageRequest,
            body = {
                cached_roblox_component_to_template_id = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage.ExperienceDetail),
                client_capabilities = v2,
            },
        }
    end

    return {
        responseType = SduiResponseType.Protobuf,
        url = getExperienceDetailsUrl(a1),
        surfaceKey = AppPage.ExperienceDetail,
        configKey = getExperienceDetailsPageKey(a1),
        loadTimer = a2,
        apiProto = experience_details_page.ExperienceDetailsPageResponse,
        postConfig = if not FFlagSduiEdpClientTemplateCache then nil else v1,
        enableTemplateCache = if not FFlagSduiEdpClientTemplateCache then nil else true,
    }
end