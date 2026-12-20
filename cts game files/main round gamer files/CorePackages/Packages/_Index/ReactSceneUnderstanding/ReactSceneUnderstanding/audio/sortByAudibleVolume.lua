-- Script path: game:GetService("CorePackages").Packages._Index.ReactSceneUnderstanding.ReactSceneUnderstanding.audio.sortByAudibleVolume
-- Decompile time: 0.74 ms

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
local Cryo = require(ReactSceneUnderstanding.Parent.Cryo)
local SceneUnderstanding = require(ReactSceneUnderstanding.Parent.SceneUnderstanding)

return function(a1) -- Line: 6; upvalues: Cryo (val), SceneUnderstanding (val); types: a1: table
    return Cryo.List.sort(
        Cryo.List.filter(a1, SceneUnderstanding.isAudible),
        function(a1, a2) -- Line: 9; upvalues: SceneUnderstanding (upval); types: a1: userdata, a2: userdata
            local v1 = SceneUnderstanding.calculatePotentialAudibility(a1)
            return SceneUnderstanding.calculatePotentialAudibility(a2) < v1
        end
    )
end