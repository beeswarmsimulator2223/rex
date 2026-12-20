-- Script path: game:GetService("CorePackages").Packages._Index.HttpRequest.HttpRequest.RequestFunctions.MockRequest
-- Decompile time: 1.03 ms

local Parent = (script:FindFirstAncestor("HttpRequest")).Parent
local Cryo = require(Parent.Cryo)

return function(a1, a2, a3) -- Line: 4; upvalues: Cryo (val)
    return {
        Start = function(a1_2, a2_2) -- Line: 6; upvalues: a3 (val), Cryo (upval), a1 (val), a2 (val)
            local mockResponse_2 = {}

            if type(a3.mockResponse) == "function" then
                mockResponse_2 = a3.mockResponse()
            elseif a3.mockResponse then
                mockResponse_2 = a3.mockResponse
            end

            a2_2(
                a3.success,
                (Cryo.Dictionary.join(
                    {Url = a1, Method = a2},
                    mockResponse_2
                ))
            )
        end,
        Cancel = function() -- Line: 21; upvalues: a3 (val)
            if a3.cancel then
                a3.cancel()
            end
        end,
    }
end