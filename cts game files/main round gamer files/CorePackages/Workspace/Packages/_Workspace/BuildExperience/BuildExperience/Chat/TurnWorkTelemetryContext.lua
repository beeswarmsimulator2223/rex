-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.TurnWorkTelemetryContext
-- Decompile time: 0.40 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Telemetry.createTurnWorkTelemetry)

return React.createContext(nil)