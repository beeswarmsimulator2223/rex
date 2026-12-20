-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Events.VR.LeaveGameIconHighlightEvent
-- Decompile time: 0.72 ms

local CorePackages = game:GetService("CorePackages")
require(script.Parent.Parent.EventType)

local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub

return {
    Name = "LeaveGameIconHighlightEvent",
    StartEvent = function() -- Line: 16; upvalues: VRHub (val)
        VRHub:SetShowHighlightedLeaveGameIconToggled(true)
    end,
    StopEvent = function() -- Line: 20; upvalues: VRHub (val)
        VRHub:SetShowHighlightedLeaveGameIconToggled(false)
    end,
}