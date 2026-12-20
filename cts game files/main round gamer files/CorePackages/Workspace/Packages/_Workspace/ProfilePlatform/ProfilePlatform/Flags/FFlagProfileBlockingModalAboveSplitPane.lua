-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Flags.FFlagProfileBlockingModalAboveSplitPane
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local FFlagEnableSplitPane = (require(Parent.SharedFlags)).FFlagEnableSplitPane

return game:DefineFastFlag("ProfileBlockingModalAboveSplitPane", false) and FFlagEnableSplitPane