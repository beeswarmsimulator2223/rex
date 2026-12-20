-- Script path: game:GetService("CorePackages").Packages._Index.RoduxNetworking.RoduxNetworking.mockRoduxNetworking
-- Decompile time: 1.00 ms

local makeActionCreator = require(script.Parent.makeActionCreator)

local function makeMockRequestObject(a1) -- Line: 3; upvalues: makeActionCreator (val)
    local u3 = makeActionCreator(a1)

    local function v1() -- Line: 5
    end

    function u3.API() -- Line: 6; upvalues: u3 (val)
        return u3.Succeeded()
    end

    u3.Mock = {reply = v1, clear = v1, replyWithError = v1}

    return u3
end

return function() -- Line: 19; upvalues: makeMockRequestObject (val)
    return {
        GET = makeMockRequestObject,
        POST = makeMockRequestObject,
        PATCH = makeMockRequestObject,
        DELETE = makeMockRequestObject,
    }
end