-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.webtask.buildWebTaskUri
-- Decompile time: 0.42 ms

local HttpService = game:GetService("HttpService")
return function(a1) -- Line: 5; upvalues: HttpService (val); types: a1: string
    return (("ovrweb://webtask?uri=%*"):format((HttpService:UrlEncode(a1))))
end