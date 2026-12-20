-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.luaUtils.encodeURIComponent
-- Decompile time: 0.68 ms

local HttpService = game:GetService("HttpService")
return function(a1) -- Line: 10; upvalues: HttpService (val); types: a1: string
    return (((((((((HttpService:UrlEncode(a1):gsub("%%2D", "-")):gsub("%%5F", "_")):gsub("%%2E", ".")):gsub("%%21", "!")):gsub("%%7E", "~")):gsub("%%2A", "*")):gsub("%%27", "'")):gsub("%%28", "(")):gsub("%%29", ")"))
end