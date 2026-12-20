-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.cameraDevicesHelper
-- Decompile time: 0.73 ms

local VideoCaptureService = game:GetService("VideoCaptureService")
local u5 = nil

VideoCaptureService.DevicesChanged:Connect(function() -- Line: 4; upvalues: u5 (ref), VideoCaptureService (val)
    u5 = VideoCaptureService:GetCameraDevices()
end)

return {
    GetDevices = function() -- Line: 8; upvalues: u5 (ref), VideoCaptureService (val)
        if not u5 then
            u5 = VideoCaptureService:GetCameraDevices()
        end

        return u5
    end,
}