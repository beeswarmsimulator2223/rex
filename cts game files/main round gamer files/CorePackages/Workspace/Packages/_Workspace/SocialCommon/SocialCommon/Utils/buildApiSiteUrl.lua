-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.buildApiSiteUrl
-- Decompile time: 1.96 ms

local u9
local ContentProvider = game:GetService("ContentProvider")
_, _, u9 = (function() -- Line: 4; upvalues: ContentProvider (val)
    local v1
    local BaseUrl = ContentProvider.BaseUrl

    if BaseUrl:sub(#BaseUrl) == "/" then
        BaseUrl = BaseUrl:sub(1, #BaseUrl - 1)
    end

    _, v1 = BaseUrl:find("://")
    assert(type(v1) == "number", "Expected schemeEnd to be a number")

    local v2, v3 = BaseUrl:find("%.", v1 + 1)
    assert(type(v2) == "number", "Expected prefixIndex to be a number")
    assert(type(v3) == "number", "Expected prefixEnd to be a number")

    return BaseUrl, (BaseUrl:sub(v1 + 1, v2 - 1)), (BaseUrl:sub(v3 + 1))
end)()

return function(a1) -- Line: 34; upvalues: u9 (val); types: a1: string
    assert(type(a1) == "string", "siteName must be a string")
    return string.format("https://%s.%s", a1, u9)
end