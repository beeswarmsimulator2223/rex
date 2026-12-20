-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.isDesktopPlatform
-- Decompile time: 1.26 ms

local UserInputService = game:GetService("UserInputService")
return function() -- Line: 3; upvalues: UserInputService (val)
    local Platform = UserInputService:GetPlatform()
    local v1 = true

    if Platform ~= Enum.Platform.Windows then
        v1 = true

        if Platform ~= Enum.Platform.OSX then
            v1 = Platform == Enum.Platform.UWP
        end
    end

    return v1
end