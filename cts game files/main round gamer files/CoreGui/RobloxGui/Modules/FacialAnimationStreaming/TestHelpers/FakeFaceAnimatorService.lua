-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FacialAnimationStreaming.TestHelpers.FakeFaceAnimatorService
-- Decompile time: 1.68 ms

local createFakeSignal = require(script.Parent.createFakeSignal)
local u5 = {}
u5.__index = u5

function u5.new() -- Line: 12; upvalues: u5 (val)
    return (setmetatable(
        {VideoAnimationEnabled = false, AudioAnimationEnabled = false, _signals = {}},
        u5
    ))
end

function u5.GetPropertyChangedSignal(a1, a2) -- Line: 20; upvalues: createFakeSignal (val)
    if not a1._signals[a2] then
        a1._signals[a2] = (createFakeSignal())
    end

    return a1._signals[a2]
end

function u5.set(a1, a2, a3) -- Line: 27
    if a1[a2] == a3 then
        return
    end

    a1[a2] = a3
    local v1 = a1._signals[a2]

    if v1 then
        v1:Fire()
    end
end

function u5:getListenerCount(a2) -- Line: 38
    local v1 = self._signals[a2]

    if v1 then
        return (v1:getListenerCount())
    end

    return 0
end

return u5