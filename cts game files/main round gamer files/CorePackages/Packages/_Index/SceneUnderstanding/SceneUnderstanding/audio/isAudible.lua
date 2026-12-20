-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.audio.isAudible
-- Decompile time: 0.79 ms

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local calculatePotentialAudibility = require(SceneUnderstanding.audio.calculatePotentialAudibility)

return function(a1) -- Line: 19; upvalues: calculatePotentialAudibility (val); types: a1: userdata
    return 0.01 < calculatePotentialAudibility(a1)
end