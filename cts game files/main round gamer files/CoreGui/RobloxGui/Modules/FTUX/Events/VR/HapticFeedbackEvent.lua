-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Events.VR.HapticFeedbackEvent
-- Decompile time: 0.59 ms

local HapticService = game:GetService("HapticService")
require(script.Parent.Parent.EventType)

return {
    Name = "HapticFeedbackEvent",
    StartEvent = function() -- Line: 10; upvalues: HapticService (val)
        local Gamepad1 = Enum.UserInputType.Gamepad1
        local Gamepad2 = Enum.UserInputType.Gamepad2

        HapticService:SetMotor(Gamepad1, Enum.VibrationMotor.Large, 10)
        HapticService:SetMotor(Gamepad2, Enum.VibrationMotor.Large, 10)
        task.wait(1)
        HapticService:SetMotor(Gamepad1, Enum.VibrationMotor.Large, 0)
        HapticService:SetMotor(Gamepad2, Enum.VibrationMotor.Large, 0)
    end,
}