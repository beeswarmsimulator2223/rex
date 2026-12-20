-- Script path: game:GetService("CorePackages").Packages._Index.HttpRequest.HttpRequest.RequestFunctions.RequestInternal
-- Decompile time: 1.34 ms

local HttpService = game:GetService("HttpService")
local getHeaders = require(script.Parent.Util.getHeaders)
local getPostBody = require(script.Parent.Util.getPostBody)

return function(a1, a2, a3) -- Line: 6; upvalues: HttpService (val), getPostBody (val), getHeaders (val)
    local v1 = {
        Url = a1,
        Method = a2,
        Body = getPostBody(a3.postBody, a2),
        Timeout = a3.timeout or 15000,
    }
    local cachePolicy = a3.cachePolicy or Enum.HttpCachePolicy.None
    v1.CachePolicy = cachePolicy
    v1.Priority = a3.priority or 0
    v1.Headers = getHeaders(a3.headers, a2)
    v1.RequestType = a3.requestType or nil
    v1.AllowSandboxing = a3.allowSandboxing or nil

    return HttpService:RequestInternal(v1)
end