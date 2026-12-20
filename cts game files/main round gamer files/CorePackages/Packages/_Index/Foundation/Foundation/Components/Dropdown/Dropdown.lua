-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dropdown.Dropdown
-- Decompile time: 5.19 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local BaseMenu = require(Foundation.Components.BaseMenu)
local Popover = require(Foundation.Components.Popover)

require(Foundation.Components.Types)

local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local InputSize = require(Foundation.Enums.InputSize)
local InputVariant = require(Foundation.Enums.InputVariant)
local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local Radius = require(Foundation.Enums.Radius)
local DropdownControl = require(script.Parent.DropdownControl)
local markSelectedItem = require(script.Parent.markSelectedItem)
local u59 = {testId = "--foundation-dropdown", variant = InputVariant.Standard}
u59.width = UDim.new(0, 400)
u59.size = InputSize.Medium
local u66 = {offset = 5, position = PopoverSide.Bottom}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 95
        -- upvalues: withDefaults (val), u59 (val), React (val), markSelectedItem (val), Popover (val)
        -- upvalues: DropdownControl (val), withCommonProps (val), PopoverAlign (val), u66 (val), Radius (val)
        -- upvalues: BaseMenu (val)
        local v1
        local u5 = withDefaults(a1, u59)
        local v2, u10 = React.useState(false)
        local u14 = React.useRef(nil)
        local u18, u19 = React.useState(nil)
        local v3 = React.useCallback(
            function(a1) -- Line: 100; upvalues: u14 (val), u19 (val); types: a1: userdata?
                u14.current = a1
                u19(a1)
            end,
            {}
        )
        local v4 = {u18}

        React.useImperativeHandle(
            a2,
            function() -- Line: 104; upvalues: u18 (val)
                return u18
            end,
            v4
        )

        local v5, u36 = React.useBinding(u5.width)
        v1, v4 = markSelectedItem(u5.items, u5.value)
        local v6 = React.useCallback(
            function() -- Line: 113; upvalues: u10 (val)
                u10(function(a1) -- Line: 114
                    return not a1
                end)
            end,
            {}
        )
        local v7 = React.useCallback(
            function() -- Line: 119; upvalues: u10 (val)
                u10(false)
            end,
            {}
        )
        local useCallback_4 = React.useCallback
        local v8 = {u5.onItemChanged}
        local v9 = useCallback_4(
            function(a1) -- Line: 123; upvalues: u10 (val), u5 (val)
                u10(false)
                u5.onItemChanged(a1)
            end,
            v8
        )
        local useCallback_5 = React.useCallback
        local v10 = {u36, a1.onAbsoluteSizeChanged}
        u5.onAbsoluteSizeChanged = useCallback_5(
            function(a1_2) -- Line: 128; upvalues: a1 (val), u36 (val); types: a1_2: userdata
                if a1.onAbsoluteSizeChanged then
                    a1.onAbsoluteSizeChanged(a1_2)
                end

                u36(UDim.new(0, a1_2.AbsoluteSize.X))
            end,
            v10
        )

        return React.createElement(
            Popover.Root,
            {isOpen = v2},
            {
                DropdownControl = React.createElement(
                    DropdownControl,
                    withCommonProps(
                        u5,
                        {
                            variant = u5.variant,
                            onActivated = v6,
                            hasError = u5.hasError,
                            isDisabled = u5.isDisabled,
                            item = v4,
                            placeholder = u5.placeholder,
                            isMenuOpen = v2,
                            width = u5.width,
                            size = u5.size,
                            label = u5.label,
                            hint = u5.hint,
                            inputRef = v3,
                            Selectable = u5.Selectable,
                            NextSelectionUp = u5.NextSelectionUp,
                            NextSelectionDown = u5.NextSelectionDown,
                            NextSelectionLeft = u5.NextSelectionLeft,
                            NextSelectionRight = u5.NextSelectionRight,
                        }
                    )
                ),
                Anchor = React.createElement(
                    Popover.Anchor,
                    {anchorRef = u14}
                ),
                Menu = React.createElement(
                    Popover.Content,
                    {
                        hasArrow = false,
                        align = PopoverAlign.End,
                        side = u66,
                        onPressedOutside = v7,
                        radius = Radius.Medium,
                        selection = u5.selection,
                        selectionGroup = u5.selectionGroup,
                    },
                    React.createElement(
                        BaseMenu.Root,
                        {
                            couldGrow = true,
                            size = u5.size,
                            width = v5,
                            items = v1,
                            maxHeight = u5.maxHeight,
                            onActivated = v9,
                            radius = Radius.Medium,
                            scrollingFrameRef = u5.scrollingFrameRef,
                            testId = ("%*--menu"):format(u5.testId),
                        }
                    )
                ),
            }
        )
    end)
)