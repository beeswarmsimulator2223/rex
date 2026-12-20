-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ServerDrivenUi.registerInExperienceComponents
-- Decompile time: 0.48 ms

local CorePackages = game:GetService("CorePackages")
return function() -- Line: 4; upvalues: CorePackages (val)
    require(CorePackages.Workspace.Packages.SduiSharedContent).registerSharedUiComponents()
    require(CorePackages.Workspace.Packages.SduiFoundation).registerFoundationComponents()
    require(CorePackages.Workspace.Packages.ServerDrivenUi).registerDiscoveryUiComponents()
end