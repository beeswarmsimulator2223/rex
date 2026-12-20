-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.FlyoutNavigationItem
-- Decompile time: 1.25 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(script.Parent.Parent.Config.FlyoutContentSettings)

local PrimaryNavigationItem = require(script.Parent.PrimaryNavigationItem)
local useFlyoutItemNavigation = require(script.Parent.Parent.Hooks.useFlyoutItemNavigation)

return function(a1)
    -- Line: 19
    -- upvalues: useFlyoutItemNavigation (val), useLocalization (val), React (val), PrimaryNavigationItem (val)
    return React.createElement(
        PrimaryNavigationItem,
        {
            layoutOrder = a1.layoutOrder,
            onActivated = useFlyoutItemNavigation(a1.item, a1.closeDrawer, a1.buildCreatorWebNavUrl),
            icon = a1.item.icon,
            text = (useLocalization({text = a1.item.textKey})).text,
            notificationCount = a1.item.notificationCount,
            testId = a1.item.itemType,
        }
    )
end