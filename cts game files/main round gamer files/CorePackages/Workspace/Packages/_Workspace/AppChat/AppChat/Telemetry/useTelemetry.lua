-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.useTelemetry
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)
local createTelemetryEmitter = require(script.Parent.createTelemetryEmitter)

return function(a1) -- Line: 7; upvalues: React (val), createTelemetryEmitter (val)
    return createTelemetryEmitter((React.useContext(a1)))
end