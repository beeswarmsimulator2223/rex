-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.useFloating
-- Decompile time: 17.98 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Flags = require(Foundation.Utility.Flags)

require(Foundation.Enums.PopoverAlign)
require(Foundation.Enums.PopoverSide)

local React = require(Parent.React)
local getHardwareSafeAreaInsets = require(Foundation.Components.Sheet.getHardwareSafeAreaInsets)
local positioning = require(script.Parent.positioning)

require(Foundation.Components.Types)

local function useConnectSignals(a1, a2, a3) -- Line: 28; upvalues: React (val); types: a2: table
    local u6 = React.useRef({})
    local v1 = {a1, a3}

    React.useLayoutEffect(
        function() -- Line: 36; upvalues: a1 (val), a2 (val), u6 (val), a3 (val)
            if a1 ~= nil then
                local PropertyChangedSignal, current, v1
                local v2 = nil
                local v3 = nil

                for i, j in a2, v2, v3 do
                    PropertyChangedSignal = if typeof(a1) ~= "Instance" then
                        a1:GetPropertyChangedSignal(j)
                    else
                        a1:GetPropertyChangedSignal(j)
                    current = u6.current
                    v1 = if type(a3) ~= "table" then
                        a3
                    else
                        function() -- Line: 45; upvalues: a3 (upval)
                            a3.current()
                        end
                    current[j] = (PropertyChangedSignal:Connect(v1))
                end
            end

            return function() -- Line: 53; upvalues: u6 (upval)
                for i, j in u6.current do
                    j:Disconnect()
                end
            end
        end,
        v1
    )
end

