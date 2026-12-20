-- Script path: game:GetService("CorePackages").Packages._Index.HttpRequest.HttpRequest.RequestFunctions.RequestAsync
-- Decompile time: 1.67 ms

local HttpService = game:GetService("HttpService")
local getHeaders = require(script.Parent.Util.getHeaders)
local getPostBody = require(script.Parent.Util.getPostBody)

return function(a1, a2, a3) -- Line: 6; upvalues: HttpService (val), getPostBody (val), getHeaders (val)
    return {
        Start = function(a1_2, a2_2)
            -- Line: 8
            -- upvalues: HttpService (upval), a1 (val), a2 (val), getPostBody (upval), a3 (val), getHeaders (upval)
            local success, err = pcall(function()
                -- Line: 9
                -- upvalues: HttpService (upval), a1 (upval), a2 (upval), getPostBody (upval), a3 (upval)
                -- upvalues: getHeaders (upval)
                return HttpService:RequestAsync({
                    Url = a1,
                    Method = a2,
                    Body = getPostBody(a3.postBody, a2),
                    Headers = getHeaders(a3.headers, a2),
                })
            end)
            a2_2(success, err)
        end,
        Cancel = function() -- Line: 20
        end,
    }
end