-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.getAuthorizedVideoUri
-- Decompile time: 1.14 ms

local HttpService = game:GetService("HttpService")
return function(a1, a2) -- Line: 3; upvalues: HttpService (val); types: a1: string, a2: string?
    if a2 ~= nil and a2 ~= "" then
        return (("%*&accessContext=%*"):format(a1, (HttpService:UrlEncode(a2))))
    end

    return a1
end