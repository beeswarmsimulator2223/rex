-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.utils.deviceInfo
-- Decompile time: 1.47 ms

local UserInputService = game:GetService("UserInputService")
local NotificationsCommon = script:FindFirstAncestor("NotificationsCommon")
local isTenFootInterface = (require(NotificationsCommon.Parent.AppCommonLib)).isTenFootInterface

return {
    isDesktopDevice = function() -- Line: 6; upvalues: UserInputService (val)
        local None = Enum.Platform.None
        pcall(function() -- Line: 8; upvalues: None (ref), UserInputService (upval)
            None = UserInputService:GetPlatform()
        end)

        local v1 = true

        if None ~= Enum.Platform.Windows then
            v1 = true

            if None ~= Enum.Platform.OSX then
                v1 = None == Enum.Platform.UWP
            end
        end

        return v1
    end,
    isConsole = function() -- Line: 14; upvalues: isTenFootInterface (val)
        return isTenFootInterface()
    end,
}