-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UniversalFeatureRestrictions.UniversalFeatureRestrictions.Utils.buildQueryString
-- Decompile time: 1.50 ms

local HttpService = game:GetService("HttpService")
return function(a1) -- Line: 10; upvalues: HttpService (val); types: a1: table
    local v1 = {}

    for k, v in pairs(a1) do
        table.insert(v1, (string.format("%s=%s", HttpService:UrlEncode((tostring(k))), (HttpService:UrlEncode((tostring(v)))))))
    end

    if #v1 == 0 then
        return ""
    end

    return "?" .. table.concat(v1, "&")
end