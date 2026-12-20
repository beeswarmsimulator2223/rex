-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Gamepad.GamepadList
-- Decompile time: 16.58 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent_2.Configs.ConfigTypes)

local Constants = require(Parent_2.Constants)
require(Parent_2.Components.Common.ActionText)

local ControlActionRow = require(Parent_2.Components.Common.ControlActionRow)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local Enums = Foundation.Enums
local useTokens = Foundation.Hooks.useTokens
local ExtraKeysEnum = require(Parent_2.Enums.ExtraKeysEnum)
local FFlagHelpPageCCL = require(Parent_2.Flags.FFlagHelpPageCCL)
local useLocalizedLabels = require(Parent_2.Hooks.useLocalizedLabels)
local u48 = React.memo(function(a1)
    -- Line: 68
    -- upvalues: useLocalizedLabels (val), React (val), Text (val)
    -- types: a1: table
    return React.createElement(
        Text,
        {
            tag = "auto-xy text-title-large text-align-x-center text-align-y-center",
            Text = (useLocalizedLabels({action = a1.action})).action,
        }
    )
end)
local u51 = React.memo(function(a1)
    -- Line: 79
    -- upvalues: useTokens (val), React (val), ExtraKeysEnum (val), Constants (val), View (val), Icon (val), Enums (val)
    -- upvalues: FFlagHelpPageCCL (val)
    -- types: a1: table
    local u2 = useTokens()
    local u9 = if not a1.isDisabled then
        nil
    else
        {Transparency = 0.5, Color3 = u2.Color.Content.Default.Color3}
    local useMemo = React.useMemo
    local v1 = {a1.buttons, a1.isSpatial, a1.platform}
    local u18 = useMemo(
        function() -- Line: 89; upvalues: a1 (val), ExtraKeysEnum (upval), Constants (upval)
            local v1
            local v2 = {}

            for i, v in ipairs(a1.buttons) do
                if v ~= ExtraKeysEnum.TouchPad then
                    v1 = if not a1.isSpatial then
                        if not Constants.HELP_PAGE.GAMEPAD_PLAYSTATION_PLATFORMS[a1.platform] then
                            Constants.HELP_PAGE.GAMEPAD_ICON_MAP_XBOX[v]
                        else
                            if a1.platform ~= Enum.Platform.PS5 then
                                Constants.HELP_PAGE.GAMEPAD_ICON_MAP_PLAYSTATION[v]
                            else
                                if Constants.HELP_PAGE.GAMEPAD_ICON_MAP_PLAYSTATION_5[v] == nil then
                                    Constants.HELP_PAGE.GAMEPAD_ICON_MAP_PLAYSTATION[v]
                                else
                                    Constants.HELP_PAGE.GAMEPAD_ICON_MAP_PLAYSTATION_5[v]
                    else
                        Constants.HELP_PAGE.GAMEPAD_ICON_MAP_SPATIAL[v]
                    v2[v] = v1
                elseif Constants.HELP_PAGE.GAMEPAD_PLAYSTATION_PLATFORMS[a1.platform] then
                    if a1.platform ~= Enum.Platform.PS5
                        or Constants.HELP_PAGE.GAMEPAD_ICON_MAP_PLAYSTATION_5[v] == nil then
                        v2[v] = Constants.HELP_PAGE.GAMEPAD_ICON_MAP_PLAYSTATION[v]
                    else
                        v2[v] = Constants.HELP_PAGE.GAMEPAD_ICON_MAP_PLAYSTATION_5[v]
                    end
                end
            end

            return v2
        end,
        v1
    )
    local useMemo_2 = React.useMemo
    local v2 = {
        u18,
        a1.addBlankIcon,
        a1.layoutOrderReversed,
        u9,
        a1.testId,
        u2.Size.Size_600,
    }
    local v3 = useMemo_2(
        function()
            -- Line: 131
            -- upvalues: a1 (val), React (upval), View (upval), u2 (val), u18 (val), Constants (upval), Icon (upval)
            -- upvalues: Enums (upval), u9 (val)
            local v1 = {}

            if a1.addBlankIcon and a1.layoutOrderReversed then
                table.insert(
                    v1,
                    (React.createElement(
                        View,
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = -1,
                            key = "BlankIconBefore",
                            Size = UDim2.fromOffset(u2.Size.Size_600, u2.Size.Size_600),
                        }
                    ))
                )
            end

            for i, j in u18 do
                table.insert(
                    v1,
                    (React.createElement(
                        View,
                        {
                            tag = "align-x-center align-y-center auto-xy",
                            LayoutOrder = Constants.HELP_PAGE.GAMEPAD_LAYOUT_ORDER[i],
                            key = Constants.HELP_PAGE.GAMEPAD_LAYOUT_ORDER[i],
                        },
                        {
                            Icon = React.createElement(
                                Icon,
                                {
                                    name = j,
                                    size = Enums.IconSize.Large,
                                    style = u9,
                                    testId = a1.testId,
                                }
                            ),
                        }
                    ))
                )
            end

            return v1
        end,
        v2
    )
    v2 = #a1.buttons
    v1 = v2 + (if not a1.addBlankIcon then 0 else if not a1.layoutOrderReversed then 0 else 1)

    return React.createElement(
        View,
        {
            tag = {
                ["row align-x-center align-y-center gap-xsmall auto-xy"] = not FFlagHelpPageCCL,
                ["row align-x-right align-y-center gap-xsmall auto-y"] = FFlagHelpPageCCL and not a1.layoutOrderReversed,
                ["row align-x-left align-y-center gap-xsmall auto-y"] = FFlagHelpPageCCL and a1.layoutOrderReversed,
            },
            Size = if not FFlagHelpPageCCL then
                nil
            else
                UDim2.fromOffset(u2.Size.Size_600 * v1 + u2.Gap.XSmall * (v1 - 1), 0),
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId .. "Container",
        },
        v3
    )
