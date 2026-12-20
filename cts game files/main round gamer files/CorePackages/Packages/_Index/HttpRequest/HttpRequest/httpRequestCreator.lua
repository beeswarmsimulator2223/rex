-- Script path: game:GetService("CorePackages").Packages._Index.HttpRequest.HttpRequest.httpRequestCreator
-- Decompile time: 1.56 ms

local Parent = (script:FindFirstAncestor("HttpRequest")).Parent
local Promise = require(Parent.Promise)
local HttpRequest = require(script.Parent.HttpRequest)

return function(a1) -- Line: 6; upvalues: HttpRequest (val), Promise (val)
    assert(type(a1.requestFunction) == "function", "Expected requestFunction to be a function")
    return function(a1_2, a2, a3) -- Line: 9; upvalues: HttpRequest (upval), a1 (val), Promise (upval)
        assert(type(a1_2) == "string", "Expected url to be a string")
        assert(type(a2) == "string", "Expected requestMethod to be a string")
        assert(not a3 or type(a3) == "table", "Expected options to be a table")

        local v1 = string.upper(a2)
        local u50 = HttpRequest.new(a1, a1_2, v1, a3)

        return (Promise.new(function(a1, a2) -- Line: 17; upvalues: u50 (val)
            coroutine.wrap(function() -- Line: 18; upvalues: u50 (upval), a1 (val), a2 (val)
                u50:start(a1, a2)
            end)()
        end)),
            function() -- Line: 23; upvalues: u50 (val)
                u50:cancel()
            end
    end
end