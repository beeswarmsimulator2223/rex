-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Utils.appStorageAccess
-- Decompile time: 1.61 ms

local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")

return {
    getTableAppStorageKey = function(a1) -- Line: 4; upvalues: AppStorageService (val), HttpService (val)
        local success, err = pcall(function() -- Line: 5; upvalues: AppStorageService (upval), a1 (val)
            return AppStorageService:GetItem(a1)
        end)

        if success and err ~= nil then
            return HttpService:JSONDecode(err)
        end

        return {}
    end,
    setTableAppStorageKey = function(a1, a2) -- Line: 16; upvalues: AppStorageService (val)
        pcall(function() -- Line: 17; upvalues: AppStorageService (upval), a1 (val), a2 (val)
            AppStorageService:SetItem(a1, (tostring(a2)))
            AppStorageService:Flush()
        end)
    end,
}