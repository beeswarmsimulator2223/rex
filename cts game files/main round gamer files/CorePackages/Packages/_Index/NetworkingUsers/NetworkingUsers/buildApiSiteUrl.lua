-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingUsers.NetworkingUsers.buildApiSiteUrl
-- Decompile time: 0.77 ms

local u9
local ContentProvider = game:GetService("ContentProvider")
_, _, u9 = (function() -- Line: 6; upvalues: ContentProvider (val)
    local v1
    local BaseUrl = ContentProvider.BaseUrl

    if BaseUrl:sub(#BaseUrl) ~= "/" then
        BaseUrl = BaseUrl .. "/"
    end

    _, v1 = BaseUrl:find("://")
    local v2, v3 = BaseUrl:find("%.", v1 + 1)

    return BaseUrl, (BaseUrl:sub(v1 + 1, v2 - 1)), (BaseUrl:sub(v3 + 1))
end)()

return function(a1) -- Line: 31; upvalues: u9 (val)
    return string.format("https://%s.%s", a1, u9)
end