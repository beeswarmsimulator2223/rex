-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Flags.FFlagIntegrationsChromeShortcutTelemetry
-- Decompile time: 0.87 ms

local Chrome = script.Parent.Parent.Parent.Chrome
local EnrolledConsoleExperienceControls = require(Chrome.Flags.EnrolledConsoleExperienceControls)
local v1 = game:DefineFastFlag("IntegrationsChromeShortcutTelemetry", false)

return EnrolledConsoleExperienceControls or v1