-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Signal
-- Decompile time: 1.00 ms

local Immutable = require(script.Parent.Immutable)
local u5 = {}
u5.__index = u5

function u5.new() -- Line: 16; upvalues: u5 (val)
    local v1 = {_listeners = {}}
    setmetatable(v1, u5)

    return v1
end

function u5.Connect(a1, a2) -- Line: 26; upvalues: Immutable (val)
    local u2 = {isConnected = true, callback = a2}
    a1._listeners = Immutable.Append(a1._listeners, u2)

    return {
        Disconnect = function() -- Line: 33; upvalues: u2 (val), a1 (val), Immutable (upval)
            u2.isConnected = false
            a1._listeners = Immutable.RemoveValueFromList(a1._listeners, u2)
        end,
    }
end

function u5.Fire(a1, ...) -- Line: 43
    for i, v in ipairs(a1._listeners) do
        if v.isConnected then
            v.callback(...)
        end
    end
end

return u5