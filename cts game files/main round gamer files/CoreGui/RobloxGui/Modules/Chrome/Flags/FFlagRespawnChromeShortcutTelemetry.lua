-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Flags.FFlagRespawnChromeShortcutTelemetry
-- Decompile time: 0.44 ms

local Chrome = script.Parent.Parent.Parent.Chrome
local EnrolledConsoleExperienceControls = require(Chrome.Flags.EnrolledConsoleExperienceControls)
local v1 = game:DefineFastFlag("RespawnChromeShortcutTelemetry", false)

return EnrolledConsoleExperienceControls and v1