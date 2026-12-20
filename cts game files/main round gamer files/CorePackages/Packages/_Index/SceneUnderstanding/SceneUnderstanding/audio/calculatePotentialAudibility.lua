-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.audio.calculatePotentialAudibility
-- Decompile time: 5.01 ms

local getAudibilityOf
local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local safelyAccessProperty = require(SceneUnderstanding.safelyAccessProperty)
local getOutputWires = require(SceneUnderstanding.wiring.getOutputWires)

require(SceneUnderstanding.wiring.types)

local toWirableInstance = require(SceneUnderstanding.wiring.toWirableInstance)

local function calculateSoundPotentialAudibility(a1)
    -- Line: 13
    -- upvalues: safelyAccessProperty (val)
    -- types: a1: userdata
    if not a1.IsPlaying then
        return 0
    end

    local v1 = safelyAccessProperty(a1, "RollOffGain", 0)
    local Volume = if not a1.SoundGroup then 1 else a1.SoundGroup.Volume

    if v1 < 1 then
        v1 = v1 / 10
    end

    return Volume * a1.Volume * v1
end

local function getOutputsOf(a1) -- Line: 41; upvalues: getOutputWires (val), toWirableInstance (val)
    local v1

    if typeof(a1) == "Instance" and a1:IsA("AudioEmitter") then
        return (a1:GetInteractingListeners())
    end

    local v2 = {}

    for i, j in getOutputWires(a1) do
        v1 = toWirableInstance(j.TargetInstance)

        if v1 then
            table.insert(v2, v1)
        end
    end

    return v2
end

local function getAudibilityMultiplierFor(a1) -- Line: 60; types: a1: userdata
    local v1 = 0

    for i, j in a1:GetInteractingListeners() do
        v1 = v1 + j:GetAudibilityFor(a1)
    end

    return v1
end

function getAudibilityOf(a1, a2) -- Line: 68; upvalues: getOutputsOf (val), getAudibilityOf (val); types: a2: table?
    local v1, v2

    if (if not a2 then {} else a2)[a1] then
        return 0
    end

    v1[a1] = true
    local Volume = 1

    if typeof(a1) == "Instance" then
        if not a1:IsA("AudioPlayer") and not a1:IsA("AudioFader") then
            if not a1:IsA("AudioEmitter") then
                if a1:IsA("AudioDeviceOutput") then
                    return 1
                end

                v2 = 0

                for i, j in getOutputsOf(a1) do
                    v2 = v2 + Volume * getAudibilityOf(j, v1)
                end

                return v2
            end

            Volume = 0

            for k, n in a1:GetInteractingListeners() do
                Volume = Volume + n:GetAudibilityFor(a1)
            end

            v2 = 0

            for m, i5 in getOutputsOf(a1) do
                v2 = v2 + Volume * getAudibilityOf(i5, v1)
            end

            return v2
        end

        Volume = a1.Volume
    end

    v2 = 0

    for i6, i7 in getOutputsOf(a1) do
        v2 = v2 + Volume * getAudibilityOf(i7, v1)
    end

    return v2
end

return function(a1)
    -- Line: 105
    -- upvalues: safelyAccessProperty (val), UserGameSettings (val), getAudibilityOf (val)
    -- types: a1: userdata
    local v1
    local v2 = safelyAccessProperty(UserGameSettings, "MasterVolume", 0)

    if not a1:IsA("Sound") then
        v1 = getAudibilityOf(a1)
    elseif a1.IsPlaying then
        local v3 = safelyAccessProperty(a1, "RollOffGain", 0)
        local Volume = if not a1.SoundGroup then 1 else a1.SoundGroup.Volume

        if v3 < 1 then
            v3 = v3 / 10
        end

        v1 = Volume * a1.Volume * v3
    else
        v1 = 0
    end

    return v2 * v1
end