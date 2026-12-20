-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.clampTtsStartTime
-- Decompile time: 0.78 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local GetFIntMomentsTTSStartTimeMinTailSeconds = require(MomentsCreation.Flags.GetFIntMomentsTTSStartTimeMinTailSeconds)

return function(a1, a2)
    -- Line: 12
    -- upvalues: GetFIntMomentsTTSStartTimeMinTailSeconds (val)
    -- types: a1: number, a2: number
    return (math.clamp(a1, 0, (math.max(0, a2 - (GetFIntMomentsTTSStartTimeMinTailSeconds())))))
end