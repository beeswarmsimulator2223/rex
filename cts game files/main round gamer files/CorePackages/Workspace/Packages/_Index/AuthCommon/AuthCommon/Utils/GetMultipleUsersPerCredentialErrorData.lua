-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.GetMultipleUsersPerCredentialErrorData
-- Decompile time: 1.05 ms

local HttpService = game:GetService("HttpService")
return function(a1) -- Line: 18; upvalues: HttpService (val)
    if a1 ~= nil and a1.errors ~= nil and a1.errors[1] and a1.errors[1].fieldData then
        local fieldData = a1.errors[1].fieldData
        local success, err = pcall(function() -- Line: 26; upvalues: HttpService (upval), fieldData (val)
            return HttpService:JSONDecode(fieldData)
        end)

        if success then
            return err.users or {}
        end
    end

    return {}
end