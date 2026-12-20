-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.APIUtil
-- Decompile time: 1.90 ms

local requestAndRetry
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local ContentProvider = game:GetService("ContentProvider")
local v1 = {
    getBaseDomain = function() -- Line: 10; upvalues: ContentProvider (val)
        local v1, v2
        local BaseUrl = ContentProvider.BaseUrl

        if string.sub(BaseUrl, #BaseUrl) ~= "/" then
            BaseUrl = BaseUrl .. "/"
        end

        _, v1 = string.find(BaseUrl, "://")
        _, v2 = string.find(BaseUrl, "%.", v1 + 1)

        return (string.sub(BaseUrl, v2 + 1))
    end,
}

function requestAndRetry(a1, a2) -- Line: 21; upvalues: requestAndRetry (val); types: a1: function, a2: number?
    if a2 == nil then
        a2 = 0
    end

    local success, err = pcall(a1)

    if success then
        return true, err
    end

    if a2 >= 2 then
        return false, err
    end

    local v1 = 2 ^ (a2 - 1)
    wait(v1)

    return requestAndRetry(a1, a2 + 1)
end

function v1.requestAndRetryPost(a1, a2) -- Line: 39; upvalues: requestAndRetry (val), HttpRbxApiService (val)
    return requestAndRetry(function() -- Line: 40; upvalues: HttpRbxApiService (upval), a1 (val), a2 (val)
        return HttpRbxApiService:PostAsyncFullUrl(a1, a2)
    end)
end

function v1.requestAndRetryGet(a1) -- Line: 45; upvalues: requestAndRetry (val), HttpRbxApiService (val)
    return requestAndRetry(function() -- Line: 46; upvalues: HttpRbxApiService (upval), a1 (val)
        return HttpRbxApiService:GetAsyncFullUrl(a1)
    end)
end

return v1