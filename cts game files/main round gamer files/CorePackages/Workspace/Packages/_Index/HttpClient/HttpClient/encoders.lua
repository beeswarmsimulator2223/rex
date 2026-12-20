-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.encoders
-- Decompile time: 1.12 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.types)

return {
    encodeJson = function(a1) -- Line: 8; upvalues: HttpService (val)
        return (HttpService:JSONEncode(a1)), "application/json"
    end,
    encodeRaw = function(a1) -- Line: 13; types: a1: string
        return function(a1_2) -- Line: 14; upvalues: a1 (val)
            local v1 = typeof(a1_2)

            if v1 ~= "string" and v1 ~= "buffer" then
                error((("encodeRaw: expected string or buffer body, got %*"):format(v1)))
            end

            return a1_2, a1
        end
    end,
}