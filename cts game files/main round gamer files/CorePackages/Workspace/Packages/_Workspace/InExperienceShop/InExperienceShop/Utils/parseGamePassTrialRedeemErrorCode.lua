-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.parseGamePassTrialRedeemErrorCode
-- Decompile time: 1.41 ms

local HttpService = game:GetService("HttpService")
return function(a1) -- Line: 6; upvalues: HttpService (val)
    if typeof(a1) ~= "table" then
        return nil
    end

    local errorMessage = a1.errorMessage

    if type(errorMessage) ~= "string" then
        return nil
    end

    local v1 = string.find(errorMessage, "{", 1, true)

    if v1 == nil then
        return nil
    end

    local success, err = pcall(HttpService.JSONDecode, HttpService, (string.sub(errorMessage, v1)))

    if success and type(err) == "table" and type(err.errorCode) == "string" then
        return err.errorCode
    end

    return nil
end