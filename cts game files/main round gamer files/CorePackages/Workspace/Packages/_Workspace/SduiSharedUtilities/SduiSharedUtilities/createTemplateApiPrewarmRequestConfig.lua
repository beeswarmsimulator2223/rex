-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.createTemplateApiPrewarmRequestConfig
-- Decompile time: 2.84 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
require(SduiSharedUtilities.SduiApiRequestConfig)

local SduiIntegrationTypes = require(SduiSharedUtilities.SduiIntegrationTypes)
require(SduiSharedUtilities.SduiLoadTimer)

local SduiProtobufResponseHelpers = require(SduiSharedUtilities.SduiProtobufResponseHelpers)
local SduiTemplateApi = require(SduiSharedUtilities.SduiTemplateApi)

return function(a1)
    -- Line: 19
    -- upvalues: SduiTemplateApi (val), SduiIntegrationTypes (val), SduiProtobufResponseHelpers (val)
    -- types: a1: table
    local u6 = SduiTemplateApi.createRequest({surfaceKeys = a1.surfaceKeys, locale = a1.locale})

    if u6 == nil then
        return nil
    end

    local v1 = {
        surfaceKey = "TemplatePrewarm",
        allowNoConfigsBuilt = true,
        responseType = SduiIntegrationTypes.SduiResponseType.Protobuf,
        url = u6.url,
    }
    local configKey = a1.configKey or u6.cacheKey
    v1.configKey = configKey
    v1.loadTimer = a1.loadTimer
    v1.apiProto = u6.responseProto
    v1.postConfig = u6.postConfig

    function v1.parsePageEntriesFromResponse() -- Line: 39
        return {}
    end

    function v1.parseTemplateEntriesFromResponse(a1) -- Line: 42; upvalues: SduiTemplateApi (upval), u6 (val)
        SduiTemplateApi.storeResponse(a1, u6)
        return {}, {}, {}
    end

    v1.parseLocalizedLiteralsFromResponse = SduiProtobufResponseHelpers.parseLocalizedLiteralsFromResponse

    return v1
end