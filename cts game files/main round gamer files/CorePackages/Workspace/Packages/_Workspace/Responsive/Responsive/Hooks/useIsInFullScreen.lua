-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.Hooks.useIsInFullScreen
-- Decompile time: 7.98 ms

local Parent = script:FindFirstAncestor("Responsive").Parent
local React = require(Parent.React)
local RoactServiceTags = require(Parent.RoactServiceTags)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService

return function() -- Line: 6; upvalues: useRoactService (val), RoactServiceTags (val), React (val)
    local u3 = useRoactService(RoactServiceTags.AppUserGameSettings)
    local v1, u10 = React.useState(u3:InFullScreen())

    React.useEffect(
        function() -- Line: 10; upvalues: u10 (val), u3 (val)
            u10(u3:InFullScreen())

            local u11 = u3.FullscreenChanged:Connect(function(a1)
                -- Line: 12
                -- upvalues: u10 (upval)
                -- types: a1: boolean
                u10(a1)
            end)

            return function() -- Line: 16; upvalues: u11 (val)
                u11:Disconnect()
            end
        end,
        {}
    )

    return v1
end