-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PioneerUtils.PioneerUtils.leaveExperience
-- Decompile time: 0.69 ms

local PioneerUtils = script:FindFirstAncestor("PioneerUtils")
local Parent = PioneerUtils.Parent
local ExperienceService = require(Parent.ExperienceService).ExperienceService

require(PioneerUtils.PioneerLeaveReason)

return function(a1) -- Line: 10; upvalues: ExperienceService (val)
    ExperienceService:LeaveExperienceWithReason(a1)
end