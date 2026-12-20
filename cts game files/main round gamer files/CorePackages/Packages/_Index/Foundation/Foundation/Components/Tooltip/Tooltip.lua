-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Tooltip.Tooltip
-- Decompile time: 8.72 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local UserInputService = require(Foundation.Utility.Wrappers).Services.UserInputService
local Constants = require(Foundation.Constants)
local Logger = require(Foundation.Utility.Logger)
local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverContext = require(Foundation.Components.Popover.PopoverContext)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local Radius = require(Foundation.Enums.Radius)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local Popover = require(Foundation.Components.Popover)
local u72 = {
    hasArrow = true,
    testId = "--foundation-tooltip",
    align = PopoverAlign.Start,
    side = PopoverSide.Right,
}

local function AnchorWrapper(a1)
    -- Line: 53
    -- upvalues: React (val), PopoverContext (val), Logger (val), Popover (val), withCommonProps (val)
    local u4 = React.useContext(PopoverContext)
    local u8 = React.useRef(nil)
    local useEffect = React.useEffect
    local v1 = {u4.anchor, a1.onHover}

    useEffect(
        function() -- Line: 57; upvalues: u4 (val), Logger (upval), u8 (val), a1 (val)
            if u4.anchor ~= nil then
                if typeof(u4.anchor) ~= "Instance" then
                    Logger:warning("MeasurableRef cannot be an anchor for the tooltip")
                    return
                end

                u8.current = (u4.anchor:GetPropertyChangedSignal("GuiState")):Connect(function()
                    -- Line: 63
                    -- upvalues: a1 (upval), u4 (upval)
                    a1.onHover(u4.anchor.GuiState == Enum.GuiState.Hover)
                end)
            end

            return function() -- Line: 68; upvalues: u8 (upval)
                if u8.current ~= nil then
                    u8.current:Disconnect()
                end
            end
        end,
        v1
    )

    return React.createElement(
        Popover.Anchor,
        withCommonProps(
            a1,
            {}
        ),
        a1.children
    )
end

return React.memo(function(a1)
    -- Line: 78
    -- upvalues: withDefaults (val), u72 (val), React (val), useTokens (val), useScaledValue (val), Constants (val)
    -- upvalues: UserInputService (val), Popover (val), AnchorWrapper (val), withCommonProps (val), Radius (val)
    -- upvalues: View (val), Text (val)
    local v1
    local u4 = withDefaults(a1, u72)
    local v2, u9 = React.useState(false)
    local v3 = useTokens()
    local v4 = false

    if u4.text ~= nil then
        v4 = u4.text ~= ""
    end

    local v5 = useScaledValue(Constants.TOOLTIP_MAX_WIDTH)
    local v6 = if not v4 then
        {
            top = UDim.new(0, v3.Size.Size_100),
            bottom = UDim.new(0, v3.Size.Size_150),
            left = UDim.new(0, v3.Size.Size_150),
            right = UDim.new(0, v3.Size.Size_150),
        }
    else
        {
            top = UDim.new(0, v3.Size.Size_150),
            bottom = UDim.new(0, v3.Size.Size_200),
            left = UDim.new(0, v3.Size.Size_200),
            right = UDim.new(0, v3.Size.Size_200),
        }
    local useMemo = React.useMemo
    local v7 = {u4.shortcut}
    local v8 = useMemo(
        function() -- Line: 99; upvalues: u4 (val), UserInputService (upval)
            local StringForKeyCode

            if u4.shortcut == nil then
                return nil
            end

            local v1 = ""
            local v2 = nil
            local v3 = nil

            for i, j in u4.shortcut, v2, v3 do
                StringForKeyCode = UserInputService:GetStringForKeyCode(j)

                if StringForKeyCode == nil or StringForKeyCode == "" then
                    StringForKeyCode = j.Name
                end

                if i > 1 then
                    v1 = v1 .. " + "
                end

                v1 = v1 .. StringForKeyCode
            end

            return v1
        end,
        v7
    )
    local createElement = React.createElement
    local Root = Popover.Root
    local v9 = {isOpen = v2, testId = u4.testId}
    local v10 = {
        Anchor = React.createElement(
            AnchorWrapper,
            withCommonProps(
                u4,
                {onHover = u9}
            ),
            u4.children
        ),
    }
    local createElement_3 = React.createElement
    local Content = Popover.Content
    local v11 = {selectionGroup = false, hasArrow = u4.hasArrow, align = u4.align}
    v11.side = {position = u4.side, offset = v3.Size.Size_200}
    v11.radius = Radius.Small
    v11.backgroundStyle = v3.Inverse.Surface.Surface_0

    function v11.onPressedOutside() -- Line: 141; upvalues: u9 (val)
        u9(false)
    end

    local createElement_4 = React.createElement
    local v12 = {tag = {["col gap-xsmall auto-xy"] = true}, padding = v6}
    v12.sizeConstraint = {MaxSize = Vector2.new(v5, (1 / 0))}
    local v13 = {}

    if u4.title ~= "" then
        v1 = React.createElement(
            View,
            {LayoutOrder = 1, tag = "row flex-between gap-small size-full-0 auto-y"},
            {
                Title = if u4.title == "" then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            Text = u4.title,
                            tag = {
                                ["shrink auto-xy text-truncate-end content-inverse-emphasis"] = true,
                                ["text-caption-medium"] = v4,
                                ["text-body-small"] = not v4,
                            },
                            testId = ("%*--title"):format(u4.testId),
                        }
                    ),
                Shortcut = if not u4.shortcut then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "auto-xy text-body-small content-inverse-muted",
                            Text = v8,
                            testId = ("%*--shortcut"):format(u4.testId),
                        }
                    ),
            }
        )
    elseif not u4.shortcut then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {LayoutOrder = 1, tag = "row flex-between gap-small size-full-0 auto-y"},
            {
                Title = if u4.title == "" then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            Text = u4.title,
                            tag = {
                                ["shrink auto-xy text-truncate-end content-inverse-emphasis"] = true,
                                ["text-caption-medium"] = v4,
                                ["text-body-small"] = not v4,
                            },
                            testId = ("%*--title"):format(u4.testId),
                        }
                    ),
                Shortcut = if not u4.shortcut then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "auto-xy text-body-small content-inverse-muted",
                            Text = v8,
                            testId = ("%*--shortcut"):format(u4.testId),
                        }
                    ),
            }
        )
    end

    v13.Header = v1
    v13.Text = if not u4.text or u4.text == "" then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy text-body-small text-wrap text-align-x-left content-inverse-default",
                Text = u4.text,
                testId = ("%*--text"):format(u4.testId),
            }
        )
    v10.Content = createElement_3(Content, v11, createElement_4(View, v12, v13))

    return createElement(Root, v9, v10)
end)