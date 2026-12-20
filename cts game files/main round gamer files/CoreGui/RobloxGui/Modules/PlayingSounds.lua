-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayingSounds
-- Decompile time: 2.97 ms

local CoreGui = game:GetService("CoreGui")
local GetFFlagSoundTelemetryOsClock = require(CoreGui.RobloxGui.Modules.Flags.GetFFlagSoundTelemetryOsClock)
local u11 = {}
u11.__index = u11

function u11.new(a1) -- Line: 9; upvalues: u11 (val)
    local v1 = {}
    setmetatable(v1, u11)

    v1.aggregatedData = a1
    v1.sounds = {}

    return v1
end

function u11.addSound(a1, a2, a3)
    -- Line: 17
    -- upvalues: GetFFlagSoundTelemetryOsClock (val)
    -- types: a1: table, a2: string, a3: string
    local v1 = a1.sounds[a2]

    if v1 == nil then
        if not GetFFlagSoundTelemetryOsClock() then
            a1.sounds[a2] = {count = 0, maxLoopCount = 1, starttime = os.time(), instances = {}}
        else
            a1.sounds[a2] = {count = 0, maxLoopCount = 1, starttime = os.clock(), instances = {}}
        end

        v1 = a1.sounds[a2]
    end

    if v1.instances[a3] == nil then
        v1.instances[a3] = 1
        v1.count = v1.count + 1
    end
end

function u11.removeSound(a1, a2, a3)
    -- Line: 37
    -- upvalues: GetFFlagSoundTelemetryOsClock (val)
    -- types: a1: table, a2: string, a3: string
    local v1 = a1.sounds[a2]

    if v1 == nil then
        return
    end

    if v1.instances[a3] then
        v1.instances[a3] = nil
        v1.count = v1.count - 1
    end

    if v1.count == 0 then
        if not GetFFlagSoundTelemetryOsClock() then
            a1.aggregatedData:addPlay(a2, os.time() - v1.starttime, v1.maxLoopCount)
        else
            a1.aggregatedData:addPlay(a2, math.round((os.clock()) - v1.starttime), v1.maxLoopCount)
        end

        a1.sounds[a2] = nil
    end
end

function u11.loopSound(a1, a2, a3) -- Line: 66; types: a1: table, a2: string, a3: string
    local v1 = a1.sounds[a2]

    if v1 ~= nil and v1.instances[a3] ~= nil then
        local instances_2 = v1.instances
        instances_2[a3] = instances_2[a3] + 1
        v1.maxLoopCount = math.max(v1.maxLoopCount, v1.instances[a3])
    end
end

return u11