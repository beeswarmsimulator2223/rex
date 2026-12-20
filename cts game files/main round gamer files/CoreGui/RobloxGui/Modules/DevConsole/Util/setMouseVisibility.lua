-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Util.setMouseVisibility
-- Decompile time: 0.38 ms

local UserInputService = game:GetService("UserInputService")
local VRService = game:GetService("VRService")

return function(a1) -- Line: 6; upvalues: UserInputService (val), VRService (val)
    if a1 then
        UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceShow
        return
    end

    if VRService.VREnabled then
        UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
        return
    end

    UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.None
end