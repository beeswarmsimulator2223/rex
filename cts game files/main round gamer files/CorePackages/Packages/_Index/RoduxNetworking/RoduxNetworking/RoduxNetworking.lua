-- Script path: game:GetService("CorePackages").Packages._Index.RoduxNetworking.RoduxNetworking.RoduxNetworking
-- Decompile time: 1.17 ms

local GET = require(script.Parent.GET)
local POST = require(script.Parent.POST)
local PATCH = require(script.Parent.PATCH)
local DELETE = require(script.Parent.DELETE)

require(script.Parent.Types)

return function(a1) -- Line: 8; upvalues: GET (val), POST (val), PATCH (val), DELETE (val)
    assert(a1, "Expected options to be passed into RoduxNetworking")
    assert(a1.keyPath, "Expected options.keyPath to be passed into RoduxNetworking")
    assert(a1.networkImpl, "Expected options.networkImpl to be passed into RoduxNetworking")

    return {
        GET = function(a1_2, a2) -- Line: 14; upvalues: GET (upval), a1 (val)
            assert(a1_2, "RoduxNetworking:GET expects moduleScript argument")
            assert(a1_2, "RoduxNetworking:GET expects constructBuilderFunction argument")

            return GET(a1)(a1_2, a2)
        end,
        POST = function(a1_2, a2) -- Line: 19; upvalues: POST (upval), a1 (val)
            return POST(a1)(a1_2, a2)
        end,
        PATCH = function(a1_2, a2) -- Line: 22; upvalues: PATCH (upval), a1 (val)
            return PATCH(a1)(a1_2, a2)
        end,
        DELETE = function(a1_2, a2) -- Line: 25; upvalues: DELETE (upval), a1 (val)
            return DELETE(a1)(a1_2, a2)
        end,
        getNetworkImpl = function() -- Line: 28; upvalues: a1 (val)
            return a1.networkImpl
        end,
        setNetworkImpl = function(a1_2) -- Line: 31; upvalues: a1 (val)
            a1.networkImpl = a1_2
        end,
    }
end