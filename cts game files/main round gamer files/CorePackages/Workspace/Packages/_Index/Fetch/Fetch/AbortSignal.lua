-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Fetch.Fetch.AbortSignal
-- Decompile time: 1.14 ms

local Parent_2 = script.Parent.Parent
local Error = require(Parent_2.LuauPolyfill).Error
local u7 = {}
u7.__index = u7

function u7.new() -- Line: 20; upvalues: u7 (val), Error (val)
    local v1 = {}
    setmetatable(v1, u7)

    v1.aborted = false
    v1.reason = Error.new("Undefined Error")
    v1._signal = Instance.new("BindableEvent")

    return v1
end

function u7.abort(a1) -- Line: 32; upvalues: u7 (val), Error (val)
    local v1 = u7.new()
    v1.reason = a1 or Error.new("Signal Aborted")

    return v1
end

function u7.timeout(a1) -- Line: 38; upvalues: u7 (val), Error (val); types: a1: number
    local u3 = u7.new()
    u3.reason = Error.new("TimeoutError")

    task.delay(
        a1 / 1000,
        function() -- Line: 41; upvalues: u3 (val)
            u3:fire()
        end
    )

    return u3
end

function u7.throwIfAborted(a1) -- Line: 47
    if a1.aborted then
        error(a1.reason)
    end
end

function u7.connect(a1, a2) -- Line: 55
    return a1._signal.Event:Connect(a2)
end

function u7:fire() -- Line: 60
    self.aborted = true
    self._signal:Fire()
end

return {AbortSignal = u7}