-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Thunks.ShowOnboardingModalThunk
-- Decompile time: 1.18 ms

local Parent_2 = script.Parent.Parent
local ShowOnboardingModal = require(Parent_2.Actions.ShowOnboardingModal)

return function(a1) -- Line: 7; upvalues: ShowOnboardingModal (val)
    return function(a1_2) -- Line: 8; upvalues: ShowOnboardingModal (upval), a1 (val)
        a1_2:dispatch((ShowOnboardingModal(a1)))
    end
end