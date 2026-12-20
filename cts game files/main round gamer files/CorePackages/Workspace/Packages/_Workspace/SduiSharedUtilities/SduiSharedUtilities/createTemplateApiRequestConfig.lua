-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.createTemplateApiRequestConfig
-- Decompile time: 21.78 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
require(SduiSharedUtilities.SduiApiRequestConfig)

local SduiIntegrationTypes = require(SduiSharedUtilities.SduiIntegrationTypes)
require(SduiSharedUtilities.SduiLoadTimer)

local SduiProtobufResponseHelpers = require(SduiSharedUtilities.SduiProtobufResponseHelpers)
local SduiTemplateApi = require(SduiSharedUtilities.SduiTemplateApi)

return function(a1)
    -- Line: 23
    -- upvalues: SduiTemplateApi (val), SduiIntegrationTypes (val), SduiProtobufResponseHelpers (val)
    -- types: a1: table
    local v1 = SduiTemplateApi.createRequest({surfaceKeys = {a1.surfaceKey}, locale = a1.locale})

    if v1 == nil then
        return nil
    end

    local v2 = {
        enableTemplateCache = true,
        responseType = SduiIntegrationTypes.SduiResponseType.Protobuf,
        url = v1.url,
        surfaceKey = a1.surfaceKey,
    }
    local configKey = a1.configKey
        or ("template-api-page:%*:%*"):format(a1.surfaceKey, v1.cacheKey)
    v2.configKey = configKey
    v2.loadTimer = a1.loadTimer
    v2.apiProto = v1.responseProto
    v2.allowNoConfigsBuilt = a1.allowNoConfigsBuilt
    v2.onSuccess = a1.onSuccess
    v2.postConfig = v1.postConfig

    function v2.parsePageEntriesFromResponse() -- Line: 43; upvalues: a1 (val)
        return a1.pageEntries
    end

    function v2.parseTemplateEntriesFromResponse(a1_2) -- Line: 46; upvalues: SduiTemplateApi (upval), a1 (val)
        return SduiTemplateApi.parseResponseForSurface(a1_2, a1.surfaceKey)
    end

    v2.parseLocalizedLiteralsFromResponse = SduiProtobufResponseHelpers.parseLocalizedLiteralsFromResponse

    return v2
end