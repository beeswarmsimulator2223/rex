-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.Slot.SlotTray
-- Decompile time: 11.13 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Core = Parent_2.Core
local React = require(Parent_3.React)
local t = require(Parent_3.t)
local Otter = require(Parent_3.Otter)
local Cryo = require(Parent_3.Cryo)
local RoactGamepad = require(Parent_3.RoactGamepad)
local Focusable = RoactGamepad.Focusable
local TileSlot = require(script.Parent.TileSlot)
local useStyle = require(Core.Style.useStyle)
local CursorKind = require(Parent.SelectionImage.CursorKind)
local useSelectionCursor = require(Parent.SelectionImage.useSelectionCursor)
local u40 = {dampingRatio = 1, frequency = 10}
local u101 = t.strictInterface({
    slots = t.array(
        (t.strictInterface({
            displayText = t.optional(t.string),
            thumbnail = t.optional(t.string),
            isDisabled = t.optional(t.boolean),
            isLoading = t.optional(t.boolean),
        }))
    ),
    defaultSelectedSlotIndex = t.optional(t.integer),
    onChange = t.callback,
    width = t.optional(t.integer),
    darken = t.optional(t.boolean),
    onInputBegan = t.optional(t.callback),
    onInputEnded = t.optional(t.callback),
    scrollingFrameRef = t.optional(t.table),
    onFocusChanged = t.optional(t.callback),
    inputBindings = t.optional(t.table),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    isRoactGamepadEnabled = t.optional(t.boolean),
})

local function useScrollingFrameMotor(a1, a2) -- Line: 117; upvalues: React (val), Otter (val); types: a2: number?
    local v1 = React.useRef(nil)

    if v1.current == nil then
        v1.current = Otter.createSingleMotor(a2 or 0)
    end

    local current = v1.current
    React.useEffect(
        function() -- Line: 123; upvalues: current (val), a1 (val)
            current:onStep(function(a1_2) -- Line: 124; upvalues: a1 (upval)
                if a1.current ~= nil then
                    a1.current.CanvasPosition = Vector2.new(a1_2, 0)
                end
            end)
            return function() -- Line: 130; upvalues: current (upval)
                current:destroy()
            end
        end,
        {}
    )

    return current
end

