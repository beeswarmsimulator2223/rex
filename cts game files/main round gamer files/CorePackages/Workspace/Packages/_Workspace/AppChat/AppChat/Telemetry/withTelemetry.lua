-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.withTelemetry
-- Decompile time: 1.13 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)
local createTelemetryEmitter = require(script.Parent.createTelemetryEmitter)

return function(a1) -- Line: 7; upvalues: createTelemetryEmitter (val), React (val)
    return function(a1_2) -- Line: 8; upvalues: createTelemetryEmitter (upval), React (upval), a1 (val)
        assert(type(a1_2) == "function", "Expect renderCallback to be a function.")
        return React.createElement(
            a1.Consumer,
            {
                render = function(a1) -- Line: 11; upvalues: createTelemetryEmitter (upval), a1_2 (val); types: a1: function
                    return a1_2((createTelemetryEmitter(a1)))
                end,
            }
        )
    end
end