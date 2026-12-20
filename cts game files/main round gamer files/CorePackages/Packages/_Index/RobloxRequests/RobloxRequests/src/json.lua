-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.src.json
-- Decompile time: 0.38 ms

local HttpService = game:GetService("HttpService")
return {
    enc = function(a1) -- Line: 5; upvalues: HttpService (val)
        return HttpService:JSONEncode(a1)
    end,
    dec = function(a1) -- Line: 9; upvalues: HttpService (val)
        return HttpService:JSONDecode(a1)
    end,
}