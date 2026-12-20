-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.luaUtils.stringify
-- Decompile time: 0.48 ms

local HttpService = game:GetService("HttpService")
local u13 = HttpService:JSONEncode((require(script.Parent.null)))

return function(a1) -- Line: 5; upvalues: HttpService (val), u13 (val)
    return (HttpService:JSONEncode(a1):gsub(u13, "null"))
end