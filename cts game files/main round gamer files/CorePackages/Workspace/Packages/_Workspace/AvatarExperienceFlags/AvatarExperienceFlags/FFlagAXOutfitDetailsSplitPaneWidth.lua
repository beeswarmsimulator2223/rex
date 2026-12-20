-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXOutfitDetailsSplitPaneWidth
-- Decompile time: 1.39 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceFlags")).Parent
local FFlagEnableSplitPane = (require(Parent.SharedFlags)).FFlagEnableSplitPane

return game:DefineFastFlag("AXOutfitDetailsSplitPaneWidth", false) and FFlagEnableSplitPane