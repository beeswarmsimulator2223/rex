-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useAnimatedTransparency
-- Decompile time: 0.71 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local useSequentialAnimation = require(CrossExperienceVoice.Hooks.useSequentialAnimation)

return function(a1, a2, a3) -- Line: 5; upvalues: useSequentialAnimation (val); types: a1: number, a2: number
    local v1, u6 = useSequentialAnimation(a1)
    return v1,
        function(a1) -- Line: 8; upvalues: u6 (val), a2 (val), a3 (val); types: a1: number
            u6(
                {{value = a1, durationInMs = a2, easingStyle = a3}},
                nil
            )
        end
end