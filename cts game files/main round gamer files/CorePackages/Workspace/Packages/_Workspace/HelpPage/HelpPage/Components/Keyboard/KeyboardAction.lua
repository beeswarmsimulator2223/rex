-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Keyboard.KeyboardAction
-- Decompile time: 17.31 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Foundation = require(Parent_2.Foundation)

require(Parent.Configs.ConfigTypes)

local ExtraKeysEnum = require(Parent.Enums.ExtraKeysEnum)
local Localization = require(Parent_2.Localization)
local Constants = require(Parent.Constants)
local FFlagHelpPageCCL = require(Parent.Flags.FFlagHelpPageCCL)
local useLocalizedLabels = require(Parent.Hooks.useLocalizedLabels)
local View = Foundation.View
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local useLocalization = Localization.Hooks.useLocalization
local KEYCODE_ORDER = Constants.HELP_PAGE.KEYCODE_ORDER

local function getKeyCodeName(a1) -- Line: 50; upvalues: Constants (val), UserInputService (val)
    if Constants.HELP_PAGE.KEYCODES_LOCALIZED[a1] then
        return {
            needsLocalization = true,
            keyCodeName = Constants.HELP_PAGE.KEYCODES_LOCALIZED[a1],
        }
    end

    if Constants.HELP_PAGE.KEYCODES_UNLOCALIZED[a1] then
        return {
            needsLocalization = false,
            keyCodeName = Constants.HELP_PAGE.KEYCODES_UNLOCALIZED[a1],
        }
    end

    return {needsLocalization = false, keyCodeName = UserInputService:GetStringForKeyCode(a1)}
end

local function getKeycodeLayoutOrder(a1) -- Line: 70; upvalues: KEYCODE_ORDER (val), ExtraKeysEnum (val)
    if KEYCODE_ORDER[a1] then
        return KEYCODE_ORDER[a1]
    end

    if a1 ~= ExtraKeysEnum.DPad and a1 ~= ExtraKeysEnum.TouchPad then
        return a1.Value
    end

    return (1 / 0)
end

local function getDisplayableKeyCodes(a1) -- Line: 80; upvalues: getKeyCodeName (val)
    local v1
    local v2 = {}
    local v3 = #a1

    for i = 1, v3 do
        v1 = a1[i]

        if v1 ~= Enum.KeyCode.None and getKeyCodeName(v1).keyCodeName ~= "" then
            table.insert(v2, v1)
        end
    end

    return v2
end

