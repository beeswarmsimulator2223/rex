-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupSidebarPage.GroupSidebarHeaderBar
-- Decompile time: 6.99 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local IconName = Foundation.Enums.IconName

local function backButton(a1, a2)
    -- Line: 21
    -- upvalues: React (val), Foundation (val), IconName (val)
    -- types: a1: table, a2: number?
    return React.createElement(
        Foundation.IconButton,
        {
            isCircular = true,
            testId = "GroupSidebar.Back",
            icon = IconName.ChevronLargeLeft,
            size = Foundation.Enums.InputSize.Medium,
            variant = Foundation.Enums.ButtonVariant.Utility,
            onActivated = a1.onBack,
            LayoutOrder = a2,
        }
    )
end

local function createAction(a1, a2) -- Line: 34; upvalues: React (val), Foundation (val); types: a1: table
    return React.createElement(
        Foundation.View,
        {tag = "row align-y-center auto-xy", LayoutOrder = 3},
        {
            Tooltip = React.createElement(
                Foundation.Tooltip,
                {title = a1.createLabel or ""},
                {Create = a2}
            ),
        }
    )
end

local function CompactHeaderBar(a1)
    -- Line: 46
    -- upvalues: React (val), Foundation (val), backButton (val), createAction (val), IconName (val)
    -- types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "col size-full-0 auto-y",
            testId = "GroupSidebar.Header",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Bar = React.createElement(
                Foundation.View,
                {tag = "row align-y-center gap-small size-full-1400 padding-x-medium", LayoutOrder = 1},
                {
                    Back = backButton(a1, 1),
                    Label = React.createElement(
                        Foundation.View,
                        {tag = "row align-y-center fill size-0-full", LayoutOrder = 2},
                        {
                            Title = React.createElement(
                                Foundation.Text,
                                {
                                    tag = "size-full-0 auto-y text-heading-medium text-align-x-left text-truncate-end content-emphasis",
                                    testId = "GroupSidebar.Title",
                                    Text = a1.title,
                                }
                            ),
                        }
                    ),
                    Actions = createAction(
                        a1,
                        React.createElement(
                            Foundation.IconButton,
                            {
                                isCircular = true,
                                testId = "GroupSidebar.Create",
                                icon = IconName.PlusSmall,
                                size = Foundation.Enums.InputSize.Medium,
                                variant = Foundation.Enums.ButtonVariant.Utility,
                                onActivated = a1.onCreate,
                                isDisabled = not a1.canCreate,
                            }
                        )
                    ),
                }
            ),
            Divider = React.createElement(
                Foundation.View,
                {tag = "size-full-0 auto-y padding-x-large padding-top-xsmall", LayoutOrder = 2},
                {
                    Line = React.createElement(
                        Foundation.Divider,
                        {}
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 95
    -- upvalues: Foundation (val), React (val), CompactHeaderBar (val), backButton (val), createAction (val)
    -- upvalues: IconName (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()

    if a1.isCompactTouch then
        return React.createElement(CompactHeaderBar, a1)
    end

    local v2 = UDim.new(0, v1.Padding.Medium)

    return React.createElement(
        Foundation.View,
        {
            tag = "col size-full-0 auto-y",
            testId = "GroupSidebar.Header",
            padding = {top = v2, left = v2, right = v2},
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Bar = React.createElement(
                Foundation.View,
                {
                    tag = "row align-y-center size-full-1000 padding-left-xsmall padding-right-small",
                    LayoutOrder = 1,
                },
                {
                    Back = React.createElement(
                        Foundation.View,
                        {tag = "size-1000-1000", LayoutOrder = 1},
                        {Button = backButton(a1)}
                    ),
                    Label = React.createElement(
                        Foundation.View,
                        {tag = "fill size-0-full padding-x-small", LayoutOrder = 2},
                        {
                            Title = React.createElement(
                                Foundation.Text,
                                {
                                    tag = "size-full text-title-large text-align-x-left text-truncate-end content-emphasis",
                                    testId = "GroupSidebar.Title",
                                    Text = a1.title,
                                }
                            ),
                        }
                    ),
                    Actions = createAction(
                        a1,
                        React.createElement(
                            Foundation.View,
                            {
                                tag = "col align-x-center align-y-center size-600-600 radius-small",
                                testId = "GroupSidebar.Create",
                                onActivated = if not a1.canCreate then nil else a1.onCreate,
                                isDisabled = not a1.canCreate,
                                GroupTransparency = if not a1.canCreate then 0.5 else nil,
                            },
                            {
                                Icon = React.createElement(
                                    Foundation.Icon,
                                    {
                                        name = IconName.PlusSmall,
                                        size = Foundation.Enums.IconSize.Large,
                                        style = v1.Color.Content.Emphasis,
                                    }
                                ),
                            }
                        )
                    ),
                }
            ),
            Divider = React.createElement(
                Foundation.View,
                {
                    tag = "size-full-0 auto-y",
                    LayoutOrder = 2,
                    padding = {
                        top = v2,
                        left = UDim.new(0, v1.Padding.XSmall),
                        right = UDim.new(0, v1.Padding.XSmall),
                    },
                },
                {
                    Line = React.createElement(
                        Foundation.Divider,
                        {}
                    ),
                }
            ),
        }
    )
end