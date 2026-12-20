-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.Hooks.useIsSpatial
-- Decompile time: 1.15 ms

local Parent = script:FindFirstAncestor("Responsive").Parent
local React = require(Parent.React)
local AppCommonLib = require(Parent.AppCommonLib)

return function() -- Line: 5; upvalues: React (val), AppCommonLib (val)
    local v1, u5 = React.useState(AppCommonLib.isSpatial)
    React.useEffect(
        function() -- Line: 7; upvalues: u5 (val), AppCommonLib (upval)
            u5(AppCommonLib.isSpatial())

            local u8 = AppCommonLib.connectToIsSpatialChanged(function(a1)
                -- Line: 9
                -- upvalues: u5 (upval)
                -- types: a1: boolean
                u5(a1)
            end)

            return function() -- Line: 12; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    return v1
end