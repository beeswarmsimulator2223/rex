-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Thunks.ShowHelpModalThunk
-- Decompile time: 0.48 ms

local Parent_2 = script.Parent.Parent
local ShowHelpModal = require(Parent_2.Actions.ShowHelpModal)

return function(a1) -- Line: 7; upvalues: ShowHelpModal (val)
    return function(a1_2) -- Line: 8; upvalues: ShowHelpModal (upval), a1 (val)
        a1_2:dispatch((ShowHelpModal(a1)))
    end
end