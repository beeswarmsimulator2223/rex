-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.GetCaptchaDataJson
-- Decompile time: 1.33 ms

local HttpService = game:GetService("HttpService")
return function(a1) -- Line: 3; upvalues: HttpService (val)
    if a1 ~= nil and a1.errors ~= nil and a1.errors[1] and a1.errors[1].fieldData then
        local fieldData = a1.errors[1].fieldData
        local success, err = pcall(function() -- Line: 11; upvalues: HttpService (upval), fieldData (val)
            return HttpService:JSONDecode(fieldData)
        end)

        if not success then
            return "", fieldData
        end

        local unifiedCaptchaId = ""
        local dxBlob = ""

        if err.unifiedCaptchaId then
            unifiedCaptchaId = err.unifiedCaptchaId
        end

        if err.dxBlob then
            dxBlob = err.dxBlob
        end

        return unifiedCaptchaId, dxBlob
    end

    return "", ""
end