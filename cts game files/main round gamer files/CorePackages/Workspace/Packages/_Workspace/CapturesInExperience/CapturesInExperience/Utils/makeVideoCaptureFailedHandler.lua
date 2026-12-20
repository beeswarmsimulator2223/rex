-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.makeVideoCaptureFailedHandler
-- Decompile time: 0.77 ms

local Parent = script.Parent.Parent
local CapturesToastType = require(Parent.Enums.CapturesToastType)
local ToastTriggered = require(Parent.Actions.ToastTriggered)

return function(a1) -- Line: 6; upvalues: ToastTriggered (val), CapturesToastType (val)
    return function(a1_2) -- Line: 7; upvalues: a1 (val), ToastTriggered (upval), CapturesToastType (upval)
        if a1_2 == Enum.VideoCaptureResult.OtherError then
            a1(ToastTriggered(CapturesToastType.VideoCaptureOtherError))
        end
    end
end