-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ChatInputBar.Autocomplete.ChatAutocompleteDropdown
-- Decompile time: 10.29 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useMenuItemCursor = require(script.Parent.useMenuItemCursor)
local u22 = game:DefineFastInt("ChatAutocompleteMaxVisibleEntries", 3)

return (React.memo(function(a1)
    -- Line: 38
    -- upvalues: Foundation (val), useMenuItemCursor (val), React (val), u22 (val)
    -- types: a1: table
    local u4 = Foundation.Hooks.useTokens()
    local u6 = useMenuItemCursor()
    local u10 = React.useRef(nil)
    local v1, u15 = React.useState(0)
    local useEffect = React.useEffect
    local v2 = {a1.anchorRef}

    useEffect(
        function() -- Line: 45; upvalues: a1 (val), u15 (val)
            local current = a1.anchorRef.current

            if current and current:IsA("GuiObject") then
                u15(current.AbsoluteSize.X)

                local u18 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 51
                    -- upvalues: u15 (upval), current (val)
                    u15(current.AbsoluteSize.X)
                end)

                return function() -- Line: 54; upvalues: u18 (val)
                    u18:Disconnect()
                end
            end
        end,
        v2
    )

    local XXSmall = u4.Padding.XXSmall
    local useEffect_2 = React.useEffect
    local v3 = {a1.keyboardIndex, a1.isOpen, XXSmall}

    useEffect_2(
        function() -- Line: 65; upvalues: u10 (val), a1 (val), XXSmall (val)
            local current = u10.current

            if current and a1.isOpen and not (a1.keyboardIndex < 1) then
                local v1 = (a1.keyboardIndex - 1) * (40 + XXSmall)
                local v2 = v1 + 40
                local Y = current.AbsoluteWindowSize.Y
                local Y_2 = current.CanvasPosition.Y

                if Y_2 + Y < v2 then
                    current.CanvasPosition = Vector2.new(0, v2 - Y)
                    return
                end

                if v1 < Y_2 then
                    current.CanvasPosition = Vector2.new(0, v1)
                end
            end
        end,
        v3
    )

    local useMemo = React.useMemo
    v3 = {
        a1.isOpen,
        a1.results,
        a1.selectedIndex,
        a1.renderEntry,
        a1.onSelect,
        a1.onHover,
        u6,
        u4,
    }
    local v4 = useMemo(
        function() -- Line: 83; upvalues: a1 (val), React (upval), Foundation (upval), u4 (val), u6 (val)
            local v1 = {}

            if a1.isOpen and a1.renderEntry then
                local v2, v3
                local v4 = nil
                local v5 = nil

                for i, j in a1.results, v4, v5 do
                    v2 = i == a1.selectedIndex
                    v3 = "entry_" .. tostring(i)
                    v1[v3] = (React.createElement(
                        Foundation.View,
                        {
                            Size = UDim2.new(1, 0, 0, 40),
                            LayoutOrder = i,
                            cornerRadius = UDim.new(0, u4.Radius.Medium),
                            backgroundStyle = if not v2 then nil else u4.Color.ActionSoftEmphasis.Background,
                            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                            selection = {Selectable = true},
                            cursor = u6,
                            padding = {
                                left = UDim.new(0, 12),
                                right = UDim.new(0, 12),
                                top = UDim.new(0, 10),
                                bottom = UDim.new(0, 10),
                            },
                            onActivated = function() -- Line: 111; upvalues: a1 (upval), i (val)
                                a1.onSelect(i)
                            end,
                            onStateChanged = function(a1_2) -- Line: 114; upvalues: a1 (upval), i (val)
                                if a1_2 == "Hover" then
                                    a1.onHover(i)
                                end
                            end,
                        },
                        {content = a1.renderEntry(j, v2)}
                    ))
                end

                return v1
            end

            return v1
        end,
        v3
    )
    v3 = math.min(#a1.results, u22)
    local v5 = u22 < #a1.results
    local v6 = if not a1.isOpen then
        0
    else
        if not v5 then
            v3 * 40 + math.max(0, v3 - 1) * XXSmall
        else
            v3 * 40 + v3 * XXSmall + 20
    local createElement = React.createElement
    local Root = Foundation.Popover.Root
    local v7 = {isOpen = a1.isOpen}
    local v8 = {
        Anchor = React.createElement(
            Foundation.Popover.Anchor,
            {anchorRef = a1.anchorRef}
        ),
    }
    local createElement_3 = React.createElement
    local Content = Foundation.Popover.Content
    local v9 = {hasArrow = false}
    local v10 = {offset = 0}
    local side = a1.side or Foundation.Enums.PopoverSide.Top
    v10.position = side
    v9.side = v10
    v9.align = Foundation.Enums.PopoverAlign.Center
    v9.backgroundStyle = u4.Color.Surface.Surface_200
    v9.radius = Foundation.Enums.Radius.Medium
    v9.onPressedOutside = a1.onDismiss
    v8.Content = createElement_3(
        Content,
        v9,
        React.createElement(
            Foundation.View,
            {
                tag = "padding-small",
                Size = UDim2.fromOffset(if not (v1 > 0) then 280 else v1, v6 + 16),
            },
            {
                scrollView = React.createElement(
                    Foundation.ScrollView,
                    {
                        Size = UDim2.new(1, 0, 0, v6),
                        scrollingFrameRef = u10,
                        scroll = {
                            AutomaticCanvasSize = Enum.AutomaticSize.Y,
                            CanvasSize = UDim2.fromScale(0, 0),
                            scrollBarVisibility = Foundation.Enums.Visibility.Always,
                            VerticalScrollBarInset = Enum.ScrollBarInset.Always,
                        },
                    },
                    {
                        list = React.createElement(
                            Foundation.View,
                            {tag = "col gap-xxsmall auto-y", Size = UDim2.fromScale(1, 0)},
                            v4
                        ),
                    }
                ),
            }
        )
    )

    return createElement(Root, v7, v8)
end))