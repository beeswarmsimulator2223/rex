-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.Layouts.TabsLayout
-- Decompile time: 1.09 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

return function(a1) -- Line: 17; upvalues: React (val), Foundation (val); types: a1: table
    return React.createElement(
        Foundation.View,
        {tag = "col size-full"},
        {
            Tabs = React.createElement(
                Foundation.Tabs,
                {
                    LayoutOrder = 1,
                    tabs = a1.tabs,
                    size = Foundation.Enums.InputSize.XSmall,
                    activeTabId = a1.activeTabId,
                    onActivated = a1.onTabActivated,
                    testId = a1.testId,
                }
            ),
            ContentContainer = React.createElement(
                Foundation.View,
                {tag = "grow size-full-0", LayoutOrder = 2},
                {a1.children}
            ),
        }
    )
end