local function KeyCodeComponent(a1)
    -- Line: 93
    -- upvalues: useTokens (val), getKeyCodeName (val), useLocalization (val), Constants (val), React (val), Text (val)
    -- upvalues: FFlagHelpPageCCL (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = getKeyCodeName(a1.keyCode)
    local v3 = {}

    if v2.needsLocalization then
        v3[v2.keyCodeName] = v2.keyCodeName
    end

    local v4 = useLocalization(v3)
    local keyCodeName = v2.needsLocalization and v4[v2.keyCodeName] or v2.keyCodeName

    if a1.addSeparator then
        keyCodeName = Constants.HELP_PAGE.SEPARATORS.COMBO .. keyCodeName
    end

    local createElement = React.createElement
    local v5 = {tag = "auto-xy text-body-small text-wrap text-align-x-left"}
    local White_50 = if not FFlagHelpPageCCL then
        v1.Color.Extended.White.White_100
    else
        if not a1.disabled then
            v1.Color.Extended.White.White_100
        else
            v1.Color.Extended.White.White_50
    v5.textStyle = White_50
    v5.Text = keyCodeName

    return createElement(Text, v5)
end

local function KeyCodeComboComponent(a1)
    -- Line: 117
    -- upvalues: useTokens (val), getDisplayableKeyCodes (val), React (val), View (val), Text (val)
    -- upvalues: FFlagHelpPageCCL (val), Constants (val), KeyCodeComponent (val)
    -- types: a1: table
    local u2 = useTokens()
    local u5 = getDisplayableKeyCodes(a1.combo)

    return React.createElement(
        View,
        {tag = "row wrap auto-xy"},
        (React.useMemo(
            function()
                -- Line: 121
                -- upvalues: a1 (val), React (upval), View (upval), Text (upval), FFlagHelpPageCCL (upval), u2 (val)
                -- upvalues: Constants (upval), u5 (val), KeyCodeComponent (upval)
                local createElement_3, v1, v2, v3
                local v4 = {}

                if a1.addSeparator then
                    local createElement = React.createElement
                    v3 = {}
                    local createElement_2 = React.createElement
                    local v5 = {tag = "auto-xy text-body-small text-align-x-left text-truncate-end"}
                    local White_50 = if not FFlagHelpPageCCL then
                        u2.Color.Extended.White.White_100
                    else
                        if not a1.disabled then
                            u2.Color.Extended.White.White_100
                        else
                            u2.Color.Extended.White.White_50
                    v5.textStyle = White_50
                    v5.Text = Constants.HELP_PAGE.SEPARATORS.ALTERNATIVE
                    v3.Separator = createElement_2(Text, v5)

                    table.insert(
                        v4,
                        (createElement(
                            View,
                            {tag = "auto-xy", LayoutOrder = (-1 / 0), key = "separator"},
                            v3
                        ))
                    )
                end

                for i, v in ipairs(u5) do
                    v3 = i ~= 1
                    createElement_3 = React.createElement
                    v1 = View
                    v2 = {
                        KeyCodeComponent = React.createElement(
                            KeyCodeComponent,
                            {keyCode = v, addSeparator = v3, disabled = a1.disabled}
                        ),
                    }

                    table.insert(
                        v4,
                        (createElement_3(
                            v1,
                            {tag = "auto-xy", LayoutOrder = i, key = i},
                            v2
                        ))
                    )
                end

                return v4
            end,
            {
                u5,
                a1.addSeparator,
                a1.disabled,
                u2.Color.Extended.White.White_50,
                u2.Color.Extended.White.White_100,
            }
        ))
    )
end

local function InputComponent(a1)
    -- Line: 175
    -- upvalues: React (val), KEYCODE_ORDER (val), ExtraKeysEnum (val), getDisplayableKeyCodes (val), View (val)
    -- upvalues: KeyCodeComboComponent (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "row wrap auto-xy"},
        (React.useMemo(
            function()
                -- Line: 176
                -- upvalues: a1 (val), KEYCODE_ORDER (upval), ExtraKeysEnum (upval), getDisplayableKeyCodes (upval)
                -- upvalues: React (upval), View (upval), KeyCodeComboComponent (upval)
                local createElement, v1, v2, v3

                for i, v in ipairs(a1.input) do
                    table.sort(
                        v,
                        function(a1, a2) -- Line: 181; upvalues: KEYCODE_ORDER (upval), ExtraKeysEnum (upval)
                            return (if not KEYCODE_ORDER[a1] then
                                if a1 == ExtraKeysEnum.DPad then
                                    (1 / 0)
                                else
                                    if a1 == ExtraKeysEnum.TouchPad then (1 / 0) else a1.Value
                            else
                                KEYCODE_ORDER[a1])
                                < (if not KEYCODE_ORDER[a2] then
                                    if a2 == ExtraKeysEnum.DPad then
                                        (1 / 0)
                                    else
                                        if a2 == ExtraKeysEnum.TouchPad then (1 / 0) else a2.Value
                                else
                                    KEYCODE_ORDER[a2])
                        end
                    )
                end

                table.sort(
                    a1.input,
                    function(a1, a2) -- Line: 186; upvalues: KEYCODE_ORDER (upval), ExtraKeysEnum (upval)
                        local Value, v1, v2

                        if #a1 ~= #a2 then
                            return #a1 < #a2
                        end

                        for i = 1, #a1 do
                            if a1[i] ~= a2[i] then
                                v1 = a1[i]
                                Value = if not KEYCODE_ORDER[v1] then
                                    if v1 == ExtraKeysEnum.DPad then
                                        (1 / 0)
                                    else
                                        if v1 == ExtraKeysEnum.TouchPad then (1 / 0) else v1.Value
                                else
                                    KEYCODE_ORDER[v1]
                                v2 = a2[i]

                                return Value
                                    < (if not KEYCODE_ORDER[v2] then
                                        if v2 == ExtraKeysEnum.DPad then
                                            (1 / 0)
                                        else
                                            if v2 == ExtraKeysEnum.TouchPad then (1 / 0) else v2.Value
                                    else
                                        KEYCODE_ORDER[v2])
                            end
                        end

                        return false
                    end
                )

                local v4 = {}

                for i2, i3 in ipairs(a1.input) do
                    if #getDisplayableKeyCodes(i3) ~= 0 then
                        v3 = #v4 ~= 0
                        createElement = React.createElement
                        v1 = View
                        v2 = {
                            KeyCodeComboComponent = React.createElement(
                                KeyCodeComboComponent,
                                {
                                    combo = i3,
                                    addSeparator = v3,
                                    layoutOrder = i2,
                                    disabled = a1.disabled,
                                }
                            ),
                        }

                        table.insert(
                            v4,
                            (createElement(
                                v1,
                                {tag = "auto-xy", LayoutOrder = i2, key = i2},
                                v2
                            ))
                        )
                    end
                end

                return v4
            end,
            {a1.input, a1.disabled}
        ))
    )
