-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Components.SocialTabBar
-- Decompile time: 2.12 ms

local Parent = script:FindFirstAncestor("SocialTabsPage").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Tabs = Foundation.Tabs
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize
local View = Foundation.View
local useNavigation = require(Parent.Navigation).useNavigation

return function(a1)
    -- Line: 19
    -- upvalues: useNavigation (val), React (val), View (val), Tabs (val), InputSize (val), FillBehavior (val)
    -- types: a1: table
    local u2 = useNavigation()
    local routeName = u2.state.routes[u2.state.index].routeName
    local v1, u13 = React.useState(routeName)
    local v2 = {u2}
    local v3 = React.useCallback(
        function(a1) -- Line: 24; upvalues: u13 (val), u2 (val)
            u13(a1)
            u2.navigate(a1)
        end,
        v2
    )
    local v4 = {routeName}

    React.useEffect(
        function() -- Line: 29; upvalues: u13 (val), routeName (val)
            u13(function(a1) -- Line: 30; upvalues: routeName (upval)
                if a1 ~= routeName then
                    return routeName
                end

                return a1
            end)
        end,
        v4
    )

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y bg-surface-0", LayoutOrder = a1.layoutOrder},
        {
            SocialTabs = React.createElement(
                Tabs,
                {
                    activeTabId = v1,
                    size = InputSize.Medium,
                    fillBehavior = FillBehavior.Fill,
                    onActivated = v3,
                    tabs = a1.tabs,
                }
            ),
        }
    )
end