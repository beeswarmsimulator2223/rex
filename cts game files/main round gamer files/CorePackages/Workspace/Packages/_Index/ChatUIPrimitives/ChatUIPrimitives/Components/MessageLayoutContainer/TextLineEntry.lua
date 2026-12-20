-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.MessageLayoutContainer.TextLineEntry
-- Decompile time: 15.22 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)

require(ChatUIPrimitives.Types)

local useStableSignal = require(ChatUIPrimitives.Hooks.useStableSignal)
local formatInlineIcon = require(ChatUIPrimitives.Utils.formatInlineIcon)
local resolveDisplayText = require(ChatUIPrimitives.Translation.resolveDisplayText)
local useTranslateToggle = require(ChatUIPrimitives.Translation.useTranslateToggle)
local TextChannelWindowPerfTracker = require(ChatUIPrimitives.Telemetry.TextChannelWindowPerfTracker)
local RewriteToggle = require(script.Parent.RewriteToggle)
local TranslateHitOverlay = require(script.Parent.TranslateHitOverlay)
local FFlagTCWTranslationSupport = require(ChatUIPrimitives.Flags.FFlagTCWTranslationSupport)
local FFlagExpChatLazyMountRewriteToggle = require(ChatUIPrimitives.Flags.FFlagExpChatLazyMountRewriteToggle)
local FFlagExpChatLatestUsernameWithoutRender = require(ChatUIPrimitives.Flags.FFlagExpChatLatestUsernameWithoutRender)
local useLatestUsername = require(script.Parent.useLatestUsername)
local SelectableUsername = require(script.Parent.SelectableUsername)
local IconName = Foundation.Enums.IconName
local useSignalBinding = SignalsReact.useSignalBinding
local u78 = Signals.createSignal(nil)

local function noop() -- Line: 53
end

local u80 = {affordance = Foundation.Enums.StateLayerAffordance.None}

local function ceilToEven(a1) -- Line: 57; types: a1: number
    local v1 = math.ceil(a1)

    if v1 % 2 == 1 then
        v1 = v1 + 1
    end

    return (math.max(0, v1))
end

local function builderIconSize(a1) -- Line: 66; types: a1: number
    local v1 = math.ceil(a1 * 3 / 4)

    if v1 % 2 == 1 then
        v1 = v1 + 1
    end

    return (tostring((math.max(0, v1))))
end

local function getPresetBoltIconAttributes(a1) -- Line: 70; types: a1: number
    local v1 = {weight = "700"}
    local v2 = math.ceil(a1 * 3 / 4)

    if v2 % 2 == 1 then
        v2 = v2 + 1
    end

    v1.size = tostring((math.max(0, v2)))

    return v1
end

