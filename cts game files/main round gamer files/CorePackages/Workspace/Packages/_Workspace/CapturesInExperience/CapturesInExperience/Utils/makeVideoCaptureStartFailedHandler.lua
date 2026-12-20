-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.makeVideoCaptureStartFailedHandler
-- Decompile time: 1.25 ms

local Parent = script.Parent.Parent
local CapturesToastType = require(Parent.Enums.CapturesToastType)
local ToastTriggered = require(Parent.Actions.ToastTriggered)

return function(a1) -- Line: 6; upvalues: ToastTriggered (val), CapturesToastType (val)
    return function(a1_2) -- Line: 7; upvalues: a1 (val), ToastTriggered (upval), CapturesToastType (upval)
        if a1_2 == Enum.VideoCaptureStartedResult.CapturingAlready then
            a1(ToastTriggered(CapturesToastType.VideoCaptureInitializationCapturingAlreadyError))
            return
        end

        if a1_2 == Enum.VideoCaptureStartedResult.NoDeviceSupport then
            a1(ToastTriggered(CapturesToastType.VideoCaptureInitializationNoDeviceSupportError))
            return
        end

        if a1_2 == Enum.VideoCaptureStartedResult.NoSpaceOnDevice then
            a1(ToastTriggered(CapturesToastType.VideoCaptureInitializationNoSpaceOnDeviceError))
            return
        end

        if a1_2 == Enum.VideoCaptureStartedResult.OtherError then
            a1(ToastTriggered(CapturesToastType.VideoCaptureInitializationOtherError))
        end
    end
end