-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BaseMenu.BaseMenuItem
-- Decompile time: 13.78 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Logger = require(Foundation.Utility.Logger)
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local Icon = require(Foundation.Components.Icon)
local Popover = require(Foundation.Components.Popover)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local useBindable = require(Foundation.Utility.useBindable)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local useComposedRef = (require(Parent.ReactUtils)).useComposedRef

require(Foundation.Enums.InputSize)

local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local Radius = require(Foundation.Enums.Radius)
local BaseMenuItemAccessory = require(script.Parent.BaseMenuItemAccessory)
local BaseMenuContext = require(script.Parent.BaseMenuContext)
local BaseMenuScrollContainer = require(script.Parent.BaseMenuScrollContainer)
local useBaseMenuItemVariants = require(script.Parent.useBaseMenuItemVariants)
local useMenuItemHover = require(script.Parent.useMenuItemHover)
local u101 = {isChecked = false}

local function resolveAccessory(a1) -- Line: 66
    if a1 == nil then
        return nil
    end

    if type(a1) == "string" then
        return {iconName = a1}
    end

    return a1
end

local function getContainerPadding(a1, a2) -- Line: 78; types: a2: boolean
    return {
        left = UDim.new(0, (if not a2 then a1.paddingLeftWithoutCheck else a1.paddingLeftWithCheck) or 0),
        right = UDim.new(0, a1.paddingRight or 0),
    }
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 87
        -- upvalues: withDefaults (val), u101 (val), React (val), BaseMenuContext (val), useTokens (val)
        -- upvalues: useBaseMenuItemVariants (val), useMenuItemHover (val), Logger (val), useBindable (val)
        -- upvalues: useComposedRef (val), getContainerPadding (val), View (val), Icon (val), BuilderIcons (val)
        -- upvalues: BaseMenuItemAccessory (val), Text (val), withCommonProps (val), Constants (val)
        -- upvalues: BaseMenuScrollContainer (val), Popover (val), PopoverSide (val), PopoverAlign (val), Radius (val)
        local v1
        local u5 = withDefaults(a1, u101)
        local u9 = React.useContext(BaseMenuContext)
        local menuHasLeading = if u5.menuHasLeading == nil then
            u9.hasLeading == true
        else
            u5.menuHasLeading
        local menuHasCheck = if u5.menuHasCheck == nil then
            u5.isChecked == true
        else
            u5.menuHasCheck
        local u22 = useTokens()
        local size = u5.size

        if not size then
            size = u9.size
        end

        local depth = u9.depth
        local u33 = u5.children ~= nil
        local u43 = u33

        if u43 then
            u43 = u9.hoverOpenPath[depth] == u5.id
        end

        local leading = u5.leading or u5.icon
        local v2 = if leading == nil then
            nil
        else
            if type(leading) ~= "string" then leading else {iconName = leading}
        local trailing = u5.trailing
        local v3 = if trailing == nil then
            nil
        else
            if type(trailing) ~= "string" then trailing else {iconName = trailing}
        local v4 = useBaseMenuItemVariants(u22, size, u9.maxHeight ~= nil)
        local v5 = React.useRef(nil)
        local v6 = false

        if u5.isChecked == true then
            v6 = not u33
        end

        local u107, u108 = React.useState(false)
        local u113 = React.useCallback(
            function() -- Line: 109; upvalues: u108 (val)
                u108(true)
            end,
            {}
        )
        local u119 = v2 ~= nil
        local useEffect = React.useEffect
        local v7 = {u119, u9.setHasLeading}

        useEffect(
            function() -- Line: 114; upvalues: u119 (val), u9 (val)
                if u119 and u9.setHasLeading then
                    u9.setHasLeading()
                end
            end,
            v7
        )

        useMenuItemHover({
            itemRef = v5,
            id = u5.id,
            depth = depth,
            isSubmenu = u33,
            isDisabled = u5.isDisabled,
            hoverOpenAtDepth = u9.hoverOpenAtDepth,
            hoverCloseAtDepth = u9.hoverCloseAtDepth,
        })

        local useCallback_2 = React.useCallback
        v7 = {
            u33,
            u5.isDisabled,
            u43,
            depth,
            u5.id,
            u5.onActivated,
            u9.onActivated,
            u9.onNestedLeafActivated,
            u9.hoverOpenAtDepth,
            u9.hoverReset,
        }
        local v8 = useCallback_2(
            function() -- Line: 131; upvalues: u33 (val), u5 (val), u9 (val), u43 (val), depth (val), Logger (upval)
                if u33 then
                    if u5.isDisabled then
                        return
                    end

                    if u9.hoverOpenAtDepth and not u43 then
                        u9.hoverOpenAtDepth(depth, u5.id, true)
                        return
                    end

                    return
                end

                if u9.hoverReset then
                    u9.hoverReset()
                end

                local onActivated = if not u5.onActivated then
                    u9.onActivated
                else
                    u5.onActivated

                if onActivated then
                    onActivated(u5.id)
                else
                    Logger:warning("Menu should have either onActivated on itself or on all of its children")
                end

                if depth > 1 and u9.onNestedLeafActivated then
                    u9.onNestedLeafActivated()
                end
            end,
            v7
        )
        local useCallback_3 = React.useCallback
        local v9 = {u9.hoverReset}
        local v10 = useCallback_3(
            function() -- Line: 172; upvalues: u9 (val)
                if u9.hoverReset then
                    u9.hoverReset()
                end
            end,
            v9
        )
        v7 = useBindable(u9.maxHeight)
        local v11 = {u22}
        v9 = React.useMemo(
            function() -- Line: 180; upvalues: u22 (val)
                return {
                    radius = UDim.new(0, u22.Radius.Small),
                    offset = u22.Size.Size_200,
                    borderWidth = u22.Stroke.Thicker,
                }
            end,
            v11
        )
        local v12 = useComposedRef(v5, a2)
        v11 = getContainerPadding(v4.container, menuHasCheck)
        local v13 = {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 0),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
        local gap = v4.wrapper and v4.wrapper.gap or 0
        local v14 = nil

        if menuHasCheck then
            v14 = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = ("%* %*"):format(v4.slotAlign.tag, v4.check.tag),
                    testId = ("%*--check-column"):format(u5.testId),
                },
                {
                    Check = if not v6 then
                        nil
                    else
                        React.createElement(
                            Icon,
                            {
                                name = BuilderIcons.Icon.Check,
                                style = v4.check.style,
                                size = v4.check.size,
                                testId = ("%*--checkmark"):format(u5.testId),
                            }
                        ),
                }
            )
        end

        local v15 = nil

        if v2 ~= nil then
            v15 = React.createElement(
                BaseMenuItemAccessory,
                {
                    LayoutOrder = 1,
                    accessory = v2,
                    iconVariant = v4.icon,
                    size = size,
                    tokens = u22,
                    testId = ("%*--leading"):format(u5.testId),
                }
            )
        elseif menuHasLeading then
            v15 = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = ("%* %*"):format(v4.slotAlign.tag, v4.icon.tag),
                }
            )
        end

        local v16 = React.createElement(
            Text,
            {LayoutOrder = 2, Text = u5.text, tag = v4.text.tag}
        )
        local v17 = nil

        if u33 then
            v17 = React.createElement(
                Icon,
                {
                    LayoutOrder = 3,
                    name = BuilderIcons.Icon.ChevronSmallRight,
                    style = v4.check.style,
                    size = v4.chevron.size,
                    testId = ("%*--chevron"):format(u5.testId),
                }
            )
        elseif v3 ~= nil then
            v17 = React.createElement(
                BaseMenuItemAccessory,
                {
                    LayoutOrder = 3,
                    accessory = v3,
                    iconVariant = v4.icon,
                    size = size,
                    tokens = u22,
                    testId = ("%*--trailing"):format(u5.testId),
                }
            )
        end

        local v18 = React.createElement(
            View,
            withCommonProps(
                u5,
                {
                    GroupTransparency = if not u5.isDisabled then nil else Constants.DISABLED_TRANSPARENCY,
                    isDisabled = u5.isDisabled,
                    onActivated = v8,
                    selection = {Selectable = not u5.isDisabled},
                    cursor = v9,
                    tag = v4.container.tag,
                    padding = v11,
                    layout = v13,
                    ref = v12,
                }
            ),
            {
                Check = v14,
                Wrapper = React.createElement(
                    View,
                    {
                        LayoutOrder = 2,
                        tag = "auto-xy",
                        flexItem = {FlexMode = Enum.UIFlexMode.Fill},
                        layout = {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDim.new(0, gap),
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        },
                    },
                    {Leading = v15, Title = v16, Trailing = v17}
                ),
            }
        )
        local useMemo_2 = React.useMemo
        local v19 = {
            u9.onActivated,
            u9.onNestedLeafActivated,
            size,
            u107,
            u9.hoverOpenPath,
            u9.hoverOpenAtDepth,
            u9.hoverCloseAtDepth,
            u9.hoverReset,
            depth,
            u9.maxHeight,
        }
        local v20 = useMemo_2(
            function() -- Line: 297; upvalues: u9 (val), size (val), u107 (val), u113 (val), depth (val)
                return {
                    onActivated = u9.onActivated,
                    onNestedLeafActivated = u9.onNestedLeafActivated,
                    size = size,
                    hasLeading = u107,
                    setHasLeading = u113,
                    hoverOpenPath = u9.hoverOpenPath,
                    hoverOpenAtDepth = u9.hoverOpenAtDepth,
                    hoverCloseAtDepth = u9.hoverCloseAtDepth,
                    hoverReset = u9.hoverReset,
                    depth = depth + 1,
                    maxHeight = u9.maxHeight,
                }
            end,
            v19
        )

        if not u33 then
            return v18
        end

        local Standard = u22.Stroke.Standard
        local size_2 = v4.groupPadding.size
        local v21 = React.createElement(
            BaseMenuContext.Provider,
            {value = v20},
            u5.children
        )

        return React.createElement(
            React.Fragment,
            nil,
            {
                Item = v18,
                Submenu = React.createElement(
                    Popover.Root,
                    {isOpen = u43, testId = ("%*--submenu"):format(u5.testId)},
                    {
                        Anchor = React.createElement(
                            Popover.Anchor,
                            {anchorRef = v5}
                        ),
                        Content = React.createElement(
                            Popover.Content,
                            {
                                hasArrow = false,
                                side = {
                                    position = PopoverSide.Right,
                                    offset = size_2 / 2 + Standard,
                                },
                                align = {position = PopoverAlign.Start, offset = -size_2},
                                onPressedOutside = v10,
                                backgroundStyle = u22.Color.Surface.Surface_200,
                                radius = Radius.Medium,
                            },
                            if not v1 then
                                React.createElement(
                                    View,
                                    {tag = v4.submenuContent.tag},
                                    v21
                                )
                            else
                                React.createElement(
                                    BaseMenuScrollContainer,
                                    {
                                        maxHeight = v7,
                                        scrollViewProps = {tag = v4.submenuContent.tag},
                                    },
                                    v21
                                )
                        ),
                    }
                ),
            }
        )
    end)
)