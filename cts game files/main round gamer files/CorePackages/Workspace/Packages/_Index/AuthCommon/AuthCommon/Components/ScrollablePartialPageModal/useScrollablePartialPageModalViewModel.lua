-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.ScrollablePartialPageModal.useScrollablePartialPageModalViewModel
-- Decompile time: 5.47 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UserInputService = game:GetService("UserInputService")

require(script.Parent.ScrollablePartialPageModalView)

local getMaxMiddleHeight = (require(script.Parent.getMaxMiddleHeight)).getMaxMiddleHeight

return function(a1)
    -- Line: 14
    -- upvalues: React (val), Foundation (val), getMaxMiddleHeight (val), UserInputService (val)
    local v1
    local u4, u5 = React.useState(nil)
    local v2 = React.useCallback(
        function(a1) -- Line: 16; upvalues: u5 (val); types: a1: userdata
            u5(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v3, u15 = React.useState(nil)
    local v4 = React.useCallback(
        function(a1) -- Line: 22; upvalues: u15 (val); types: a1: userdata
            u15(if not (0 < a1.AbsoluteSize.Y) then nil else a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v5 = Foundation.Hooks.useTokens()
    local u28 = React.useRef(nil)
    local u32 = React.useRef(nil)
    local v6 = {screenSize = a1.screenSize, buttonStackProps = a1.buttonStackProps}
    local u39 = getMaxMiddleHeight(v6, v3)
    local position = a1.position
    local u47 = false

    if position ~= nil then
        u47 = false

        if a1.anchorPoint ~= nil then
            u47 = a1.anchorPoint.Y == 1
        end
    end

    if not position or not u47 then
        v1 = v3
    else
        local Scale = position.Y.Scale
        v1 = Scale * (v3 or a1.screenSize.Y) + position.Y.Offset
    end

    local u82 = if u4 ~= nil then math.min(u4, (getMaxMiddleHeight(v6, v1))) else nil
    local u88 = false

    if u82 ~= nil then
        u88 = false

        if u4 ~= nil then
            u88 = u82 < u4
        end
    end

    local onMaxMiddleHeightChanged = a1.onMaxMiddleHeightChanged
    local v7 = {u39, onMaxMiddleHeightChanged}

    React.useEffect(
        function() -- Line: 44; upvalues: onMaxMiddleHeightChanged (val), u39 (val)
            if onMaxMiddleHeightChanged then
                onMaxMiddleHeightChanged(u39)
            end
        end,
        v7
    )

    v7 = {u47, u88, u82, u4}
    React.useEffect(
        function()
            -- Line: 51
            -- upvalues: u28 (val), u32 (val), UserInputService (upval), u47 (val), u88 (val), u82 (val), u4 (val)
            local current = u28.current
            local current_2 = u32.current
            local FocusedTextBox = UserInputService:GetFocusedTextBox()

            if u47 and u88 and u82 and u4 then
                if current and current_2 and FocusedTextBox and FocusedTextBox:IsDescendantOf(current_2) then
                    local Parent = FocusedTextBox

                    while Parent.Parent do
                        if Parent.Parent == current_2
                            or Parent.Parent.Parent == current_2
                            or not Parent.Parent:IsA("GuiObject") then
                            break
                        end

                        Parent = Parent.Parent
                    end

                    local v1 = FocusedTextBox.AbsolutePosition.Y
                        - current_2.AbsolutePosition.Y
                    local v2 = v1 + FocusedTextBox.AbsoluteSize.Y
                    local v3 = Parent.AbsolutePosition.Y - current_2.AbsolutePosition.Y
                    local v4 = v3 + Parent.AbsoluteSize.Y
                    local Y = current.CanvasPosition.Y

                    if Y + u82 < v4 then
                        Y = math.min(v4 - u82, v1)
                    elseif v3 < Y then
                        Y = math.max(v3, v2 - u82)
                    end

                    current.CanvasPosition = Vector2.new(0, (math.clamp(Y, 0, u4 - u82)))
                end
            end
        end,
        v7
    )

    local scrollResetKey = a1.scrollResetKey or a1.title
    local v8 = {scrollResetKey}

    React.useEffect(
        function() -- Line: 88; upvalues: u28 (val)
            local current = u28.current

            if current then
                current.CanvasPosition = Vector2.zero
            end
        end,
        v8
    )

    local v9 = table.clone(a1)
    v9.children = nil
    v9.onMaxMiddleHeightChanged = nil
    v9.scrollResetKey = nil

    return {
        modalProps = v9,
        children = a1.children,
        visibleHeight = u82,
        contentHeight = u4,
        isCapped = u88,
        scrollBarThickness = v5.Size.Size_150,
        scrollBarColor = v5.Color.Shift.Shift_400.Color3,
        scrollBarTransparency = v5.Color.Shift.Shift_400.Transparency,
        scrollingFrameRef = u28,
        contentRef = u32,
        onHostSizeChanged = v4,
        onContentSizeChanged = v2,
    }
end