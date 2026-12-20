-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Storage.MomentsLocalStorage
-- Decompile time: 1.78 ms

local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")

local function get() -- Line: 7; upvalues: AppStorageService (val), HttpService (val)
    local success, err = pcall(AppStorageService.GetItem, AppStorageService, "MomentsLocalStorage")

    if success and err ~= "" then
        local success_2, err_2 = pcall(HttpService.JSONDecode, HttpService, err)

        if success_2 and typeof(err_2) == "table" then
            return err_2
        end

        return {}
    end

    return {}
end

return {
    get = get,
    set = function(a1) -- Line: 16; upvalues: AppStorageService (val), HttpService (val); types: a1: table
        pcall(function() -- Line: 17; upvalues: AppStorageService (upval), HttpService (upval), a1 (val)
            AppStorageService:SetItem("MomentsLocalStorage", (HttpService:JSONEncode(a1)))
            AppStorageService:Flush()
        end)
    end,
    getField = function(a1) -- Line: 23; upvalues: get (val); types: a1: string
        return get()[a1]
    end,
    setField = function(a1, a2) -- Line: 27; upvalues: get (val), AppStorageService (val), HttpService (val); types: a1: string
        local u3 = get()
        u3[a1] = a2

        pcall(function() -- Line: 17; upvalues: AppStorageService (upval), HttpService (upval), u3 (val)
            AppStorageService:SetItem("MomentsLocalStorage", (HttpService:JSONEncode(u3)))
            AppStorageService:Flush()
        end)
    end,
}