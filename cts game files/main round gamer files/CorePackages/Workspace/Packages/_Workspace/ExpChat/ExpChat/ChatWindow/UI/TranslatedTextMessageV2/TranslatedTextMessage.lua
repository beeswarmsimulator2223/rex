-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.TranslatedTextMessageV2.TranslatedTextMessage
-- Decompile time: 41.25 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Localization = require(ExpChat.Localization)
local Flags = ExpChat.Flags
local FFlagDebugMessageProfiling = require(Flags.FFlagDebugMessageProfiling)
local FFlagEnableInExpChatRewrite = require(Flags.FFlagEnableInExpChatRewrite)
local FFlagExpChatRewriteInline = require(Flags.FFlagExpChatRewriteInline)
local FFlagExpChatRewriteToggleAnalytics = require(Flags.FFlagExpChatRewriteToggleAnalytics)
local FStringInExpChatRewriteLabelKey = require(Flags.FStringInExpChatRewriteLabelKey)
local FIntExpChatWindowTransparencyRewriteInteractableThreshold = require(Flags.FIntExpChatWindowTransparencyRewriteInteractableThreshold)
local FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2 = require(Flags.FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2)
local FFlagExpChatPolishSummaryMessageUI = require(Flags.FFlagExpChatPolishSummaryMessageUI)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local isChatWindowEnlargeEnabled = require(ExpChat.isChatWindowEnlargeEnabled)
local FFlagExpChatMessageEffectChatWindowEnlargePadding = require(Flags.FFlagExpChatMessageEffectChatWindowEnlargePadding)
local FFlagExpChatMessageEffectChatWindowEnlargeLineHeight = require(Flags.FFlagExpChatMessageEffectChatWindowEnlargeLineHeight)
local FIntExpChatMessageEffectChatWindowEnlargePaddingPixels = require(Flags.FIntExpChatMessageEffectChatWindowEnlargePaddingPixels)
local getPresetIconRichText = ExpChatShared.getPresetIconRichText
local TextChatMessageChatActionType = require(ExpChat.TextChatMessageChatActionType)
local summaryMessageRichText = require(ExpChat.summaryMessageRichText)
local RewriteToggle = require(script.Parent.RewriteToggle)
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local GetRewriteDropdownStore = require(ExpChat.Stores.GetRewriteDropdownStore)
local MessageEffect = require(ExpChat.MessageEffects.MessageEffect)
local getMessageTextSize = require(Parent.ChatUIPrimitives).Utils.getMessageTextSize
local useFinishChatWindowMessageRenderIntervals = require(Parent.ChatUIPrimitives).Hooks.useFinishChatWindowMessageRenderIntervals
local applyChatWindowMessageEffects = require(ExpChat.MessageEffects.applyChatWindowMessageEffects)
local getChatWindowPrefixOffset = require(ExpChat.MessageEffects.getChatWindowPrefixOffset)
local getChatWindowMessageLineHeight = require(ExpChat.MessageEffects.getChatWindowMessageLineHeight)
local useCursor = UIBlox.App.SelectionCursor.useCursor
local Config = require(ExpChat.Config)
local Helpers = ExpChat.ChatWindow.Helpers
local duplicateInvisibleText = require(Helpers.duplicateInvisibleText)
local mergeBindableScalar = require(Helpers.mergeBindableScalar)

local function calculateTransparency(a1, a2) -- Line: 55; types: a1: number, a2: number
    return a1 + a2 * (1 - a1)
end

local function appendVerifiedBadge(a1) -- Line: 59; upvalues: Config (val); types: a1: string
    return string.gsub(a1, ":(%S-)$", Config.VERIFIED_EMOJI .. ":%1")
end

local function trim(a1) -- Line: 63; types: a1: string
    if a1:match("^()%s*$") then
        return ""
    end

    return (a1:match("^%s*(.*%S)"))
end

local function getPropertyFromObjBinding(a1, a2) -- Line: 67; types: a2: string
    return a1:map(function(a1) -- Line: 71; upvalues: a2 (val)
        if a1 then
            return a1[a2]
        end

        return nil
    end)
