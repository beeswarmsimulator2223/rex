-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.connectTelemetry
-- Decompile time: 1.50 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)

return function(a1) -- Line: 8; upvalues: useTelemetry (val), React (val), Cryo (val)
    return function(a1_2) -- Line: 9; upvalues: useTelemetry (upval), a1 (val), React (upval), Cryo (upval)
        return function(a1_3)
            -- Line: 10
            -- upvalues: useTelemetry (upval), a1 (upval), React (upval), a1_2 (val), Cryo (upval)
            return React.createElement(
                a1_2,
                Cryo.Dictionary.union(
                    a1_3,
                    {telemetry = useTelemetry(a1)}
                )
            )
        end
    end
end