-- Script path: game:GetService("CorePackages").Packages._Index.UrlBuilder.UrlBuilder.UrlPatterns.PlatformAuthPatterns
-- Decompile time: 0.42 ms

return function(a1) -- Line: 1
    return {
        account = function(a1_2) -- Line: 4; upvalues: a1 (val); types: a1_2: string
            return a1.fromString("auth:v1/" .. a1_2 .. "/account")
        end,
        connect = function(a1_2) -- Line: 8; upvalues: a1 (val); types: a1_2: string
            return a1.fromString("auth:v1/" .. a1_2 .. "/connect")
        end,
        disconnect = function(a1_2) -- Line: 12; upvalues: a1 (val); types: a1_2: string
            return a1.fromString("auth:v1/" .. a1_2 .. "/disconnect")
        end,
        login = function(a1_2) -- Line: 16; upvalues: a1 (val); types: a1_2: string
            return a1.fromString("auth:v1/" .. a1_2 .. "/login")
        end,
        signup = function(a1_2) -- Line: 20; upvalues: a1 (val); types: a1_2: string
            return a1.fromString("auth:v1/" .. a1_2 .. "/signup")
        end,
    }
end