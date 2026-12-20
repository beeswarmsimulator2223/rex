-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Cells.BaseCell
-- Decompile time: 13.92 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local useCursor = Foundation.Hooks.useCursor
local React = require(Parent.React)
local useState = React.useState
local memo = React.memo
local useMemo = React.useMemo
local UIBlox = require(Parent.UIBlox)
local ControlState = UIBlox.Core.Control.Enum.ControlState
local u31 = memo(UIBlox.Core.Control.Interactable)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)

require(AppChat.types)

local u39 = {
    BackgroundTransparency = 0,
    onPressedBackgroundTransparency = 1,
    LayoutOrder = 0,
    isDisabled = false,
    showDivider = true,
    dividerTransparency = 0,
    avatarCircleCellWidth = 60,
}
u39.Size = UDim2.new(1, 0, 0, 48)
u39.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u39.onPressedBackgroundColor3 = Color3.fromRGB(242, 242, 242)

function u39.onActivated() -- Line: 51
    print("BaseCell onActivated")
end

u39.dividerColor3 = Color3.fromRGB(227, 227, 227)

return memo(function(a1)
    -- Line: 61
    -- upvalues: Cryo (val), u39 (val), useState (val), ControlState (val), React (val), useMemo (val), useCursor (val)
    -- upvalues: Foundation (val), u31 (val), FFlagDebugAppChatEnableDomLocators (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u39, a1)
    local u10, u11 = useState(ControlState.Initialize)
    local useCallback = React.useCallback
    local v1 = {u6.isDisabled}
    local v2 = useCallback(
        function(a1, a2) -- Line: 65; upvalues: u6 (val), u11 (val)
            if not u6.isDisabled then
                u11(a2)
            end
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v3 = {u6.isDisabled, u6.onActivated}
    local v4 = useCallback_2(
        function() -- Line: 71; upvalues: u6 (val)
            if not u6.isDisabled then
                u6.onActivated()
            end
        end,
        v3
    )
    local v5 = {u10, u6.onPressedBackground3, u6.onPressedBackgroundTransparency}
    local u31_2 = useMemo(
        function() -- Line: 77; upvalues: u10 (val), ControlState (upval), React (upval), u6 (val)
            if u10 == ControlState.Pressed then
                return (React.createElement(
                    "ImageLabel",
                    {
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 1, 0),
                        BackgroundTransparency = u6.onPressedBackgroundTransparency,
                        BackgroundColor3 = u6.onPressedBackground3,
                    }
                ))
            end

            return nil
        end,
        v5
    )
    local v6 = {
        u6.showDivider,
        u6.dividerTransparency,
        u6.dividerColor3,
        u6.avatarCircleCellWidth,
    }
    local u39_2 = useMemo(
        function() -- Line: 87; upvalues: u6 (val), React (upval)
            if u6.showDivider then
                return (React.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                    {
                        layout = React.createElement(
                            "UIListLayout",
                            {
                                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                            }
                        ),
                        divider = React.createElement(
                            "Frame",
                            {
                                BorderSizePixel = 0,
                                BackgroundTransparency = u6.dividerTransparency,
                                BackgroundColor3 = u6.dividerColor3,
                                Size = UDim2.new(1, -u6.avatarCircleCellWidth, 0, 1),
                            }
                        ),
                    }
                ))
            end

            return nil
        end,
        v6
    )
    local v7 = {u6.children, u31_2, u39_2}
    v5 = useMemo(
        function() -- Line: 113; upvalues: Cryo (upval), u6 (val), u31_2 (val), u39_2 (val)
            return Cryo.Dictionary.join(
                u6.children or {},
                {overlay = u31_2, divider = u39_2}
            )
        end,
        v7
    )
    v6 = useCursor(Foundation.Enums.CursorType.RoundedSlot)
    local createElement = React.createElement
    local v8 = {onStateChanged = v2, [React.Event.Activated] = v4}
    local Tag = React.Tag
    v8[Tag] = if not FFlagDebugAppChatEnableDomLocators or u6.testId == nil then
        nil
    else
        ("data-testid=%*"):format(u6.testId)
    v8.AutoButtonColor = false
    v8.Selectable = u6.Selectable
    v8.SelectionImageObject = v6
    v8.Size = u6.Size
    v8.AutomaticSize = u6.AutomaticSize
    v8.BackgroundColor3 = u6.BackgroundColor3
    v8.BackgroundTransparency = u6.BackgroundTransparency
    v8.LayoutOrder = u6.LayoutOrder
    v8.BorderSizePixel = 0

    return createElement(u31, v8, v5)
end)