return function(a1)
    -- Line: 138
    -- upvalues: React (val), RoactGamepad (val), useScrollingFrameMotor (val), Otter (val), u40 (val), useStyle (val)
    -- upvalues: useSelectionCursor (val), CursorKind (val), u101 (val), Cryo (val), Focusable (val), TileSlot (val)
    -- types: a1: table
    local isRoactGamepadEnabled = if a1.isRoactGamepadEnabled == nil then
        true
    else
        a1.isRoactGamepadEnabled
    local v1 = React.useRef({})
    local current = if not isRoactGamepadEnabled then v1.current else RoactGamepad.useRefCache()
    local scrollingFrameRef = React.useRef(nil)

    if a1.scrollingFrameRef then
        scrollingFrameRef = a1.scrollingFrameRef
    end

    local u23 = a1.width or 360
    local u28 = useScrollingFrameMotor(scrollingFrameRef, 0)
    local u33, u34 = React.useState(a1.defaultSelectedSlotIndex or 1)
    local v2 = {u33, u23, current, scrollingFrameRef, u28}

    React.useEffect(
        function()
            -- Line: 155
            -- upvalues: scrollingFrameRef (ref), u33 (val), current (val), u23 (val), u28 (val), Otter (upval)
            -- upvalues: u40 (upval)
            local current_2 = scrollingFrameRef.current

            if u33 ~= 0 and current_2 then
                local v1
                local current_3 = current[u33] and current[u33].current

                if not current_3 then
                    return
                end

                local X = current_2.CanvasPosition.X
                local X_2 = current_2.AbsolutePosition.X
                local v2 = X_2 + u23
                local X_3 = current_3.AbsolutePosition.X
                local v3 = X_3 + 48 + 24 - v2
                local v4 = X_3 - 24 - X_2
                local v5 = X + v3
                local v6 = X + v4

                if X < v5 then
                    v1 = u40
                    u28:setGoal((Otter.spring(v5, v1)))

                    return
                end

                if v6 < X then
                    v1 = u40
                    u28:setGoal((Otter.spring(v6, v1)))
                end
            end
        end,
        v2
    )

    local useCallback = React.useCallback
    v2 = {a1.onChange}
    local u52 = useCallback(
        function(a1_2) -- Line: 187; upvalues: u34 (val), a1 (val)
            u34(a1_2)
            a1.onChange(a1_2)
        end,
        v2
    )
    local v3 = #a1.slots * 48 + (#a1.slots - 1) * 12 + 48
    v2 = useStyle()
    local u67 = useSelectionCursor(CursorKind.RoundedSlot)

    assert((u101(a1)))

    local Theme = v2.Theme
    local v4 = Cryo.List.map(
        a1.slots,
        function(a1_2, a2)
            -- Line: 200
            -- upvalues: isRoactGamepadEnabled (val), current (val), React (upval), Focusable (upval), a1 (val)
            -- upvalues: u52 (val), u67 (val), TileSlot (upval), u33 (val)
            if not isRoactGamepadEnabled then
                local v1 = current[a2] or React.createRef()
                current[a2] = v1
            end

            local createElement = React.createElement
            local Frame = if not isRoactGamepadEnabled then "Frame" else Focusable.Frame
            local v2 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 2,
                key = "Slot" .. tostring(a2),
                LayoutOrder = a2,
                Size = UDim2.fromOffset(48, 48),
                ref = current[a2],
            }
            v2.NextSelectionRight = a2 < #a1.slots and current[a2 + 1] or nil
            v2.NextSelectionLeft = a2 > 1 and current[a2 - 1] or nil
            v2.onFocusGained = if not isRoactGamepadEnabled then
                nil
            else
                function() -- Line: 215; upvalues: u52 (upval), a2 (val)
                    u52(a2)
                end
            v2.SelectionImageObject = u67
            local v3 = {}
            local createElement_2 = React.createElement
            local v4 = {
                isSelected = u33 == a2,
                displayText = a1_2.displayText,
                thumbnail = a1_2.thumbnail,
                isLoading = a1_2.isLoading,
                isDisabled = a1_2.isDisabled,
                index = a2,
                onActivated = u52,
            }
            v3.Slot = createElement_2(TileSlot, v4)

            return createElement(Frame, v2, v3)
        end
    )

    table.insert(
        v4,
        (React.createElement(
            "UIListLayout",
            {
                key = "Layout",
                VerticalAlignment = Enum.VerticalAlignment.Center,
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 12),
            }
        ))
    )

    local createElement_2 = React.createElement
    local ScrollingFrame = if not isRoactGamepadEnabled then "ScrollingFrame" else Focusable.ScrollingFrame
    local v5 = {
        Size = UDim2.fromOffset(u23, 72),
        CanvasSize = UDim2.new(0, v3, 0, 72),
        BackgroundTransparency = 1,
        ScrollBarImageColor3 = Theme.PlaceHolder.Color,
        ScrollBarImageTransparency = Theme.PlaceHolder.Transparency,
        ScrollBarThickness = 0,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ElasticBehavior = Enum.ElasticBehavior.Always,
        ScrollingDirection = Enum.ScrollingDirection.X,
        ref = scrollingFrameRef,
    }
    v5[React.Event.InputBegan] = a1.onInputBegan
    v5[React.Event.InputEnded] = a1.onInputEnded
    v5.onFocusChanged = if not isRoactGamepadEnabled then nil else a1.onFocusChanged
    v5.inputBindings = if not isRoactGamepadEnabled then nil else a1.inputBindings
    v5.NextSelectionDown = a1.NextSelectionDown
    v5.NextSelectionUp = a1.NextSelectionUp
    v5.NextSelectionLeft = a1.NextSelectionLeft
    v5.NextSelectionRight = a1.NextSelectionRight
    v5.defaultChild = if not isRoactGamepadEnabled then nil else current[1]
    v5.restorePreviousChildFocus = if not isRoactGamepadEnabled then nil else true
    local v6 = {}
    local createElement_3 = React.createElement
    local v7 = {Size = UDim2.fromScale(1, 1)}
    local Color = if not a1.darken then
        Theme.PlaceHolder.Color
    else
        Theme.Overlay.Color
    v7.BackgroundColor3 = Color
    local Transparency = if not a1.darken then
        Theme.PlaceHolder.Transparency
    else
        Theme.Overlay.Transparency
    v7.BackgroundTransparency = Transparency
    v6.SlotContainer = createElement_3("Frame", v7, v4)

    return (createElement_2(ScrollingFrame, v5, v6))
end