-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.Components.ClientNotificationWrapper
-- Decompile time: 12.75 ms

local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local RoactUtils = require(Parent_2.RoactUtils)
local ReactUtils = require(Parent_2.ReactUtils)
local Cryo = require(Parent_2.Cryo)
local Foundation = require(Parent_2.Foundation)
local Toast = Foundation.Toast
local KeyLabel = Foundation.KeyLabel
local View = Foundation.View
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local ControlState = Foundation.Enums.ControlState
local InputTypeConstants = require(Parent_2.InputType).InputTypeConstants
local useInputType = RoactUtils.Hooks.useInputType
local EventConnection = ReactUtils.EventConnection
local useFocusGuiObject = (require(Parent_2.ReactFocusNavigation)).useFocusGuiObject
local constants = require(Parent.constants)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 39
        -- upvalues: React (val), useInputType (val), useFocusGuiObject (val), ControlState (val), HttpService (val)
        -- upvalues: GuiService (val), View (val), StateLayerAffordance (val), Cryo (val), Toast (val)
        -- upvalues: InputTypeConstants (val), EventConnection (val), UserInputService (val), KeyLabel (val)
        -- upvalues: constants (val)
        -- types: a1: table
        local v1
        local u5 = React.useRef(nil)
        local v2, u10 = React.useBinding(false)
        local v3, u15 = React.useBinding(Enum.SelectionBehavior.Escape)
        local v4 = useInputType()
        local u19 = useFocusGuiObject()

        if not a1.onHover then
            v1 = nil
        else
            local useCallback = React.useCallback
            local v5 = {a1.onHover}
            v1 = useCallback(
                function(a1_2) -- Line: 48; upvalues: a1 (val), ControlState (upval)
                    local onHover = a1.onHover
                    local v1 = true

                    if a1_2 ~= ControlState.Hover then
                        v1 = true

                        if a1_2 ~= ControlState.Pressed then
                            v1 = a1_2 == ControlState.SelectedPressed
                        end
                    end

                    onHover(v1)
                end,
                v5
            )
        end

        local v6 = HttpService:JSONDecode(a1.notificationInfo)
        local u34 = {}

        if v6.Buttons then
            for i, v in ipairs(v6.Buttons) do
                table.insert(
                    u34,
                    {
                        text = v.Text,
                        variant = v.ButtonType,
                        onActivated = function() -- Line: 64; upvalues: GuiService (upval), a1 (val), i (val)
                            GuiService:OnNotificationInteraction(a1.notificationId, i - 1)
                        end,
                    }
                )
            end
        end

        local createElement = React.createElement
        local v7 = {
            tag = "auto-xy",
            GroupTransparency = if a1.transparency == nil then nil else a1.transparency,
            onStateChanged = v1,
        }
        v7.stateLayer = {affordance = StateLayerAffordance.None}
        v7.SelectionGroup = v2
        v7.SelectionBehaviorUp = v3
        v7.SelectionBehaviorDown = v3
        v7.SelectionBehaviorLeft = v3
        v7.SelectionBehaviorRight = v3
        v7.ref = u5
        local join = Cryo.Dictionary.join
        local children = a1.children or {}
        local v8 = {
            Toast = React.createElement(
                Toast,
                {
                    title = v6.Title,
                    text = v6.Text,
                    icon = v6.Icon,
                    actions = u34,
                    width = a1.width,
                }
            ),
        }
        v8.KeyLabelView = if v4 ~= InputTypeConstants.Gamepad or not (#u34 > 0) then
            nil
        else
            React.createElement(
                View,
                {tag = "size-1400-1400 padding-medium anchor-top-right position-top-right"},
                {
                    EventConnection = React.createElement(
                        EventConnection,
                        {
                            event = UserInputService.InputBegan,
                            callback = function(a1_2) -- Line: 101; upvalues: u19 (val), a1 (val); types: a1_2: userdata
                                if a1_2.KeyCode == Enum.KeyCode.ButtonB then
                                    u19(nil)
                                    a1.onPause(false)
                                end
                            end,
                        }
                    ),
                    KeyLabel = React.createElement(
                        KeyLabel,
                        {
                            Size = UDim2.fromScale(1, 1),
                            keyCode = Enum.KeyCode.ButtonStart,
                            holdBehavior = {
                                holdTime = constants.MenuButtonPressHoldTime,
                                resetTime = constants.MenuButtonPressResetTime,
                                onBeginHold = function() -- Line: 114; upvalues: a1 (val)
                                    a1.onPause(true)
                                end,
                                onEndHold = function(a1_2)
                                    -- Line: 117
                                    -- upvalues: u34 (val), a1 (val), u10 (val), u15 (val), u19 (val), u5 (val)
                                    -- types: a1_2: boolean
                                    if not a1_2 then
                                        a1.onPause(false)
                                        return
                                    end

                                    if #u34 == 1 then
                                        a1.onPause(false)
                                        u34[1].onActivated()

                                        return
                                    end

                                    u10(true)
                                    u15(Enum.SelectionBehavior.Stop)
                                    u19(u5.current)
                                end,
                            },
                        }
                    ),
                }
            )

        return createElement(View, v7, join(children, v8))
    end)
)