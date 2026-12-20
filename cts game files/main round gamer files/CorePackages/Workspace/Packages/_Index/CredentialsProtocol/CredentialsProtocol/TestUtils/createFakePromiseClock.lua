-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CredentialsProtocol.CredentialsProtocol.TestUtils.createFakePromiseClock
-- Decompile time: 1.11 ms

local Parent = (script:FindFirstAncestor("CredentialsProtocol")).Parent
local Promise = require(Parent.Promise)

return function() -- Line: 17; upvalues: Promise (val)
    local u0 = 0
    local u1 = {}
    local u2 = {}

    function u2.Connect(a1, a2) -- Line: 21; upvalues: u1 (val)
        u1[a2] = true
        return {
            Disconnect = function() -- Line: 24; upvalues: u1 (upval), a2 (val)
                u1[a2] = nil
            end,
        }
    end

    local _getTime = Promise._getTime
    local _timeEvent = Promise._timeEvent

    return {
        install = function() -- Line: 35; upvalues: Promise (upval), u0 (ref), u2 (val)
            function Promise._getTime() -- Line: 36; upvalues: u0 (upval)
                return u0
            end

            Promise._timeEvent = u2
        end,
        restore = function() -- Line: 42; upvalues: Promise (upval), _getTime (val), _timeEvent (val)
            Promise._getTime = _getTime
            Promise._timeEvent = _timeEvent
        end,
        advance = function(a1) -- Line: 47; upvalues: u0 (ref), u1 (val); types: a1: number
            u0 = u0 + a1

            for i in table.clone(u1) do
                i()
            end
        end,
    }
end