local function getAnchorVisibilityBounds(a1, a2)
    -- Line: 66
    -- upvalues: getHardwareSafeAreaInsets (val)
    -- types: a1: userdata, a2: userdata
    local v1 = if not a1:IsA("ScreenGui") then a1:FindFirstAncestorWhichIsA("ScreenGui") else a1

    if v1 and v1.ScreenInsets == Enum.ScreenInsets.DeviceSafeInsets then
        local AbsolutePosition = v1.AbsolutePosition
        local v2 = AbsolutePosition + v1.AbsoluteSize

        local function getEdgeMargin(a1, a2, a3) -- Line: 78; types: a1: number, a2: number, a3: number
            if (math.abs(a1 - a2)) < 1 then
                return a3
            end

            return 0
        end

        local v3 = getHardwareSafeAreaInsets()

        return Rect.new(a2.Min - Vector2.new(if not ((math.abs(a2.Min.X - AbsolutePosition.X)) < 1) then 0 else v3.left, if not ((math.abs(a2.Min.Y - AbsolutePosition.Y)) < 1) then 0 else v3.top), a2.Max + Vector2.new(if not ((math.abs(a2.Max.X - v2.X)) < 1) then 0 else v3.right, if not ((math.abs(a2.Max.Y - v2.Y)) < 1) then 0 else v3.bottom))
    end

    return a2
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 96
    -- upvalues: React (val), Flags (val), positioning (val), getAnchorVisibilityBounds (val), useConnectSignals (val)
    -- types: a1: boolean, a3: userdata?, a4: userdata?, a7: number?
    local v1, u12 = React.useBinding(Vector2.new())
    local v2, u17 = React.useBinding(true)
    local v3, u23 = React.useBinding(UDim2.new())
    local v4, u29 = React.useBinding(Vector2.new())
    local v5, u35 = React.useBinding(Vector2.new())
    local v6, u43 = React.useBinding(Vector2.new(0, 0))
    local u47 = React.useRef(function() -- Line: 111
    end)
    local u51 = React.useRef({})
    local u55 = React.useRef(false)
    local v7 = {a1, a2, a3, a4, a5, a6, a7}
    local u67 = React.useCallback(
        function()
            -- Line: 115
            -- upvalues: a1 (val), a2 (val), a3 (val), a4 (val), u17 (val), Flags (upval), positioning (upval)
            -- upvalues: getAnchorVisibilityBounds (upval), u51 (val), a5 (val), a6 (val), a7 (val), u23 (val)
            -- upvalues: u29 (val), u35 (val), u12 (val), u43 (val)
            if a1 and a2 and a3 and a4 then
                local AbsolutePosition_3, offset, offset_2, position, position_2, v1, v2, v3, v4, v5, v6, v7
                local AbsolutePosition = a2.AbsolutePosition
                local AbsoluteSize = a2.AbsoluteSize
                local AbsoluteSize_2 = a3.AbsoluteSize
                local AbsoluteSize_3 = a4.AbsoluteSize
                local AbsolutePosition_2 = a4.AbsolutePosition
                local v8 = Rect.new(AbsolutePosition, AbsolutePosition + AbsoluteSize)
                local v9 = Rect.new(AbsolutePosition_2, AbsolutePosition_2 + AbsoluteSize_3)

                if Flags.FoundationPopoverClampOffscreenAnchor then
                    if not positioning.isOnScreen(v8, getAnchorVisibilityBounds(a4, v9)) then
                        u17(false)
                        return
                    end

                    v6 = nil

                    for k, n in u51.current do
                        v2 = Rect.new(n.AbsolutePosition, n.AbsolutePosition + n.AbsoluteSize)
                        v6 = if v6 ~= nil then
                            Rect.new(Vector2.new(math.max(v6.Min.X, v2.Min.X), (math.max(v6.Min.Y, v2.Min.Y))), Vector2.new(math.min(v6.Max.X, v2.Max.X), (math.min(v6.Max.Y, v2.Max.Y))))
                        else
                            v2
                    end

                    if v6 and not positioning.isOnScreen(v8, v6) then
                        u17(false)
                        return
                    end

                    if Flags.FoundationPopoverClampOffscreenAnchor
                        and not positioning.isOnScreen(v8, v9) then
                        v8 = positioning.clampRectToScreen(v8, v9)
                    end

                    position = if type(a5) ~= "table" then a5 else a5.position
                    offset = if type(a5) ~= "table" then 0 else a5.offset
                    position_2 = a6
                    offset_2 = 0

                    if type(a6) == "table" then
                        position_2 = a6.position
                        offset_2 = a6.offset
                    end

                    v1 = a7 or 0
                    v2 = positioning.calculatePopoverBounds(position, offset, offset_2, v1, AbsoluteSize_2)
                    v7 = positioning.calculateSide(position, v8, v9, v2)
                    v3, v4, v5 = positioning.calculatePositions(v7, offset, position_2, offset_2, v8, v9, v1, AbsoluteSize_2)

                    u23(UDim2.fromOffset(AbsoluteSize_2.X, AbsoluteSize_2.Y))
                    u29(AbsoluteSize_3)
                    u35(v4 + v3)
                    u12(v3)
                    u43(v5)
                    u17(true)

                    AbsolutePosition_3 = a3.AbsolutePosition

                    return
                end

                if not positioning.isOnScreen(v8, v9) then
                    u17(false)
                    return
                end

                v6 = nil

                for i, j in u51.current do
                    v2 = Rect.new(j.AbsolutePosition, j.AbsolutePosition + j.AbsoluteSize)
                    v6 = if v6 ~= nil then
                        Rect.new(Vector2.new(math.max(v6.Min.X, v2.Min.X), (math.max(v6.Min.Y, v2.Min.Y))), Vector2.new(math.min(v6.Max.X, v2.Max.X), (math.min(v6.Max.Y, v2.Max.Y))))
                    else
                        v2
                end

                if v6 and not positioning.isOnScreen(v8, v6) then
                    u17(false)
                    return
                end

                if Flags.FoundationPopoverClampOffscreenAnchor
                    and not positioning.isOnScreen(v8, v9) then
                    v8 = positioning.clampRectToScreen(v8, v9)
                end

                position = if type(a5) ~= "table" then a5 else a5.position
                offset = if type(a5) ~= "table" then 0 else a5.offset
                position_2 = a6
                offset_2 = 0

                if type(a6) == "table" then
                    position_2 = a6.position
                    offset_2 = a6.offset
                end

                v1 = a7 or 0
                v2 = positioning.calculatePopoverBounds(position, offset, offset_2, v1, AbsoluteSize_2)
                v7 = positioning.calculateSide(position, v8, v9, v2)
                v3, v4, v5 = positioning.calculatePositions(v7, offset, position_2, offset_2, v8, v9, v1, AbsoluteSize_2)

                u23(UDim2.fromOffset(AbsoluteSize_2.X, AbsoluteSize_2.Y))
                u29(AbsoluteSize_3)
                u35(v4 + v3)
                u12(v3)
                u43(v5)
                u17(true)

                AbsolutePosition_3 = a3.AbsolutePosition

                return
            end

            u17(false)
        end,
        v7
    )

    function u47.current() -- Line: 216; upvalues: u55 (val), u67 (val)
        if u55.current then
            return
        end

        u55.current = true
        task.defer(function() -- Line: 221; upvalues: u55 (upval), u67 (upval)
            u55.current = false
            u67()
        end)
    end

    useConnectSignals(
        a2,
        {"AbsolutePosition", "AbsoluteSize"},
        u47
    )

    useConnectSignals(
        a3,
        {"AbsoluteSize"},
        u47
    )

    useConnectSignals(
        a4,
        {"AbsoluteSize"},
        u47
    )

    local v8 = {a2, a1}
    React.useLayoutEffect(
        function() -- Line: 229; upvalues: a1 (val), a2 (val), u51 (val), u47 (val)
            if not a1 then
                return
            end

            if typeof(a2) == "Instance" and a2:IsA("GuiObject") then
                local u9 = a2
                local u10 = u51
                local u11 = {}

                local function rebuild() -- Line: 240; upvalues: u11 (val), u9 (val), u47 (upval), u10 (val)
                    for i, j in u11 do
                        j:Disconnect()
                    end

                    table.clear(u11)

                    local v1 = {}
                    local Parent = u9.Parent

                    while Parent do
                        if not Parent:IsA("GuiObject") then
                            break
                        end

                        if Parent.ClipsDescendants then
                            table.insert(v1, Parent)

                            table.insert(
                                u11,
                                ((Parent:GetPropertyChangedSignal("AbsolutePosition")):Connect(function()
                                    -- Line: 254
                                    -- upvalues: u47 (upval)
                                    u47.current()
                                end))
                            )

                            table.insert(
                                u11,
                                ((Parent:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                                    -- Line: 260
                                    -- upvalues: u47 (upval)
                                    u47.current()
                                end))
                            )
                        end

                        Parent = Parent.Parent
                    end

                    u10.current = v1

                    if #v1 > 0 then
                        u47.current()
                    end
                end

                rebuild()

                local u19 = u9.AncestryChanged:Connect(rebuild)

                return function() -- Line: 278; upvalues: u19 (val), u11 (val), u10 (val)
                    u19:Disconnect()

                    for i, j in u11 do
                        j:Disconnect()
                    end

                    u10.current = {}
                end
            end
        end,
        v8
    )

    v8 = {u67}
    React.useLayoutEffect(
        function() -- Line: 287; upvalues: u67 (val)
            u67()
        end,
        v8
    )

    return v1, v2, v3, v5, v4, v6
end