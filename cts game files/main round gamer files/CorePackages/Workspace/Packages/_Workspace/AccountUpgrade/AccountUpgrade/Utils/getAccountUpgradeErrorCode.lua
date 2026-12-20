-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Utils.getAccountUpgradeErrorCode
-- Decompile time: 0.89 ms

local HttpService = game:GetService("HttpService")
return function(a1) -- Line: 12; upvalues: HttpService (val)
    local success, err = pcall(function() -- Line: 13; upvalues: HttpService (upval), a1 (val)
        return HttpService:JSONDecode(a1.Body)
    end)

    if success and type(err) == "table" then
        return err.errors and err.errors[1] and err.errors[1].code
    end

    return nil
end