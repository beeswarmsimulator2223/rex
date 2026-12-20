-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.webtask.buildLoginRedirectUrl
-- Decompile time: 3.68 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("VrCommon")).Parent
local Url = (require(Parent.Http)).Url

local function isSameSitePath(a1) -- Line: 11; types: a1: string
    local v1 = false

    if string.sub(a1, 1, 1) == "/" then
        v1 = false

        if string.find(string.sub(a1, 2, 2), "[/\\]") == nil then
            v1 = string.find(a1, "[%s%c]") == nil
        end
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: HttpService (val), Url (val)
    -- types: a1: string, a2: string, a3: number
    local v1 = false

    if string.sub(a1, 1, 1) == "/" then
        v1 = false

        if string.find(string.sub(a1, 2, 2), "[/\\]") == nil then
            v1 = string.find(a1, "[%s%c]") == nil
        end
    end

    if not v1 then
        error("buildLoginRedirectUrl: returnPath must be a same-site relative path", 2)
    end

    return (("%*login-redirect/v2?%*"):format(
        Url.WWW_URL,
        (table.concat(
            {
                ("at=%*"):format((HttpService:UrlEncode(a2))),
                ("returnUrl=%*"):format((HttpService:UrlEncode(a1))),
                (("tuid=%*"):format((HttpService:UrlEncode((tostring(a3)))))),
            },
            "&"
        ))
    ))
end