end)
local u54 = React.memo(function(a1)
    -- Line: 188
    -- upvalues: useTokens (val), React (val), ControlActionRow (val), u51 (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = if not a1.layoutOrderReversed then 2 else 1
    local v3 = #a1.buttons
    local v4 = v3
        + (if not a1.addBlankIcon then 0 else if not a1.layoutOrderReversed then 0 else 1)
    v3 = v1.Size.Size_600 * v4 + v1.Gap.XSmall * (v4 - 1)
    local v5 = true

    for i, v in ipairs(a1.actionLabels) do
        if not v.disabled then
            v5 = false
            break
        end
    end

    return React.createElement(
        ControlActionRow,
        {
            actionLabels = a1.actionLabels,
            layoutOrderReversed = a1.layoutOrderReversed,
            layoutOrder = a1.layoutOrder,
            iconWidth = v3,
            testId = "GamepadActionText-" .. a1.testId,
            icon = React.createElement(
                u51,
                {
                    buttons = a1.buttons,
                    platform = a1.platform,
                    addBlankIcon = a1.addBlankIcon,
                    layoutOrderReversed = a1.layoutOrderReversed,
                    isSpatial = a1.isSpatial,
                    isDisabled = v5,
                    testId = "GamepadActionIcon-" .. a1.testId,
                    LayoutOrder = v2,
                }
            ),
        }
    )
end)

return React.memo(
    (React.memo(function(a1)
        -- Line: 220
        -- upvalues: React (val), Constants (val), FFlagHelpPageCCL (val), u54 (val), View (val), u48 (val), u51 (val)
        -- types: a1: table
        local v1, v2
        local useMemo = React.useMemo
        local v3 = {
            a1.controls,
            a1.platform,
            a1.addBlankIcon,
            a1.layoutOrderReversed,
            a1.isSpatial,
        }
        v1, v2, v3 = useMemo(
            function()
                -- Line: 222
                -- upvalues: a1 (val), Constants (upval), FFlagHelpPageCCL (upval), React (upval), u54 (upval)
                -- upvalues: View (upval), u48 (upval), u51 (upval)
                local actionLabels, createElement, gamepadInput, input, v1, v2
                local v3 = {}
                local v4 = {}
                local v5 = {}
                local v6 = nil
                local v7 = nil

                for i, j in a1.controls, v6, v7 do
                    if j.gamepadInput then
                        gamepadInput = j.gamepadInput
                        input = gamepadInput.input

                        if input == nil then
                            input = if not a1.isSpatial then
                                if not Constants.HELP_PAGE.GAMEPAD_PLAYSTATION_PLATFORMS[a1.platform] then
                                    gamepadInput.xboxInput
                                else
                                    gamepadInput.playstationInput
                            else
                                gamepadInput.spatialGamepadInput
                        end

                        if input ~= nil and #input > 0 then
                            v1 = Constants.HELP_PAGE.GAMEPAD_LAYOUT_ORDER[input[1]]

                            if a1.layoutOrderReversed then
                                v1 = -v1
                            end

                            if not FFlagHelpPageCCL then
                                table.insert(
                                    v3,
                                    (React.createElement(
                                        View,
                                        {
                                            tag = "col align-y-center size-0-1000 auto-x",
                                            LayoutOrder = v1,
                                            key = "Text-" .. i,
                                        },
                                        {
                                            ActionText = React.createElement(
                                                u48,
                                                {action = j.label, testId = "GamepadActionText-" .. i}
                                            ),
                                        }
                                    ))
                                )

                                table.insert(
                                    v4,
                                    (React.createElement(
                                        View,
                                        {
                                            tag = "col align-y-center size-0-1000 auto-x",
                                            LayoutOrder = v1,
                                            key = "Icon-" .. i,
                                        },
                                        {
                                            IconContainer = React.createElement(
                                                u51,
                                                {
                                                    buttons = input,
                                                    platform = a1.platform,
                                                    addBlankIcon = a1.addBlankIcon,
                                                    layoutOrderReversed = a1.layoutOrderReversed,
                                                    isSpatial = a1.isSpatial,
                                                    testId = "GamepadActionIcon-" .. i,
                                                }
                                            ),
                                        }
                                    ))
                                )
                            else
                                createElement = React.createElement
                                v2 = {}
                                actionLabels = j.actionLabels or {{label = j.label}}
                                v2.actionLabels = actionLabels
                                v2.buttons = input
                                v2.platform = a1.platform
                                v2.layoutOrder = v1
                                v2.layoutOrderReversed = a1.layoutOrderReversed
                                v2.addBlankIcon = a1.addBlankIcon
                                v2.isSpatial = a1.isSpatial
                                v2.testId = i
                                v2.key = "ActionRow-" .. i

                                table.insert(v5, (createElement(u54, v2)))
                            end
                        end
                    end
                end

                return v3, v4, v5
            end,
            v3
        )

        if FFlagHelpPageCCL then
            return React.createElement(
                View,
                {tag = "col gap-small size-full-0 auto-y"},
                v3
            )
        end

        local createElement = React.createElement
        local v4 = View
        local v5 = {}
        local createElement_2 = React.createElement
        local v6 = {
            tag = {
                ["col align-x-right auto-xy"] = not a1.layoutOrderReversed,
                ["col align-x-left auto-xy"] = a1.layoutOrderReversed,
            },
            LayoutOrder = if not a1.layoutOrderReversed then 1 else 3,
        }
        v5.TextCol = createElement_2(View, v6, v1)
        v5.IconCol = React.createElement(
            View,
            {tag = "col auto-xy", LayoutOrder = 2},
            v2
        )

        return createElement(
            v4,
            {tag = "row gap-small auto-xy"},
            v5
        )
    end))
)