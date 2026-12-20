-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Flags.FFlagLeaveActionChromeShortcutTelemetry
-- Decompile time: 0.50 ms

local Chrome = script.Parent.Parent.Parent.Chrome
local EnrolledConsoleExperienceControls = require(Chrome.Flags.EnrolledConsoleExperienceControls)
local v1 = game:DefineFastFlag("LeaveActionChromeShortcutTelemetry", false)

return EnrolledConsoleExperienceControls and v1