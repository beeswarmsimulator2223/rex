-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceTopBar.InExperienceTopBar.Stores
-- Decompile time: 0.51 ms

local InExperienceTopBar = script:FindFirstAncestor("InExperienceTopBar")
return {
    GetTopBarStore = if not require(InExperienceTopBar.Flags).FFlagTopBarSignalizeSetCores then
        nil
    else
        require(script.GetTopBarStore),
}