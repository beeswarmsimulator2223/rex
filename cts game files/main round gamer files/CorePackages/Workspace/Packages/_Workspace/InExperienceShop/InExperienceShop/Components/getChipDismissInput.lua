-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.getChipDismissInput
-- Decompile time: 0.46 ms

local UserInputService = game:GetService("UserInputService")
return function() -- Line: 3; upvalues: UserInputService (val)
    return UserInputService.MouseEnabled, UserInputService.TouchEnabled
end