end

return React.memo(function(a1)
    -- Line: 232
    -- upvalues: useTokens (val), useLocalizedLabels (val), React (val), UserInputService (val), FFlagHelpPageCCL (val)
    -- upvalues: View (val), Text (val), InputComponent (val)
    -- types: a1: table
    local v1 = useTokens()
    local control = a1.control
    local v2 = useLocalizedLabels({actionText = control.label})
    local keyboardInput = control.keyboardInput
    local v3 = {keyboardInput}
    local v4 = React.useMemo(
        function() -- Line: 243; upvalues: keyboardInput (val), UserInputService (upval)
            if keyboardInput == nil then
                return nil
            end

            local input = keyboardInput.input

            if input == nil then
                if (UserInputService:GetPlatform()) == Enum.Platform.OSX then
                    return keyboardInput.macInput
                end

                input = keyboardInput.winInput
            end

            return input
        end,
        v3
    )

    if keyboardInput ~= nil and v4 ~= nil then
        local disabled = control.disabled
        return React.createElement(
            View,
            {
                tag = {
                    ["row wrap flex-x-fill align-x-left align-y-center gap-small size-full-0 auto-y padding-small radius-xsmall clip"] = FFlagHelpPageCCL,
                    ["row wrap flex-fill align-x-left align-y-center gap-small size-full-1100 padding-x-small radius-xsmall clip"] = not FFlagHelpPageCCL,
                },
                backgroundStyle = if not FFlagHelpPageCCL then
                    v1.Color.Extended.Gray.Gray_800
                else
                    if not disabled then
                        v1.Color.Extended.Gray.Gray_800
                    else
                        v1.Color.Extended.Gray.Gray_1000,
                LayoutOrder = keyboardInput.layoutOrder,
            },
            {
                ActionLabelContainer = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = {
                            ["col align-x-left align-y-center auto-y"] = FFlagHelpPageCCL,
                            ["col align-x-left align-y-center"] = not FFlagHelpPageCCL,
                        },
                    },
                    {
                        ActionLabel = React.createElement(
                            Text,
                            {
                                tag = "auto-xy text-title-small text-wrap text-align-x-left",
                                textStyle = if not FFlagHelpPageCCL then
                                    v1.Color.Extended.White.White_100
                                else
                                    if not disabled then
                                        v1.Color.Extended.White.White_100
                                    else
                                        v1.Color.Extended.White.White_50,
                                Text = v2.actionText,
                            }
                        ),
                    }
                ),
                InputLabelContainer = React.createElement(
                    View,
                    {
                        LayoutOrder = 2,
                        testId = "input-label-container",
                        tag = {
                            ["col align-x-left align-y-center auto-y"] = FFlagHelpPageCCL,
                            ["col align-x-left align-y-center"] = not FFlagHelpPageCCL,
                        },
                    },
                    {
                        InputLabel = React.createElement(
                            InputComponent,
                            {input = v4, disabled = disabled}
                        ),
                    }
                ),
            }
        )
    end

    return nil
end)