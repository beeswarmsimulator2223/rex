-- Script path: game:GetService("CorePackages").Packages._Index.ReactSceneUnderstanding.ReactSceneUnderstanding.audio.useAudioSources
-- Decompile time: 2.04 ms

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
local SoundService = game:GetService("SoundService")
local Cryo = require(ReactSceneUnderstanding.Parent.Cryo)
local React = require(ReactSceneUnderstanding.Parent.React)
local useTimedLoop = require(ReactSceneUnderstanding.useTimedLoop)
local useState = React.useState

local function getAllAudioSources() -- Line: 13; upvalues: SoundService (val), Cryo (val)
    local success, err = pcall(function() -- Line: 20; upvalues: SoundService (upval)
        return SoundService:GetAudioInstances()
    end)

    if success then
        return Cryo.List.filter(
            err,
            function(a1) -- Line: 25; types: a1: userdata
                return a1:IsA("Sound") or a1:IsA("AudioPlayer")
            end
        )
    end

    return {}
end

return function() -- Line: 33; upvalues: useState (val), getAllAudioSources (val), useTimedLoop (val)
    local v1, u3 = useState(getAllAudioSources)
    useTimedLoop(
        1,
        function() -- Line: 36; upvalues: u3 (val), getAllAudioSources (upval)
            u3(getAllAudioSources())
        end
    )

    return v1
end