-- Script path: game:GetService("CorePackages").Packages._Index.HttpRequest.HttpRequest.RequestFunctions.Util.getPostBody
-- Decompile time: 0.62 ms

local HttpService = game:GetService("HttpService")
return function(a1, a2) -- Line: 3; upvalues: HttpService (val)
    if a2 ~= "POST" and a2 ~= "PATCH" then
        return nil
    end

    if type(a1) == "table" then
        return HttpService:JSONEncode(a1)
    end

    if type(a1) == "string" then
        return a1
    end

    error("Expected postBody to be a string or table")

    return nil
end