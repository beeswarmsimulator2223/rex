-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Flags.EnrolledConsoleExperienceControls
-- Decompile time: 0.76 ms

local CorePackages = game:GetService("CorePackages")
local FFlagEnableInExperienceHandheldControls = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagEnableInExperienceHandheldControls
local Chrome = script.Parent.Parent.Parent.Chrome
local FFlagUnibarMenuOpenHamburger = require(Chrome.Flags.FFlagUnibarMenuOpenHamburger)
local FFlagUnibarMenuOpenSubmenu_2 = require(Chrome.Flags.FFlagUnibarMenuOpenSubmenu)

return FFlagUnibarMenuOpenHamburger or FFlagUnibarMenuOpenSubmenu_2 or FFlagEnableInExperienceHandheldControls