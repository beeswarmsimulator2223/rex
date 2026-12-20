-- Script path: game:GetService("CorePackages").Packages._Index["NetworkingAliases-31ab8d40-1.15.0"].NetworkingAliases.buildApiSiteUrl
-- Decompile time: 1.28 ms

local u9
local ContentProvider = game:GetService("ContentProvider")
_, _, u9 = (function() -- Line: 7; upvalues: ContentProvider (val)
    local v1
    local BaseUrl = ContentProvider.BaseUrl

    if BaseUrl:sub(#BaseUrl) ~= "/" then
        BaseUrl = BaseUrl .. "/"
    end

    _, v1 = BaseUrl:find("://")
    assert(type(v1) == "number", "Expected schemeEnd to be a number")

    local v2, v3 = BaseUrl:find("%.", v1 + 1)
    assert(type(v2) == "number", "Expected prefixIndex to be a number")
    assert(type(v3) == "number", "Expected prefixEnd to be a number")

    return BaseUrl, (BaseUrl:sub(v1 + 1, v2 - 1)), (BaseUrl:sub(v3 + 1))
end)()

return function(a1) -- Line: 36; upvalues: u9 (val); types: a1: string
    return string.format("https://%s.%s", a1, u9)
end