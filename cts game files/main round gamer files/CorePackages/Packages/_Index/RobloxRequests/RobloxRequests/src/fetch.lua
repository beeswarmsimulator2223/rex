-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.src.fetch
-- Decompile time: 1.05 ms

local Parent = script.Parent.Parent.Parent
local Promise = require(Parent.Promise)

function createFetch(a1) -- Line: 9; upvalues: Promise (val)
    return function(a1_2, a2) -- Line: 10; upvalues: a1 (val), Promise (upval)
        if a2 == nil then
            a2 = {}
        end

        local v1 = a2.method or "GET"
        a2.method = nil
        a2.data = a2.body
        a2.body = nil

        return (a1(v1, a1_2, a2)):andThen(function(a1) -- Line: 19; upvalues: Promise (upval)
            local text = a1.text

            function a1.text() -- Line: 21; upvalues: Promise (upval), text (val)
                return Promise.resolve(text)
            end

            a1.status = a1.code

            return a1
        end)
    end
end

return createFetch