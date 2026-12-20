-- Script path: game:GetService("CorePackages").Packages._Index.RoduxNetworking.RoduxNetworking
-- Decompile time: 1.34 ms

local RoduxNetworking = require(script.RoduxNetworking)
local NetworkStatus = require(script.NetworkStatus)
local mockRoduxNetworking = require(script.mockRoduxNetworking)

require(script.Types)

return {
    config = function(a1) -- Line: 11; upvalues: RoduxNetworking (val), NetworkStatus (val)
        local u3 = RoduxNetworking(a1)
        local v1 = NetworkStatus(a1)

        return {
            GET = function(a1, a2) -- Line: 16; upvalues: u3 (val)
                return u3.GET(a1, a2)
            end,
            POST = function(a1, a2) -- Line: 19; upvalues: u3 (val)
                return u3.POST(a1, a2)
            end,
            PATCH = function(a1, a2) -- Line: 22; upvalues: u3 (val)
                return u3.PATCH(a1, a2)
            end,
            DELETE = function(a1, a2) -- Line: 25; upvalues: u3 (val)
                return u3.DELETE(a1, a2)
            end,
            getNetworkImpl = function() -- Line: 28; upvalues: u3 (val)
                return u3.getNetworkImpl()
            end,
            setNetworkImpl = function(...) -- Line: 31; upvalues: u3 (val)
                u3.setNetworkImpl(...)
            end,
            installReducer = v1.installReducer,
            Enum = {NetworkStatus = v1.Enum.Status},
        }
    end,
    mock = mockRoduxNetworking,
}