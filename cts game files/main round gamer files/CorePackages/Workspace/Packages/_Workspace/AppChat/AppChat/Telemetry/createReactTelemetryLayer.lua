-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.createReactTelemetryLayer
-- Decompile time: 2.01 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)

return function(a1, a2) -- Line: 11; upvalues: React (val), Cryo (val)
    local u5 = React.createContext(function() -- Line: 16; upvalues: Cryo (upval), a2 (val)
        return Cryo.Dictionary.union(
            {},
            a2
        )
    end)
    return {
        Context = u5,
        Provider = function(a1_2) -- Line: 23; upvalues: React (upval), a1 (val), Cryo (upval), u5 (val); types: a1_2: table
            local u4 = React.useContext(a1)
            return React.createElement(
                u5.Provider,
                {
                    value = React.useCallback(
                        function() -- Line: 25; upvalues: a1_2 (val), Cryo (upval), u4 (val)
                            local value = a1_2.value

                            if typeof(value) == "function" then
                                value = value()
                            end

                            return Cryo.Dictionary.union(u4(), value)
                        end,
                        {u4, a1_2.value}
                    ),
                },
                a1_2.children
            )
        end,
    }
end