end

local function appendTrustedIndicator(a1, a2, a3, a4, a5)
    -- Line: 76
    -- types: a1: string, a2: string, a3: number, a4: number
    local v1 = a5.Color.Shift.Shift_300.Color3:ToHex()
    local Transparency = a5.Color.Shift.Shift_300.Transparency
    local v2 = Transparency + a3 * (1 - Transparency)
    local v3 = a5.Color.Content.Emphasis.Color3:ToHex()
    local Transparency_2 = a5.Color.Content.Emphasis.Transparency
    local v4 = Transparency_2 + a3 * (1 - Transparency_2)
    local v5 = a4 - 4
    local v6 = ("%*</mark>"):format((("%*_</stroke></font>"):format((("%*<font color='#%*' transparency='%*'>%*</font>"):format(("%*<font transparency='1' weight='%*' size='%*'><stroke transparency='1'>_"):format(("<mark color='#%*' transparency='%*'>"):format(v1, v2), 600, v5), v3, v4, a2)))))

    if string.find(a1, ":([%S:]-)$") then
        return string.gsub(a1, ":([%S:]-)$", ((" %* :%%1"):format(v6)))
    end

    return (("%* %*"):format(a1, v6))
end

return React.memo(function(a1)
    -- Line: 136
    -- upvalues: FFlagDebugMessageProfiling (val), getMessageTextSize (val), Localization (val)
    -- upvalues: FFlagExpChatRewriteInline (val), FFlagEnableInExpChatRewrite (val)
    -- upvalues: FStringInExpChatRewriteLabelKey (val), Foundation (val), React (val)
    -- upvalues: useFinishChatWindowMessageRenderIntervals (val), GetMessagesStore (val), GetRewriteDropdownStore (val)
    -- upvalues: FFlagExpChatRewriteToggleAnalytics (val), ExpChatShared (val), Config (val)
    -- upvalues: appendTrustedIndicator (val), trim (val), FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2 (val)
    -- upvalues: FFlagExpChatPolishSummaryMessageUI (val), FFlagExpChatPresetChatEnabled (val)
    -- upvalues: isChatWindowEnlargeEnabled (val), applyChatWindowMessageEffects (val), getPresetIconRichText (val)
    -- upvalues: TextChatMessageChatActionType (val), summaryMessageRichText (val), duplicateInvisibleText (val)
    -- upvalues: getChatWindowPrefixOffset (val), FFlagExpChatMessageEffectChatWindowEnlargeLineHeight (val)
    -- upvalues: getChatWindowMessageLineHeight (val), FIntExpChatWindowTransparencyRewriteInteractableThreshold (val)
    -- upvalues: useCursor (val), FFlagExpChatMessageEffectChatWindowEnlargePadding (val), MessageEffect (val)
    -- upvalues: FIntExpChatMessageEffectChatWindowEnlargePaddingPixels (val), mergeBindableScalar (val)
    -- upvalues: RewriteToggle (val)
    -- types: a1: table
    local v1

    if FFlagDebugMessageProfiling then
        debug.profilebegin("TranslatedTextMessage")
    end

    local isSpatialUIEnabled = a1.isSpatialUIEnabled
    local u10 = getMessageTextSize(a1.chatWindowSettings, isSpatialUIEnabled)
    local useLocalization = Localization.useLocalization
    local v2 = {
        trustedLabelText = "CoreScripts.TextChat.ChatWindow.TrustedLabel",
        rewrittenLabelText = if not FFlagExpChatRewriteInline then
            nil
        else
            if not FFlagEnableInExpChatRewrite then nil else FStringInExpChatRewriteLabelKey,
    }
    v2.defaultRewrittenLabelText = if not FFlagExpChatRewriteInline then
        nil
    else
        if not FFlagEnableInExpChatRewrite then nil else "CoreScripts.TextChat.ChatWindow.RewrittenLabel"
    local u32 = useLocalization(v2)
    local rewrittenLabelText = nil

    if FFlagExpChatRewriteInline and FFlagEnableInExpChatRewrite then
        rewrittenLabelText = if not u32.rewrittenLabelText then
            u32.defaultRewrittenLabelText
        else
            if u32.rewrittenLabelText == "" then
                u32.defaultRewrittenLabelText
            else
                u32.rewrittenLabelText
    end

    local u44 = Foundation.Hooks.useTokens()
    local useCallback = React.useCallback
    local v3 = {a1.message}
    local u59 = useFinishChatWindowMessageRenderIntervals(
        (useCallback(
            function() -- Line: 170; upvalues: a1 (val)
                if a1.message and a1.message.current then
                    return a1.message.current.messageId
                end

                return nil
            end,
            v3
        ))
    )
    local v4 = {u59}
    v3 = React.useCallback(
        function(a1) -- Line: 175; upvalues: u59 (val)
            if a1 and a1.Text and a1.Text ~= "" then
                u59()
            end
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    local v5 = {a1.onTextMessageLabelButtonActivated}
    local v6 = useCallback_3(
        function() -- Line: 181; upvalues: a1 (val)
            a1.onTextMessageLabelButtonActivated(a1.message.current)
        end,
        v5
    )
    v4 = React.useCallback(
        function() -- Line: 185; upvalues: a1 (val), GetMessagesStore (upval)
            local current = a1.message.current
            ;(GetMessagesStore(false)).toggleMessageTranslation(not current.useTranslation, current.messageId)
        end,
        {}
    )
    v5 = nil

    if FFlagEnableInExpChatRewrite then
        local useCallback_5 = React.useCallback
        v1 = {a1.message}
        v5 = useCallback_5(
            function()
                -- Line: 193
                -- upvalues: a1 (val), GetRewriteDropdownStore (upval), FFlagExpChatRewriteToggleAnalytics (upval)
                -- upvalues: ExpChatShared (upval)
                local current = a1.message.current

                if current and current.messageId then
                    local v1 = GetRewriteDropdownStore(false)

                    if FFlagExpChatRewriteToggleAnalytics then
                        local v2 = (v1.getOpenMessageId(false)) == current.messageId
                        local wasRewritten = current.wasRewritten

                        if wasRewritten then
                            wasRewritten = false

                            if current.originalText ~= nil then
                                wasRewritten = current.originalText ~= ""
                            end
                        end

                        ExpChatShared.Analytics:TelemetryLogEvent(
                            ExpChatShared.Analytics.RewriteDropdownToggledConfig,
                            {
                                messageId = current.messageId,
                                isDropdownOpen = tostring(v2),
                                showOriginalText = tostring(wasRewritten),
                            },
                            ExpChatShared.Analytics.DefaultStandardizedFields
                        )
                    end

                    v1.toggleDropdown(current.messageId)
                end
            end,
            v1
        )
    end

    local v7 = {a1.originalPrefixText, a1.isUserVerified}
    table.insert(v7, a1.isTrustedConnection)
    table.insert(v7, a1.textTransparency)
    table.insert(v7, a1.prefixTextProperties)

    local v8 = (React.joinBindings(v7)):map(function(a1)
        -- Line: 218
        -- upvalues: Config (upval), appendTrustedIndicator (upval), u32 (val), u44 (val)
        local v1 = a1[1]
        local v2 = a1[2]
        local v3 = v1
        local v4 = string.len(v1)

        if v4 > 0 then
            if v2 then
                v3 = string.gsub(v3, ":(%S-)$", Config.VERIFIED_EMOJI .. ":%1")
            end

            v4 = a1[3] or false
            local v5 = if a1[4] ~= nil then a1[4] else 1
            local v6 = a1[5]

            if v4 then
                v3 = appendTrustedIndicator(v3, u32.trustedLabelText, v5, v6.TextSize, u44)
            end
        end

        return v3
    end)
    v1 = v8:map(trim)
    local v9 = a1.bodyTextProperties:map(function(a1) -- Line: 247; upvalues: isSpatialUIEnabled (val), u10 (val)
        if isSpatialUIEnabled then
            return u10
        end

        return a1.TextSize
    end)
    local v10 = {
        v8,
        a1.shouldShowTranslationToggle,
        a1.originalBodyText,
        a1.prefixTextProperties,
    }

    if FFlagExpChatRewriteInline and FFlagEnableInExpChatRewrite then
        table.insert(v10, a1.wasRewritten)
        table.insert(v10, a1.isRewriteWindowOpen)
    end

    local u155 = nil

    if FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2 then
        u155 = #v10 + 1
        table.insert(v10, a1.chatActionType)
    end

    local u167 = nil

    if FFlagExpChatPolishSummaryMessageUI or FFlagExpChatPresetChatEnabled then
        u167 = #v10 + 1
        table.insert(v10, v9)
    end

    local u183 = nil

    if FFlagExpChatPresetChatEnabled and a1.isPresetMessage ~= nil then
        u183 = #v10 + 1
        table.insert(v10, a1.isPresetMessage)
    end

    local u195 = nil

    if isChatWindowEnlargeEnabled() and a1.effects ~= nil then
        u195 = #v10 + 1
        table.insert(v10, a1.effects)
    end

    local v11 = (React.joinBindings(v10)):map(function(a1)
        -- Line: 282
        -- upvalues: isChatWindowEnlargeEnabled (upval), u195 (ref), applyChatWindowMessageEffects (upval)
        -- upvalues: FFlagExpChatPresetChatEnabled (upval), u183 (ref), getPresetIconRichText (upval), u167 (ref)
        -- upvalues: FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2 (upval), u155 (ref)
        -- upvalues: TextChatMessageChatActionType (upval), FFlagExpChatPolishSummaryMessageUI (upval)
        -- upvalues: summaryMessageRichText (upval), u44 (val), duplicateInvisibleText (upval)
        -- upvalues: FFlagExpChatRewriteInline (upval), FFlagEnableInExpChatRewrite (upval), Foundation (upval)
        -- upvalues: rewrittenLabelText (ref)
        local v1
        local v2 = a1[1]
        local v3 = a1[2]
        local v4 = a1[3]
        local v5 = a1[4]
        local v6 = v4

        if isChatWindowEnlargeEnabled() and u195 ~= nil then
            v6 = applyChatWindowMessageEffects(v6, a1[u195])
        end

        if FFlagExpChatPresetChatEnabled and u183 ~= nil and a1[u183] then
            v6 = v6 .. (" %*"):format((getPresetIconRichText(a1[u167])))
        end

        if FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2 then
            v1 = a1[u155]

            if v1 == TextChatMessageChatActionType.Summary then
                v1 = nil

                if FFlagExpChatPolishSummaryMessageUI then
                    v1 = a1[u167]
                end

                v6 = summaryMessageRichText.wrapInSummaryMutedStyle((summaryMessageRichText.getSummaryIconPrefix(v1)) .. " " .. v6, u44.Color.Content.Muted.Color3:ToHex(), v1)
            end
        end

        if 0 < (string.len(v2)) then
            if v3 then
                v6 = "     " .. v6
            end

            v6 = (duplicateInvisibleText(v2, v5.FontFace, v5.TextSize)) .. " " .. v6
        end

        if FFlagExpChatRewriteInline and FFlagEnableInExpChatRewrite then
            v1 = a1[5]
            local v7 = a1[6]

            if v1 then
                local ChevronLargeUp = if not v7 then
                    Foundation.Enums.IconName.ChevronLargeDown
                else
                    Foundation.Enums.IconName.ChevronLargeUp
                v6 = ("%* <font size='%*' color='#%*'>%*<font transparency='1'><stroke transparency='1'>_</stroke></font>%*</font>"):format(v6, v5.TextSize - 4, u44.Color.Content.Muted.Color3:ToHex(), ("(%*)"):format(rewrittenLabelText), (("<font weight='600' family='rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json'>%*</font>"):format(ChevronLargeUp)))
            end
        end

        return v6
    end)
    local v12 = v9:map(function(a1) -- Line: 344
        return UDim2.new(0, a1 - 2, 0, a1 - 2)
    end)
    local v13 = a1.originalPrefixText:map(function(a1) -- Line: 347
        return 0 < (string.len(a1))
    end)
    local prefixTextProperties_2 = a1.prefixTextProperties
    local u248 = "UIGradient"
    local v14 = prefixTextProperties_2:map(function(a1) -- Line: 71; upvalues: u248 (val)
        if a1 then
            return a1[u248]
        end

        return nil
    end)
    local v15 = nil

    if isChatWindowEnlargeEnabled() and a1.effects ~= nil then
        v15 = (React.joinBindings({a1.effects, a1.prefixTextProperties})):map(function(a1)
            -- Line: 354
            -- upvalues: getChatWindowPrefixOffset (upval)
            return UDim2.fromOffset(0, getChatWindowPrefixOffset(a1[1], a1[2].TextSize))
        end)
    end

    local v16 = nil

    if FFlagExpChatMessageEffectChatWindowEnlargeLineHeight
        and isChatWindowEnlargeEnabled()
        and a1.effects ~= nil then
        v16 = (React.joinBindings({a1.effects, v9, a1.prefixTextProperties})):map(function(a1)
            -- Line: 365
            -- upvalues: getChatWindowMessageLineHeight (upval)
            return getChatWindowMessageLineHeight(a1[1], a1[2], a1[3].TextSize)
        end)
    end

    local v17 = nil
    local v18 = nil

    if FFlagEnableInExpChatRewrite then
        local wasRewritten_2 = a1.wasRewritten
        v17 = wasRewritten_2:map(function(a1) -- Line: 375; upvalues: FFlagExpChatRewriteInline (upval)
            return a1 and not FFlagExpChatRewriteInline
        end)

        if FFlagExpChatRewriteInline then
            local chatWindowTransparencyBindable = a1.chatWindowTransparencyBindable

            if chatWindowTransparencyBindable == nil then
                v18 = wasRewritten_2
            elseif typeof(chatWindowTransparencyBindable) ~= "number" then
                v18 = (React.joinBindings({wasRewritten_2, chatWindowTransparencyBindable})):map(function(a1)
                    -- Line: 393
                    -- upvalues: FIntExpChatWindowTransparencyRewriteInteractableThreshold (upval)
                    return a1[1] and a1[2] < FIntExpChatWindowTransparencyRewriteInteractableThreshold
                end)
            else
                local u306 = chatWindowTransparencyBindable
                    < FIntExpChatWindowTransparencyRewriteInteractableThreshold
                v18 = wasRewritten_2:map(function(a1) -- Line: 386; upvalues: u306 (val)
                    return a1 and u306
                end)
            end
        end
    end

    local v19 = useCursor()
    local v20 = nil

    if FFlagExpChatMessageEffectChatWindowEnlargePadding
        and isChatWindowEnlargeEnabled()
        and a1.effects ~= nil then
        v20 = a1.effects:map(function(a1)
            -- Line: 403
            -- upvalues: MessageEffect (upval), FIntExpChatMessageEffectChatWindowEnlargePaddingPixels (upval)
            return UDim.new(0, if not a1 then 0 else if not table.find(a1, MessageEffect.ChatWindowEnlarge) then 0 else FIntExpChatMessageEffectChatWindowEnlargePaddingPixels)
        end)
    end

    local createElement = React.createElement
    local v21 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.new(1, 0, 0, 0),
        LayoutOrder = a1.layoutOrder,
        Visible = a1.visible,
    }
    local v22 = {
        UIPadding = React.createElement(
            "UIPadding",
            {PaddingRight = a1.arButtonPadding, PaddingTop = v20, PaddingBottom = v20}
        ),
    }
    v22.ColumnLayout = if not FFlagEnableInExpChatRewrite or FFlagExpChatRewriteInline then
        nil
    else
        React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        )
    local createElement_4 = React.createElement
    local v23 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.new(1, 0, 0, 0),
    }
    v23.LayoutOrder = if not FFlagEnableInExpChatRewrite then nil else 1
    local v24 = {}
    local createElement_5 = React.createElement
    local v25 = {
        BackgroundTransparency = 1,
        RichText = true,
        TextWrapped = true,
        AutomaticSize = Enum.AutomaticSize.XY,
    }
    local prefixTextProperties_3 = a1.prefixTextProperties
    local u401 = "FontFace"
    v25.FontFace = prefixTextProperties_3:map(function(a1) -- Line: 71; upvalues: u401 (val)
        if a1 then
            return a1[u401]
        end

        return nil
    end)
    v25.LineHeight = v16
    v25.Position = v15
    v25.Text = v8
    local prefixTextProperties_4 = a1.prefixTextProperties
    local u437 = "TextColor3"
    v25.TextColor3 = prefixTextProperties_4:map(function(a1) -- Line: 71; upvalues: u437 (val)
        if a1 then
            return a1[u437]
        end

        return nil
    end)
    local prefixTextProperties_5 = a1.prefixTextProperties
    local u444 = "TextSize"
    v25.TextSize = prefixTextProperties_5:map(function(a1) -- Line: 71; upvalues: u444 (val)
        if a1 then
            return a1[u444]
        end

        return nil
    end)
    local prefixTextProperties_6 = a1.prefixTextProperties
    local u451 = "TextStrokeColor3"
    v25.TextStrokeColor3 = prefixTextProperties_6:map(function(a1) -- Line: 71; upvalues: u451 (val)
        if a1 then
            return a1[u451]
        end

        return nil
    end)
    local prefixTextProperties_7 = a1.prefixTextProperties
    local u459 = "TextStrokeTransparency"
    v25.TextStrokeTransparency = mergeBindableScalar(
        prefixTextProperties_7:map(function(a1) -- Line: 71; upvalues: u459 (val)
            if a1 then
                return a1[u459]
            end

            return nil
        end),
        a1.textTransparency
    )
    v25.TextTransparency = mergeBindableScalar(0, a1.textTransparency)
    v25.TextXAlignment = Enum.TextXAlignment.Left
    v25.TextYAlignment = Enum.TextYAlignment.Top
    v25.Visible = v13
    local v26 = {}
    local createElement_6 = React.createElement
    local v27 = {}
    local u486 = "Enabled"
    v27.Enabled = v14:map(function(a1) -- Line: 71; upvalues: u486 (val)
        if a1 then
            return a1[u486]
        end

        return nil
    end)
    local u499 = "Color"
    v27.Color = v14:map(function(a1) -- Line: 71; upvalues: u499 (val)
        if a1 then
            return a1[u499]
        end

        return nil
    end)
    local u504 = "Offset"
    v27.Offset = v14:map(function(a1) -- Line: 71; upvalues: u504 (val)
        if a1 then
            return a1[u504]
        end

        return nil
    end)
    local u509 = "Rotation"
    v27.Rotation = v14:map(function(a1) -- Line: 71; upvalues: u509 (val)
        if a1 then
            return a1[u509]
        end

        return nil
    end)
    local u514 = "Transparency"
    v27.Transparency = v14:map(function(a1) -- Line: 71; upvalues: u514 (val)
        if a1 then
            return a1[u514]
        end

        return nil
    end)
    v26.UIGradient = createElement_6("UIGradient", v27)
    v24.PrefixText = createElement_5("TextLabel", v25, v26)
    local createElement_7 = React.createElement
    v25 = {AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1}
    local bodyTextProperties_2 = a1.bodyTextProperties
    local u533 = "FontFace"
    v25.FontFace = bodyTextProperties_2:map(function(a1) -- Line: 71; upvalues: u533 (val)
        if a1 then
            return a1[u533]
        end

        return nil
    end)
    v25.LineHeight = v16
    v25.RichText = true
    v25.Size = UDim2.new(1, 0, 0, 0)
    v25.Text = v11
    local bodyTextProperties_3 = a1.bodyTextProperties
    local u559 = "TextColor3"
    v25.TextColor3 = bodyTextProperties_3:map(function(a1) -- Line: 71; upvalues: u559 (val)
        if a1 then
            return a1[u559]
        end

        return nil
    end)
    v25.TextSize = v9
    local bodyTextProperties_4 = a1.bodyTextProperties
    local u575 = "TextStrokeColor3"
    v25.TextStrokeColor3 = bodyTextProperties_4:map(function(a1) -- Line: 71; upvalues: u575 (val)
        if a1 then
            return a1[u575]
        end

        return nil
    end)
    local bodyTextProperties_5 = a1.bodyTextProperties
    local u583 = "TextStrokeTransparency"
    v25.TextStrokeTransparency = mergeBindableScalar(
        bodyTextProperties_5:map(function(a1) -- Line: 71; upvalues: u583 (val)
            if a1 then
                return a1[u583]
            end

            return nil
        end),
        a1.textTransparency
    )
    v25.TextTransparency = mergeBindableScalar(0, a1.textTransparency)
    v25.TextWrapped = true
    v25.TextXAlignment = Enum.TextXAlignment.Left
    v25.TextYAlignment = Enum.TextYAlignment.Top
    v25[React.Change.Text] = v3
    local v28 = if not FFlagExpChatRewriteInline then
        nil
    else
        if not FFlagEnableInExpChatRewrite then nil else v5
    v25[React.Event.Activated] = v28
    v25.Interactable = if not FFlagExpChatRewriteInline then
        nil
    else
        if not FFlagEnableInExpChatRewrite then nil else v18
    v24.BodyText = createElement_7(if not FFlagExpChatRewriteInline then "TextLabel" else if not FFlagEnableInExpChatRewrite then "TextLabel" else "TextButton", v25)
    local createElement_8 = React.createElement
    v25 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Position = v15,
        Size = UDim2.new(1, 0, 0, 0),
        Visible = v13,
    }
    v26 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4),
            }
        ),
    }
    local createElement_10 = React.createElement
    v27 = {AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1}
    local prefixTextProperties_8 = a1.prefixTextProperties
    local u727 = "FontFace"
    v27.FontFace = prefixTextProperties_8:map(function(a1) -- Line: 71; upvalues: u727 (val)
        if a1 then
            return a1[u727]
        end

        return nil
    end)
    v27.LineHeight = v16
    v27.RichText = true
    v27.SelectionImageObject = v19
    v27.Size = UDim2.new(0, 0, 0, 0)
    v27.Text = v1
    local prefixTextProperties_9 = a1.prefixTextProperties
    local u775 = "TextSize"
    v27.TextSize = prefixTextProperties_9:map(function(a1) -- Line: 71; upvalues: u775 (val)
        if a1 then
            return a1[u775]
        end

        return nil
    end)
    v27.TextStrokeTransparency = 1
    v27.TextTransparency = 1
    v27.TextWrapped = true
    v27.TextXAlignment = Enum.TextXAlignment.Left
    v27.TextYAlignment = Enum.TextYAlignment.Top
    v27.LayoutOrder = 1
    v27[React.Event.Activated] = v6
    v26.TextButton = createElement_10("TextButton", v27)
    v26.TranslationButton = React.createElement(
        "ImageButton",
        {
            BackgroundTransparency = 1,
            HoverImage = "rbxasset://textures/translateIconDark.png",
            Image = "rbxasset://textures/translateIcon.png",
            ImageTransparency = mergeBindableScalar(0, a1.textTransparency),
            LayoutOrder = 2,
            PressedImage = "rbxasset://textures/translateIconDark.png",
            SelectionImageObject = v19,
            Size = v12,
            Visible = a1.shouldShowTranslationToggle,
            [React.Event.Activated] = v4,
        }
    )
    v24.TextMessageButton = createElement_8("Frame", v25, v26)
    v22.TextMessage = createElement_4("Frame", v23, v24)
    v22.RewriteToggle = if not FFlagEnableInExpChatRewrite or FFlagExpChatRewriteInline then
        nil
    else
        React.createElement(
            RewriteToggle,
            {
                LayoutOrder = 2,
                isRewriteMenuOpen = a1.isRewriteWindowOpen,
                textTransparency = a1.textTransparency,
                onActivated = v5,
                Visible = v17,
            }
        )
    local v29 = createElement("Frame", v21, v22)

    if FFlagDebugMessageProfiling then
        debug.profileend()
    end

    return v29
end)