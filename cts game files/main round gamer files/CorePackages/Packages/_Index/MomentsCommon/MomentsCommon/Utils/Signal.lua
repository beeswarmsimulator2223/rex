-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Utils.Signal
-- Decompile time: 0.96 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Immutable = require(MomentsCommon.Utils.Immutable)
local u9 = {}
u9.__index = u9

function u9.new() -- Line: 32; upvalues: u9 (val)
    local v1 = {_listeners = {}}
    setmetatable(v1, u9)

    return v1
end

function u9.connect(a1, a2) -- Line: 42; upvalues: Immutable (val)
    local u2 = {isConnected = true, callback = a2}
    a1._listeners = Immutable.Append(a1._listeners, u2)

    return {
        disconnect = function() -- Line: 49; upvalues: u2 (val), a1 (val), Immutable (upval)
            u2.isConnected = false
            a1._listeners = Immutable.RemoveValueFromList(a1._listeners, u2)
        end,
    }
end

function u9.fire(a1, ...) -- Line: 59
    for i, v in ipairs(a1._listeners) do
        if v.isConnected then
            v.callback(...)
        end
    end
end

return u9