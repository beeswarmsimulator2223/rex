-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Flags.FFlagLoggingGamepadOpenExpControlsMenu
-- Decompile time: 0.53 ms

local Chrome = script.Parent.Parent.Parent.Chrome
local EnrolledConsoleExperienceControls = require(Chrome.Flags.EnrolledConsoleExperienceControls)
local v1 = game:DefineFastFlag("LoggingGamepadOpenExpControlsMenu", false)

return EnrolledConsoleExperienceControls and v1