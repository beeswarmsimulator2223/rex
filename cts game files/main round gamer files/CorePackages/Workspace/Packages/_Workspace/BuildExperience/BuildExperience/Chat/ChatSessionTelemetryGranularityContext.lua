-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.ChatSessionTelemetryGranularityContext
-- Decompile time: 0.84 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return React.createContext(nil)