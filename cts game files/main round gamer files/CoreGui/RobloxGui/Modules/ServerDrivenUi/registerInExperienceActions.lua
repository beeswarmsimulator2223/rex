-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ServerDrivenUi.registerInExperienceActions
-- Decompile time: 0.59 ms

local CorePackages = game:GetService("CorePackages")
return function() -- Line: 4; upvalues: CorePackages (val)
    require(CorePackages.Workspace.Packages.SduiSharedContent).registerSharedActions()
    require(CorePackages.Workspace.Packages.ServerDrivenUi).registerDiscoveryActions()
end