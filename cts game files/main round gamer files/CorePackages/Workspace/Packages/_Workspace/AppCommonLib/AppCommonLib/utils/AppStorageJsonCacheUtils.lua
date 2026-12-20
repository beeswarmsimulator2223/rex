-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.utils.AppStorageJsonCacheUtils
-- Decompile time: 2.19 ms

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local u10 = {}
u10.__index = u10

function u10.new(a1) -- Line: 20; upvalues: AppStorageService (val), HttpService (val), u10 (val)
    local v1 = {
        _appStorageService = a1 or AppStorageService,
        _httpService = HttpService,
        _jsonDecodeCache = {},
    }
    setmetatable(v1, u10)

    return v1
end

function u10.getCachedJsonForKey(a1, a2, a3) -- Line: 30; types: a1: table, a2: string, a3: boolean?
    local v1

    if a1._jsonDecodeCache[a2] == nil then
        v1 = a1:decodeInternal(a2)
        a1._jsonDecodeCache[a2] = v1
    elseif not a3 then
        v1 = a1._jsonDecodeCache[a2]
    else
        v1 = a1:decodeInternal(a2)
        a1._jsonDecodeCache[a2] = v1
    end

    return v1.result
end

function u10.decodeInternal(a1, a2) -- Line: 41; types: a1: table, a2: string
    local success, err = pcall(function() -- Line: 42; upvalues: a1 (val), a2 (val)
        return a1._appStorageService:GetItem(a2)
    end)

    if not success then
        return {}
    end

    local success_2, err_2 = pcall(function() -- Line: 50; upvalues: a1 (val), err (val)
        return a1._httpService:JSONDecode(err)
    end)

    if not success_2 then
        return {}
    end

    return {result = err_2}
end

u10.default = u10.new(nil)

return u10