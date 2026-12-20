-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Menu.Menu
-- Decompile time: 4.64 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local BaseMenu = require(Foundation.Components.BaseMenu)
local Popover = require(Foundation.Components.Popover)

require(Foundation.Components.Types)

local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local InputSize = require(Foundation.Enums.InputSize)
local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local Radius = require(Foundation.Enums.Radius)
local u50 = {
    testId = "--foundation-menu",
    size = InputSize.Medium,
    side = PopoverSide.Bottom,
    align = PopoverAlign.Start,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 71
        -- upvalues: withDefaults (val), u50 (val), useTokens (val), React (val), Popover (val), withCommonProps (val)
        -- upvalues: Radius (val), BaseMenu (val)
        local v1 = withDefaults(a1, u50)
        local v2 = useTokens()

        return React.createElement(
            Popover.Root,
            {isOpen = v1.isOpen, testId = v1.testId},
            {
                Anchor = React.createElement(
                    Popover.Anchor,
                    withCommonProps(
                        v1,
                        {anchorRef = v1.anchorRef}
                    ),
                    if not v1.anchorRef then v1.children else nil
                ),
                Content = React.createElement(
                    Popover.Content,
                    {
                        hasArrow = false,
                        side = {
                            position = v1.side,
                            offset = v2.Stroke.Standard + v2.Padding.Small,
                        },
                        align = v1.align,
                        onPressedOutside = v1.onPressedOutside,
                        backgroundStyle = v2.Color.Surface.Surface_200,
                        radius = Radius.Medium,
                        ref = a2,
                        selection = v1.selection,
                        selectionGroup = v1.selectionGroup,
                        keepMounted = v1.keepMounted,
                        isFocusable = v1.isFocusable,
                    },
                    React.createElement(
                        React.Fragment,
                        nil,
                        {
                            Menu = React.createElement(
                                BaseMenu.Root,
                                {
                                    items = v1.items,
                                    size = v1.size,
                                    width = v1.width,
                                    maxHeight = v1.maxHeight,
                                    onActivated = v1.onActivated,
                                    onNestedLeafActivated = v1.onPressedOutside,
                                    radius = Radius.Medium,
                                    isOpen = if not v1.keepMounted then nil else v1.isOpen,
                                }
                            ),
                        }
                    )
                ),
            }
        )
    end)
)