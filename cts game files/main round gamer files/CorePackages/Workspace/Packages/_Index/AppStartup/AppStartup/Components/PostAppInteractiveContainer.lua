-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStartup.AppStartup.Components.PostAppInteractiveContainer
-- Decompile time: 1.68 ms

local AppStartup = script:FindFirstAncestor("AppStartup")
local Parent = AppStartup.Parent

require(AppStartup.AppStartupSequence)
require(Parent.AppCommonLib)

local React = require(Parent.React)

return function(a1) -- Line: 14; upvalues: React (val); types: a1: table
    local v1, u6 = React.useState(a1.appStartupSequence.isInteractive)
    local useEffect = React.useEffect
    local v2 = {a1.appStartupSequence}

    useEffect(
        function() -- Line: 17; upvalues: a1 (val), u6 (val)
            local u14 = nil

            if not a1.appStartupSequence.isInteractive then
                u14 = a1.appStartupSequence.changed:connect(function()
                    -- Line: 23
                    -- upvalues: u6 (upval), a1 (upval), u14 (ref)
                    u6(a1.appStartupSequence.isInteractive)

                    if u14 ~= nil and a1.appStartupSequence.isInteractive then
                        u14:disconnect()

                        u14 = nil
                    end
                end)
            else
                u6(true)
            end

            return if not u14 then nil else u14.disconnect
        end,
        v2
    )

    return React.createElement(
        React.Fragment,
        nil,
        if not v1 then {} else a1.children
    )
end