return React.memo(function(a1)
    -- Line: 74
    -- upvalues: Foundation (val), React (val), Signals (val), useStableSignal (val), SignalsReact (val)
    -- upvalues: TextChannelWindowPerfTracker (val), useSignalBinding (val)
    -- upvalues: FFlagExpChatLatestUsernameWithoutRender (val), useLatestUsername (val), u78 (val)
    -- upvalues: FFlagTCWTranslationSupport (val), useTranslateToggle (val), formatInlineIcon (val), IconName (val)
    -- upvalues: resolveDisplayText (val), RewriteToggle (val), FFlagExpChatLazyMountRewriteToggle (val)
    -- upvalues: SelectableUsername (val), TranslateHitOverlay (val), noop (val), u80 (val)
    -- types: a1: table
    local v1
    local u4 = Foundation.Hooks.useTokens()
    local v2 = {u4}
    local u10 = React.useMemo(
        function() -- Line: 79; upvalues: u4 (val)
            local Color3_2 = u4.DarkMode.Content.Muted.Color3
            return string.format("<font color=\"rgb(%d,%d,%d)\">", math.round(Color3_2.R * 255), math.round(Color3_2.G * 255), (math.round(Color3_2.B * 255)))
        end,
        v2
    )
    local useMemo_2 = React.useMemo
    local v3 = {a1.getMessageId, a1.getMessagesMap}
    local v4 = useMemo_2(
        function() -- Line: 89; upvalues: Signals (upval), a1 (val)
            return Signals.createComputed(function(a1_2) -- Line: 90; upvalues: a1 (upval)
                local v1 = a1.getMessageId(a1_2)

                if not v1 then
                    return nil
                end

                return a1.getMessagesMap(a1_2)[v1]
            end)
        end,
        v3
    )
    local u20, u21 = useStableSignal(false)
    local u25 = SignalsReact.useSignalState(a1.getMessageId)
    local v5 = {u25, u21}

    React.useEffect(
        function() -- Line: 104; upvalues: u21 (val)
            u21(false)
        end,
        v5
    )

    v5 = {u25}
    React.useEffect(
        function() -- Line: 107; upvalues: u25 (val), TextChannelWindowPerfTracker (upval)
            if u25 then
                TextChannelWindowPerfTracker.finishMessageIntervals(u25)
            end
        end,
        v5
    )

    local v6 = useSignalBinding(v4)
    local v7 = useSignalBinding(a1.getLayoutOrder)
    v5 = SignalsReact.useSignalState(u20)
    local u57 = SignalsReact.useSignalState(v4)
    local u61 = React.useRef(nil)
    local v8 = u61

    if FFlagExpChatLatestUsernameWithoutRender then
        v8 = useLatestUsername(a1.getMessageId, a1.getLatestMessageId, a1.reportLatestUsername)
    end

    local v9 = SignalsReact.useSignalState(not FFlagExpChatLatestUsernameWithoutRender and a1.getLatestMessageId or u78)
    local u84 = false

    if u25 ~= nil then
        u84 = u25 == v9
    end

    local reportLatestUsername = a1.reportLatestUsername
    local v10 = {u84, reportLatestUsername}

    React.useEffect(
        function()
            -- Line: 137
            -- upvalues: FFlagExpChatLatestUsernameWithoutRender (upval), reportLatestUsername (val), u84 (val)
            -- upvalues: u61 (val)
            if FFlagExpChatLatestUsernameWithoutRender then
                return
            end

            if reportLatestUsername ~= nil and u84 then
                reportLatestUsername(u61.current)
                return function() -- Line: 145; upvalues: reportLatestUsername (upval)
                    reportLatestUsername(nil)
                end
            end
        end,
        v10
    )

    local v11 = nil

    if FFlagTCWTranslationSupport then
        v1 = a1.isTranslationSettingEnabled == true
        v11 = useTranslateToggle(u57, u25, v1)
    end

    local isOffered = false

    if v11 ~= nil then
        isOffered = v11.isOffered
    end

    local shouldShowTranslation = false

    if v11 ~= nil then
        shouldShowTranslation = v11.shouldShowTranslation
    end

    local v12 = {u57, u4}
    local u141 = React.useMemo(
        function() -- Line: 157; upvalues: u57 (ref), formatInlineIcon (upval), IconName (upval), u4 (val)
            if u57 and u57.presetId and u57.presetId ~= "" then
                local v1 = formatInlineIcon
                local LightningBolt = IconName.LightningBolt
                local v2 = {weight = "700"}
                local v3 = math.ceil(u4.Typography.BodyLarge.FontSize * 3 / 4)

                if v3 % 2 == 1 then
                    v3 = v3 + 1
                end

                v2.size = tostring((math.max(0, v3)))

                return v1(LightningBolt, v2)
            end

            return ""
        end,
        v12
    )
    v12 = {u57, u4}
    local u148 = React.useMemo(
        function() -- Line: 167; upvalues: u57 (ref), formatInlineIcon (upval), u4 (val)
            if u57 and u57.iconName and u57.iconName ~= "" then
                local v1 = formatInlineIcon
                local iconName = u57.iconName
                local v2 = {weight = "600"}
                local v3 = math.ceil(u4.Typography.BodyLarge.FontSize * 3 / 4)

                if v3 % 2 == 1 then
                    v3 = v3 + 1
                end

                v2.size = tostring((math.max(0, v3)))

                return v1(iconName, v2)
            end

            return ""
        end,
        v12
    )
    local v13 = {u57, u141, u148, u10, shouldShowTranslation, isOffered}
    local v14 = React.useMemo(
        function()
            -- Line: 181
            -- upvalues: u57 (ref), FFlagTCWTranslationSupport (upval), resolveDisplayText (upval), isOffered (val)
            -- upvalues: shouldShowTranslation (val), u141 (ref), u148 (val), u10 (val)
            if not u57 then
                return ""
            end

            local content = if not FFlagTCWTranslationSupport then
                u57.content
            else
                resolveDisplayText(u57, isOffered and shouldShowTranslation)
            local v1 = u57.prefixText or ""

            if u57.messageType == "user" then
                local v2 = if not isOffered then "" else "     "
                local v3 = u141

                if v3 ~= "" then
                    return (("%* %*%* %*"):format(v1, v2, content, v3))
                end

                return (("%* %*%*"):format(v1, v2, content))
            end

            if u57.messageType == "system-roblox" then
                return content
            end

            if u148 ~= "" then
                return u10 .. u148 .. " " .. content .. "</font>"
            end

            return u10 .. content .. "</font>"
        end,
        v13
    )
    local v15 = u57 ~= nil
    v13 = {u20, u21}
    v1 = React.useCallback(
        function() -- Line: 209; upvalues: u21 (val), u20 (val)
            u21(not u20())
        end,
        v13
    )
    local useMemo_6 = React.useMemo
    local v16 = {a1.fontFace or false}
    v12 = useMemo_6(
        function() -- Line: 214; upvalues: a1 (val)
            if a1.fontFace then
                return {Font = a1.fontFace}
            end

            return nil
        end,
        v16
    )
    v13 = u57 and u57.prefixText or ""
    v16 = false

    if a1.selectableRows == true then
        v16 = false

        if u57 ~= nil then
            v16 = false

            if u57.messageType == "user" then
                v16 = v13 ~= ""
            end
        end
    end

    local v17 = false

    if a1.selectableRows == true then
        v17 = not v16
    end

    local fontFace = a1.fontFace

    if fontFace == nil then
        local Font_2 = u4.Typography.BodyLarge.Font

        if typeof(Font_2) == "Font" then
            fontFace = Font_2
        elseif typeof(Font_2) == "EnumItem" then
            fontFace = Font.fromEnum(Font_2)
        end
    end

    local v18 = React.createElement(
        Foundation.Text,
        {
            tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left text-align-y-top content-emphasis",
            RichText = true,
            LayoutOrder = 1,
            Text = v14,
            fontStyle = v12,
        }
    )
    local v19 = {
        rewriteToggle = React.createElement(
            RewriteToggle,
            {LayoutOrder = 2, messageBinding = v6, showOriginal = v5, onToggle = v1}
        ),
    }

    if FFlagExpChatLazyMountRewriteToggle then
        if u57 == nil or u57.wasRewritten ~= true then
            v19.rewriteToggle = nil
            v19.rewriteToggleSpacer = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.fromScale(0, 0)}
            )
        end
    end

    local v20 = isOffered and v11 ~= nil

    if v16 then
        v19.messageRow = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                label = v18,
                usernameSelection = if not v16 then
                    nil
                else
                    React.createElement(
                        SelectableUsername,
                        {
                            prefixText = v13,
                            fontFace = fontFace,
                            textSize = u4.Typography.BodyLarge.FontSize,
                            selectionCursor = a1.selectionCursor,
                            buttonRef = v8,
                        }
                    ),
                translateHit = if not v20 then
                    nil
                else
                    React.createElement(
                        TranslateHitOverlay,
                        {
                            prefixText = v13,
                            fontFace = fontFace,
                            textSize = u4.Typography.BodyLarge.FontSize,
                            onActivated = v11.onToggle,
                        }
                    ),
            }
        )
    elseif not v20 then
        v19.label = v18
    else
        v19.messageRow = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                label = v18,
                usernameSelection = if not v16 then
                    nil
                else
                    React.createElement(
                        SelectableUsername,
                        {
                            prefixText = v13,
                            fontFace = fontFace,
                            textSize = u4.Typography.BodyLarge.FontSize,
                            selectionCursor = a1.selectionCursor,
                            buttonRef = v8,
                        }
                    ),
                translateHit = if not v20 then
                    nil
                else
                    React.createElement(
                        TranslateHitOverlay,
                        {
                            prefixText = v13,
                            fontFace = fontFace,
                            textSize = u4.Typography.BodyLarge.FontSize,
                            onActivated = v11.onToggle,
                        }
                    ),
            }
        )
    end

    return (React.createElement(
        Foundation.View,
        {
            tag = "col gap-xsmall size-full-0 auto-y",
            backgroundStyle = {Transparency = 1, Color3 = Color3.new(0, 0, 0)},
            LayoutOrder = v7,
            Visible = v15,
            onActivated = if not v17 then nil else noop,
            stateLayer = if not v17 then nil else u80,
            selection = if not v17 then nil else {Selectable = v15, SelectionImageObject = a1.selectionCursor},
        },
        v19
    ))
end)