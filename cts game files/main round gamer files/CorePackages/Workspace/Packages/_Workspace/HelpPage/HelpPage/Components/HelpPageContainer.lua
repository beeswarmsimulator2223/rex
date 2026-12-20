-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.HelpPageContainer
-- Decompile time: 4.96 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local InputTypesEnum = require(Parent_2.Enums.InputTypesEnum)
local Responsive = require(Parent.Responsive)
local KeyboardHelpPage = require(Parent_2.Components.Keyboard.KeyboardHelpPage)
local GamepadHelpPage = require(Parent_2.Components.Gamepad.GamepadHelpPage)
local TouchHelpPage = require(Parent_2.Components.Touch.TouchHelpPage)
local CCLTouchHelpPageContainer = require(Parent_2.Components.Touch.CCLTouchHelpPage.CCLTouchHelpPageContainer)
local HelpPageInteractionLogger = require(Parent_2.Components.HelpPageInteractionLogger)
local FFlagHelpPageCCL = require(Parent_2.Flags.FFlagHelpPageCCL)
local HelpPageTelemetry = require(Parent_2.Telemetry.HelpPageTelemetry)
local RobloxAppHooks = require(Parent.RobloxAppHooks)

require(Parent.RobloxAppEnums)

local View = Foundation.View
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation

local function v1(a1, a2, a3)
    -- Line: 25
    -- upvalues: InputTypesEnum (val), Responsive (val)
    -- types: a1: string?, a2: boolean, a3: string
    if a2 then
        return InputTypesEnum.InputType.SPATIAL_GAMEPAD
    end

    if a1 == nil then
        a1 = a3
    end

    if a1 == Responsive.Input.Pointer then
        return InputTypesEnum.InputType.KEYBOARD
    end

    if a1 == Responsive.Input.Directional then
        return InputTypesEnum.InputType.GAMEPAD
    end

    if a1 == Responsive.Input.Touch then
        return InputTypesEnum.InputType.TOUCH
    end

    return InputTypesEnum.InputType.KEYBOARD
end

return React.memo(function()
    -- Line: 46
    -- upvalues: Responsive (val), InputTypesEnum (val), FFlagHelpPageCCL (val), useDeviceOrientation (val), React (val)
    -- upvalues: HelpPageTelemetry (val), KeyboardHelpPage (val), GamepadHelpPage (val), CCLTouchHelpPageContainer (val)
    -- upvalues: TouchHelpPage (val), View (val), HelpPageInteractionLogger (val)
    local SPATIAL_GAMEPAD
    local v1 = Responsive.useLastInput()
    local v2 = Responsive.useIsSpatial()
    local v3 = Responsive.usePreferredInput()
    local v4 = v1

    if not v2 then
        if v4 == nil then
            v4 = v3
        end

        SPATIAL_GAMEPAD = if v4 ~= Responsive.Input.Pointer then
            if v4 ~= Responsive.Input.Directional then
                if v4 ~= Responsive.Input.Touch then
                    InputTypesEnum.InputType.KEYBOARD
                else
                    InputTypesEnum.InputType.TOUCH
            else
                InputTypesEnum.InputType.GAMEPAD
        else
            InputTypesEnum.InputType.KEYBOARD
    else
        SPATIAL_GAMEPAD = InputTypesEnum.InputType.SPATIAL_GAMEPAD
    end

    if not FFlagHelpPageCCL then
        local u38 = useDeviceOrientation()
        local v5 = {u38, SPATIAL_GAMEPAD}

        React.useEffect(
            function() -- Line: 55; upvalues: HelpPageTelemetry (upval), u38 (val), SPATIAL_GAMEPAD (val)
                HelpPageTelemetry.default:logHelpPageInteraction(
                    "Help_Interaction",
                    {orientation = u38, last_input_type = SPATIAL_GAMEPAD}
                )
            end,
            v5
        )
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            Telemetry = if not FFlagHelpPageCCL then
                nil
            else
                React.createElement(
                    HelpPageInteractionLogger,
                    {lastInputType = SPATIAL_GAMEPAD}
                ),
            Page = if SPATIAL_GAMEPAD == InputTypesEnum.InputType.KEYBOARD then
                React.createElement(KeyboardHelpPage)
            else
                if SPATIAL_GAMEPAD == InputTypesEnum.InputType.GAMEPAD then
                    React.createElement(
                        GamepadHelpPage,
                        {
                            isSpatial = SPATIAL_GAMEPAD == InputTypesEnum.InputType.SPATIAL_GAMEPAD,
                        }
                    )
                else
                    if SPATIAL_GAMEPAD ~= InputTypesEnum.InputType.SPATIAL_GAMEPAD then
                        if SPATIAL_GAMEPAD ~= InputTypesEnum.InputType.TOUCH then
                            React.createElement(View)
                        else
                            if not FFlagHelpPageCCL then
                                React.createElement(TouchHelpPage)
                            else
                                React.createElement(CCLTouchHelpPageContainer)
                    else
                        React.createElement(
                            GamepadHelpPage,
                            {
                                isSpatial = SPATIAL_GAMEPAD == InputTypesEnum.InputType.SPATIAL_GAMEPAD,
                            }
                        ),
        }
    )
end)