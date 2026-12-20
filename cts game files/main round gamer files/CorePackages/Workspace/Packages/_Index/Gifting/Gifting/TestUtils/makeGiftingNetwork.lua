-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.TestUtils.makeGiftingNetwork
-- Decompile time: 1.26 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("Gifting")).Parent
local HttpClient = require(Parent.HttpClient)

return function(a1) -- Line: 30; upvalues: HttpClient (val), HttpService (val); types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u3 = nil
    local u4 = 0

    return {
        network = HttpClient.createMockNetwork({
            fallback = function(a1) -- Line: 36; upvalues: u3 (ref), u4 (ref), u2 (val), HttpService (upval)
                u3 = a1
                u4 = u4 + 1

                if u2.statusCode ~= nil then
                    return {
                        statusCode = u2.statusCode,
                        responseBody = HttpService:JSONEncode(
                            u2.responseBody or {}
                        ),
                    }
                end

                return u2.responseBody or {}
            end,
        }),
        getLastRequest = function() -- Line: 52; upvalues: u3 (ref)
            return u3
        end,
        getLastBody = function() -- Line: 55; upvalues: u3 (ref), HttpService (upval)
            local v1 = u3

            if v1 ~= nil and v1.body ~= nil then
                return HttpService:JSONDecode(v1.body)
            end

            return nil
        end,
        getRequestCount = function() -- Line: 62; upvalues: u4 (ref)
            return u4
        end,
    }
end