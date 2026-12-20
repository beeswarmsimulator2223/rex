-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Hooks.useWebViewReturn
-- Decompile time: 1.92 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage

require(Parent.Navigation)

local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local u24, u25 = require(Parent.Signals).createSignal(0)

return function(a1) -- Line: 19; upvalues: React (val), RoactNavigation (val), AppPage (val), u25 (val), u24 (val)
    local v1 = {a1}
    React.useEffect(
        function() -- Line: 20; upvalues: a1 (val), RoactNavigation (upval), AppPage (upval), u25 (upval), u24 (upval)
            local u6 = a1.addListener(
                RoactNavigation.Events.Action,
                function(a1) -- Line: 21; upvalues: AppPage (upval), u25 (upval), u24 (upval)
                    local lastState = a1.lastState

                    if lastState and lastState.routeName == AppPage.GenericWebPage then
                        u25(u24(false) + 1)
                    end
                end
            )
            return function() -- Line: 27; upvalues: u6 (val)
                u6.remove()
            end
        end,
        v1
    )

    return u24
end