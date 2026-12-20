-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Signal
-- Decompile time: 2.05 ms

local Immutable = require(script.Parent.Immutable)
local u5 = {}
u5.__index = u5

function u5.new() -- Line: 34; upvalues: u5 (val)
    local v1 = {_listeners = {}}
    setmetatable(v1, u5)

    return v1
end

function u5:connect(a2) -- Line: 44; upvalues: Immutable (val)
    local u2 = {isConnected = true, callback = a2}
    self._listeners = Immutable.Append(self._listeners, u2)

    return {
        Disconnect = function() -- Line: 57; upvalues: u2 (val), self (val), Immutable (upval)
            warn(string.format("Connection:Disconnect() has been deprecated, use Connection:disconnect()\n%s]", debug.traceback()))

            u2.isConnected = false
            self._listeners = Immutable.RemoveValueFromList(self._listeners, u2)
        end,
        disconnect = function() -- Line: 51; upvalues: u2 (val), self (val), Immutable (upval)
            u2.isConnected = false
            self._listeners = Immutable.RemoveValueFromList(self._listeners, u2)
        end,
    }
end

function u5:fire(...) -- Line: 70
    for i, v in ipairs(self._listeners) do
        if v.isConnected then
            v.callback(...)
        end
    end
end

function u5.Connect(a1, ...) -- Line: 78
    warn(string.format("Signal:Connect() has been deprecated, use Signal:connect()\n%s]", debug.traceback()))
    return a1:connect(...)
end

function u5.Fire(a1, ...) -- Line: 83
    warn(string.format("Signal:Fire() has been deprecated, use Signal:fire()\n%s]", debug.traceback()))
    a1:fire(...)
end

return u5