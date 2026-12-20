-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.audio.getAudibleVolume
-- Decompile time: 0.74 ms

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local safelyAccessProperty = require(SceneUnderstanding.safelyAccessProperty)

return function(a1) -- Line: 19; upvalues: safelyAccessProperty (val), UserGameSettings (val); types: a1: userdata
    if not a1.IsPlaying then
        return 0
    end

    local v1 = safelyAccessProperty(UserGameSettings, "MasterVolume", 0)
    local v2 = safelyAccessProperty(a1, "RollOffGain", 0)

    return v1 * (if not a1.SoundGroup then 1 else a1.SoundGroup.Volume) * a1.Volume
        * v2
end