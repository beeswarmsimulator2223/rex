-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEnableConsoleExpControls
-- Decompile time: 3.05 ms

local Parent = script.Parent
local FFlagEnableConsoleExpControlsIXP = require(Parent:WaitForChild("FFlagEnableConsoleExpControlsIXP"))
local FFlagEnableInExperienceHandheldControls = require(Parent:WaitForChild("FFlagEnableInExperienceHandheldControls"))
local v1 = game:DefineFastFlag("EnableConsoleExpControls684", false)

return FFlagEnableConsoleExpControlsIXP or FFlagEnableInExperienceHandheldControls or v1