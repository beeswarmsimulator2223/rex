-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.isSubjectToDesktopPolicies
-- Decompile time: 1.11 ms

local Platform = game:GetService("UserInputService"):GetPlatform()
return function() -- Line: 4; upvalues: Platform (val)
    local v1 = true

    if Platform ~= Enum.Platform.Windows then
        v1 = true

        if Platform ~= Enum.Platform.OSX then
            v1 = Platform == Enum.Platform.UWP
        end
    end

    return v1
end