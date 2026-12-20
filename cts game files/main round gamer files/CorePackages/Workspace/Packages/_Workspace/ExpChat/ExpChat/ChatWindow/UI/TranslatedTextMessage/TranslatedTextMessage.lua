-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.TranslatedTextMessage.TranslatedTextMessage
-- Decompile time: 88.78 ms

local IXPService = game:GetService("IXPService")
local TextChatService = game:GetService("TextChatService")
local Players = game:GetService("Players")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Parent_2 = ExpChat.Parent
local UserProfileStore = require(Parent.UserProfiles).Stores.UserProfileStore
local SignalsReact = require(Parent.SignalsReact)
local React = require(Parent_2.React)
local RoactRodux = require(Parent.RoactRodux)
local SharedFlags = require(Parent.SharedFlags)
local DataHydration = require(Parent.DataHydration)
local Signals = require(Parent.Signals)
local Foundation = require(Parent.Foundation)
local Dictionary = require(Parent.llama).Dictionary
local Localization = require(ExpChat.Localization)
local isChatRegionLocked = require(ExpChat.isChatRegionLocked)
local showChatEnabledUI = require(ExpChat.showChatEnabledUI)
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local GetChatStatusStore = require(ExpChat.Stores.GetChatStatusStore)
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local UIBlox = require(Parent.UIBlox)
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local FFlagExpChatReportHistoricalRenders = SharedFlags.FFlagExpChatReportHistoricalRenders
local FFlagExpChatRenderHistoricalMessages = SharedFlags.FFlagExpChatRenderHistoricalMessages
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local shouldSendHighFrequencyTelemetry = require(ExpChat.shouldSendHighFrequencyTelemetry)
local ExpChatPerfTracker = require(Parent.ChatUIPrimitives).Telemetry.ExpChatPerfTracker
local applyChatWindowMessageEffects = require(ExpChat.MessageEffects.applyChatWindowMessageEffects)
local getMessageEffects = require(ExpChat.MessageEffects.getMessageEffects)
local getChatWindowMessageEffects = require(ExpChat.MessageEffects.getChatWindowMessageEffects)
local getChatWindowPrefixOffset = require(ExpChat.MessageEffects.getChatWindowPrefixOffset)
local getChatWindowMessageLineHeight = require(ExpChat.MessageEffects.getChatWindowMessageLineHeight)
local MessageEffect = require(ExpChat.MessageEffects.MessageEffect)
local TextChatMessageChatActionType = require(ExpChat.TextChatMessageChatActionType)
local isChatWindowEnlargeEnabled = require(ExpChat.isChatWindowEnlargeEnabled)
local FFlagExpChatMessageEffectChatWindowEnlargePadding = require(ExpChat.Flags.FFlagExpChatMessageEffectChatWindowEnlargePadding)
local FFlagExpChatMessageEffectChatWindowEnlargeLineHeight = require(ExpChat.Flags.FFlagExpChatMessageEffectChatWindowEnlargeLineHeight)
local FIntExpChatMessageEffectChatWindowEnlargePaddingPixels = require(ExpChat.Flags.FIntExpChatMessageEffectChatWindowEnlargePaddingPixels)
local EngineFeatureTextChatReportEmojiTelemetryEnabled = require(ExpChat.Flags.EngineFeatureTextChatReportEmojiTelemetryEnabled)
local FFlagDebugMessageProfiling = require(ExpChat.Flags.FFlagDebugMessageProfiling)
local u148 = game:DefineFastFlag("ExpChatTranslationToggleSpacingFix", false)
local getFFlagExpChatUseUpdatedMessageRendered = require(ExpChat.Flags.getFFlagExpChatUseUpdatedMessageRendered)
local shouldReportMessageRender = require(ExpChat.shouldReportMessageRender)
local u160 = require(ExpChat.Flags.getFIntExpChatMessageRenderUserThrottlePermyriad)()
local getFFlagExpChatExcludeFOMORenders = require(ExpChat.Flags.getFFlagExpChatExcludeFOMORenders)
local FFlagEnableInExpChatRewrite = require(ExpChat.Flags.FFlagEnableInExpChatRewrite)
local FStringInExpChatRewriteLabelKey = require(ExpChat.Flags.FStringInExpChatRewriteLabelKey)
local FStringInExpChatRewriteReasonKey = require(ExpChat.Flags.FStringInExpChatRewriteReasonKey)
local FFlagExpChatRewriteInline = require(ExpChat.Flags.FFlagExpChatRewriteInline)
local FFlagExpChatRewriteInlineIxpEnabled = require(ExpChat.Flags.FFlagExpChatRewriteInlineIxpEnabled)
local FFlagExpChatRewriteToggleAnalytics = require(ExpChat.Flags.FFlagExpChatRewriteToggleAnalytics)
local FStringExpChatRewriteInlineIxpLayer = require(ExpChat.Flags.FStringExpChatRewriteInlineIxpLayer)
local FIntExpChatWindowTransparencyRewriteInteractableThreshold = require(ExpChat.Flags.FIntExpChatWindowTransparencyRewriteInteractableThreshold)
local FFlagEnableInExpChatSummaryOnLua = require(ExpChat.Flags.FFlagEnableInExpChatSummaryOnLua)
local FFlagExpChatPolishSummaryMessageUI = require(ExpChat.Flags.FFlagExpChatPolishSummaryMessageUI)
local EngineFeatureExpChatGlobalChatEngineTelemetryEnabled = require(ExpChat.Flags.EngineFeatureExpChatGlobalChatEngineTelemetryEnabled)
local summaryMessageRichText = require(ExpChat.summaryMessageRichText)
local useCursor = UIBlox.App.SelectionCursor.useCursor
local Config = require(ExpChat.Config)
local Helpers = ExpChat.ChatWindow.Helpers
local getMessageSettings = require(Helpers.getMessageSettings)
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local duplicateInvisibleText = require(Helpers.duplicateInvisibleText)
local Flags_2 = ExpChat.Flags
local isExperienceChatUserProfileApiEnabled = require(Flags_2.isExperienceChatUserProfileApiEnabled)
local FIntExpChatVisibleARButtonPadding = require(Flags_2.FIntExpChatVisibleARButtonPadding)
local FIntExpChatDefaultARButtonPadding = require(Flags_2.FIntExpChatDefaultARButtonPadding)
local FFlagExpChatTopBannerForPresetChatAccess = require(Flags_2.FFlagExpChatTopBannerForPresetChatAccess)
local FFlagExpChatFixLocalUserVerifiedBadge = require(Flags_2.FFlagExpChatFixLocalUserVerifiedBadge)
local FFlagExpChatUnconditionalCombinedNameHook = require(Flags_2.FFlagExpChatUnconditionalCombinedNameHook)
local ExpChatShared = require(Parent_2.ExpChatShared)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local getPresetIconRichText = ExpChatShared.getPresetIconRichText
local useIsARButtonVisible = require(ExpChat.useIsARButtonVisible)
local isPresetMessage = ExpChatShared.isPresetMessage

function appendVerifiedBadge(a1) -- Line: 96; upvalues: Config (val); types: a1: string
    return string.gsub(a1, ":(%S-)$", Config.VERIFIED_EMOJI .. ":%1")
end

local function getNilName(a1) -- Line: 100
    return nil
end

local function u263(a1)
    -- Line: 104
    -- upvalues: getNilName (val), GetFFlagTextChatEnableUniverseChatTabs (val)
    -- upvalues: isExperienceChatUserProfileApiEnabled (val), UserProfileStore (val), SignalsReact (val)
    local getDisplayName = getNilName
    local getInExperienceCombinedName = getNilName
    local v1 = GetFFlagTextChatEnableUniverseChatTabs() and a1.textChannel == nil

    if not v1 and isExperienceChatUserProfileApiEnabled() and a1.userId then
        local v2 = tostring(a1.userId)
        local v3 = (UserProfileStore.get()).fetchNamesByUserIds({v2})(false).data[1]
        getDisplayName = v3.names.getDisplayName
        getInExperienceCombinedName = v3.names.getInExperienceCombinedName
    end

    return {
        displayName = SignalsReact.useSignalBinding(getDisplayName),
        inExperienceCombinedName = SignalsReact.useSignalBinding(getInExperienceCombinedName),
    }
end

function trim(a1) -- Line: 120
    if a1:match("^()%s*$") then
        return ""
    end

    return (a1:match("^%s*(.*%S)"))
end

function getMessageText(a1, a2, a3) -- Line: 124; types: a1: boolean?, a2: string?, a3: string?
    if a2 ~= nil and a2 ~= "" then
        if a1 then
            return a2 or ""
        end

        return a3 or ""
    end

    return a3 or ""
end

local function calculateTransparency(a1, a2) -- Line: 134
    return a1 + a2 * (1 - a1)
end

local function setTransparency(a1, a2) -- Line: 138
    return a2:map(function(a1_2) -- Line: 139; upvalues: a1 (val)
        if a1 == nil then
            return 1
        end

        return a1 + a1_2 * (1 - a1)
    end)
end

local function useARButtonRightPadding()
    -- Line: 144
    -- upvalues: FFlagExpChatPresetChatEnabled (val), FFlagExpChatTopBannerForPresetChatAccess (val)
    -- upvalues: useIsARButtonVisible (val), FIntExpChatVisibleARButtonPadding (val)
    -- upvalues: FIntExpChatDefaultARButtonPadding (val), GetChatStatusStore (val), SignalsReact (val)
    -- upvalues: showChatEnabledUI (val), isChatRegionLocked (val)
    if FFlagExpChatPresetChatEnabled and FFlagExpChatTopBannerForPresetChatAccess then
        if useIsARButtonVisible() then
            return FIntExpChatVisibleARButtonPadding
        end

        return FIntExpChatDefaultARButtonPadding
    end

    local v1 = showChatEnabledUI((SignalsReact.useSignalState((GetChatStatusStore(false)).getChatStatus)))

    if not isChatRegionLocked() and v1 then
        return FIntExpChatVisibleARButtonPadding
    end

    return FIntExpChatDefaultARButtonPadding
end

local function appendTrustedIndicator(a1, a2, a3, a4, a5)
    -- Line: 164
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

local u273 = DataHydration.TrustedConnections.TrustedConnectionsStore.get()

local function applyStyleToText(a1, a2, a3, a4)
    -- Line: 201
    -- upvalues: TextChatMessageChatActionType (val), summaryMessageRichText (val)
    -- types: a4: number?
    local v1 = a2 or ""

    if a3.chatActionType == TextChatMessageChatActionType.Summary then
        v1 = summaryMessageRichText.wrapInSummaryMutedStyle((summaryMessageRichText.getSummaryIconPrefix(a4)) .. " " .. v1, a1.Color.Content.Muted.Color3:ToHex(), a4)
    end

    return v1
end

local function u275(a1)
    -- Line: 214
    -- upvalues: FFlagDebugMessageProfiling (val), React (val), ExpChatPerfTracker (val), Localization (val)
    -- upvalues: FFlagExpChatGlobalTabDefault (val), FFlagExpChatRewriteInline (val)
    -- upvalues: FStringInExpChatRewriteLabelKey (val), Foundation (val), getMessageSettings (val)
    -- upvalues: isChatWindowEnlargeEnabled (val), getMessageEffects (val), applyChatWindowMessageEffects (val)
    -- upvalues: FFlagExpChatUnconditionalCombinedNameHook (val), u263 (val)
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), isExperienceChatUserProfileApiEnabled (val)
    -- upvalues: getFFlagExpChatExcludeFOMORenders (val), Signals (val), Players (val), u273 (val), SignalsReact (val)
    -- upvalues: EngineFeatureExpChatGlobalChatEngineTelemetryEnabled (val), FFlagExpChatUseChannelTabsStore (val)
    -- upvalues: useStore (val), getFFlagExpChatUseUpdatedMessageRendered (val), shouldSendHighFrequencyTelemetry (val)
    -- upvalues: u160 (val), FFlagExpChatReportHistoricalRenders (val), shouldReportMessageRender (val)
    -- upvalues: GetChannelTabsStore (val), EngineFeatureTextChatReportEmojiTelemetryEnabled (val)
    -- upvalues: getChatWindowMessageEffects (val), TextChatService (val), getChatWindowPrefixOffset (val)
    -- upvalues: FFlagExpChatMessageEffectChatWindowEnlargeLineHeight (val), getChatWindowMessageLineHeight (val)
    -- upvalues: appendTrustedIndicator (val), FFlagEnableInExpChatSummaryOnLua (val)
    -- upvalues: FFlagExpChatPolishSummaryMessageUI (val), TextChatMessageChatActionType (val)
    -- upvalues: summaryMessageRichText (val), FFlagExpChatPresetChatEnabled (val), isPresetMessage (val)
    -- upvalues: getPresetIconRichText (val), u148 (val), duplicateInvisibleText (val), useCursor (val)
    -- upvalues: FFlagExpChatMessageEffectChatWindowEnlargePadding (val), MessageEffect (val)
    -- upvalues: FIntExpChatMessageEffectChatWindowEnlargePaddingPixels (val), FFlagEnableInExpChatRewrite (val)
    -- upvalues: FFlagExpChatTopBannerForPresetChatAccess (val), useIsARButtonVisible (val)
    -- upvalues: FIntExpChatVisibleARButtonPadding (val), FIntExpChatDefaultARButtonPadding (val)
    -- upvalues: GetChatStatusStore (val), showChatEnabledUI (val), isChatRegionLocked (val)
    -- upvalues: FIntExpChatWindowTransparencyRewriteInteractableThreshold (val)
    local v1, v2, v3, v4, v5, v6

    if FFlagDebugMessageProfiling then
        debug.profilebegin("TranslatedTextMessage")
    end

    local u8 = a1.message.messageId or "UNKNOWN_MESSAGE_ID"
    local v7 = {u8}

    React.useEffect(
        function() -- Line: 219; upvalues: ExpChatPerfTracker (upval), u8 (val)
            ExpChatPerfTracker.finish(
                ExpChatPerfTracker.Events.MessageReceiveToWindowRenderInterval,
                {messageId = u8}
            )

            ExpChatPerfTracker.finish(
                ExpChatPerfTracker.Events.MessageSendToWindowRenderInterval,
                {messageId = u8}
            )
        end,
        v7
    )

    local isSpatialUIEnabled = a1.isSpatialUIEnabled
    local SpatialPanelTextSize = if not isSpatialUIEnabled then
        a1.chatWindowSettings.TextSize
    else
        a1.chatWindowSettings.SpatialPanelTextSize
    local u41 = Localization.useLocalization({
        trustedLabelText = "CoreScripts.TextChat.ChatWindow.TrustedLabel",
        hereLabel = if not FFlagExpChatGlobalTabDefault then nil else "CoreScripts.TextChat.ChannelTabs.Here",
        rewrittenLabelText = if not FFlagExpChatRewriteInline then nil else FStringInExpChatRewriteLabelKey,
        defaultRewrittenLabelText = if not FFlagExpChatRewriteInline then nil else "CoreScripts.TextChat.ChatWindow.RewrittenLabel",
    })
    local rewrittenLabelText = nil

    if FFlagExpChatRewriteInline then
        rewrittenLabelText = if not u41.rewrittenLabelText then
            u41.defaultRewrittenLabelText
        else
            if u41.rewrittenLabelText == "" then
                u41.defaultRewrittenLabelText
            else
                u41.rewrittenLabelText
    end

    local u52 = Foundation.Hooks.useTokens()
    local v8 = getMessageSettings(a1.message, a1.chatWindowSettings, if not FFlagExpChatGlobalTabDefault then nil else u41.hereLabel)
    local showTranslationButton = a1.showTranslationButton
    local useTranslation = v8.useTranslation
    local u90 = getMessageText(useTranslation, v8.translation, v8.text)
    local u85 = nil

    if isChatWindowEnlargeEnabled() then
        u85 = getMessageEffects(u90)
        u90 = applyChatWindowMessageEffects(u90, u85)
    end

    local u93 = v8.prefixText or ""
    local v9 = nil

    if FFlagExpChatUnconditionalCombinedNameHook then
        v9 = u263(a1.message)
    elseif not GetFFlagTextChatEnableUniverseChatTabs() then
        if isExperienceChatUserProfileApiEnabled() and a1.message.userId then
            if FFlagDebugMessageProfiling then
                debug.profilebegin("useCombinedName")
            end

            v9 = u263(a1.message)

            if FFlagDebugMessageProfiling then
                debug.profileend()
            end
        end
    elseif a1.message.textChannel == nil then
        v9 = nil
    elseif isExperienceChatUserProfileApiEnabled() and a1.message.userId then
        if FFlagDebugMessageProfiling then
            debug.profilebegin("useCombinedName")
        end

        v9 = u263(a1.message)

        if FFlagDebugMessageProfiling then
            debug.profileend()
        end
    end

    local userId = a1.message.userId

    if userId then
        userId = tostring(a1.message.userId)
    end

    local isHiddenMessage = if not getFFlagExpChatExcludeFOMORenders() then
        nil
    else
        a1.message.isHiddenMessage
    local v10 = {userId, isHiddenMessage}
    local v11 = SignalsReact.useSignalBinding(
        (React.useMemo(
            function()
                -- Line: 283
                -- upvalues: Signals (upval), userId (val), Players (upval), isHiddenMessage (val), u273 (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 284
                    -- upvalues: userId (upval), Players (upval), isHiddenMessage (upval), u273 (upval)
                    local v1 = userId and userId ~= ""
                    local LocalPlayer = Players.LocalPlayer
                        and Players.LocalPlayer.UserId
                            and tostring(Players.LocalPlayer.UserId)
                    local v2 = LocalPlayer and LocalPlayer == userId

                    if v1 and not v2 and not isHiddenMessage then
                        return (u273.getIsTrustedConnection(userId).data(a1))
                    end

                    return nil
                end)
            end,
            v10
        ))
    )
    local u156 = if not EngineFeatureExpChatGlobalChatEngineTelemetryEnabled then
        nil
    else
        if FFlagExpChatUseChannelTabsStore then nil else useStore()

    if getFFlagExpChatUseUpdatedMessageRendered() then
        React.useEffect(
            function()
                -- Line: 305
                -- upvalues: a1 (val), shouldSendHighFrequencyTelemetry (upval), u160 (upval)
                -- upvalues: getFFlagExpChatExcludeFOMORenders (upval), FFlagExpChatReportHistoricalRenders (upval)
                -- upvalues: shouldReportMessageRender (upval)
                -- upvalues: EngineFeatureExpChatGlobalChatEngineTelemetryEnabled (upval)
                -- upvalues: FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStore (upval), u156 (val)
                -- upvalues: EngineFeatureTextChatReportEmojiTelemetryEnabled (upval)
                -- upvalues: isChatWindowEnlargeEnabled (upval), getChatWindowMessageEffects (upval), u85 (ref)
                -- upvalues: TextChatService (upval)
                if a1.message.textChatMessageInstance and shouldSendHighFrequencyTelemetry(u160) then
                    if getFFlagExpChatExcludeFOMORenders() and a1.message.isHiddenMessage then
                        return
                    end

                    if if not FFlagExpChatReportHistoricalRenders then
                        not a1.message.isHistorical
                    else
                        shouldReportMessageRender(a1.message) then
                        if EngineFeatureExpChatGlobalChatEngineTelemetryEnabled then
                            local tabIndex = -1

                            if not FFlagExpChatUseChannelTabsStore then
                                local ChannelTabs = u156:getState().ChannelTabs
                                local selectedTabName = ChannelTabs and ChannelTabs.selectedTabName

                                if selectedTabName and ChannelTabs.allChannelTabs[selectedTabName] then
                                    tabIndex = ChannelTabs.allChannelTabs[selectedTabName].TabIndex
                                end
                            else
                                local v1 = GetChannelTabsStore(false)
                                local v2 = v1.getChannelTabsState(false)
                                local v3 = v1.getSelectedTabName(false)

                                if v3 and v2.allChannelTabs[v3] then
                                    tabIndex = v2.allChannelTabs[v3].tabIndex
                                end
                            end

                            if EngineFeatureTextChatReportEmojiTelemetryEnabled then
                                TextChatService:SendExpChatMessageClientRendered(
                                    a1.message.textChatMessageInstance,
                                    "chat_window",
                                    tabIndex,
                                    "",
                                    if not isChatWindowEnlargeEnabled() then
                                        {}
                                    else
                                        getChatWindowMessageEffects(u85)
                                )
                                return
                            end

                            TextChatService:SendExpChatMessageClientRendered(a1.message.textChatMessageInstance, "chat_window", tabIndex)

                            return
                        end

                        TextChatService:SendExpChatMessageClientRendered(a1.message.textChatMessageInstance, "chat_window")
                    end
                end
            end,
            {}
        )
    end

    local bodyTextProperties = v8.bodyTextProperties
    local prefixTextProperties = v8.prefixTextProperties
    local TextSize = if not isSpatialUIEnabled then bodyTextProperties.TextSize else SpatialPanelTextSize
    local v12 = TextSize - 2
    local v13 = nil

    if isChatWindowEnlargeEnabled() then
        v13 = UDim2.fromOffset(0, getChatWindowPrefixOffset(u85, prefixTextProperties.TextSize))
    end

    local v14 = nil

    if FFlagExpChatMessageEffectChatWindowEnlargeLineHeight and isChatWindowEnlargeEnabled() then
        v14 = getChatWindowMessageLineHeight(u85, TextSize, prefixTextProperties.TextSize)
    end

    local joinBindings = React.joinBindings
    local v15 = (React.joinBindings({
        (joinBindings(
            if v9 == nil then {} else {v9.displayName, v9.inExperienceCombinedName}
        )):map(function(a1_2) -- Line: 377; upvalues: u93 (val), a1 (val)
            local v1 = a1_2[1] or ""
            local v2 = a1_2[2] or ""
            local v3 = u93

            if 0 < (string.len(v1)) and 0 < (string.len(v2)) and v1 ~= v2 then
                v3 = string.gsub(v3, v1, v2)
            end

            if 0 < (string.len(u93)) and a1.isUserVerified then
                v3 = appendVerifiedBadge(v3)
            end

            return v3
        end),
        v11,
        a1.textTransparency,
    })):map(function(a1)
        -- Line: 398
        -- upvalues: u93 (val), appendTrustedIndicator (upval), u41 (val), prefixTextProperties (val), u52 (val)
        local v1 = a1[1] or ""
        local v2 = a1[2] or false
        local v3 = a1[3]

        if v3 == nil then
            v3 = 1
        end

        if string.len(u93) == 0 then
            return v1
        end

        if v2 then
            v1 = appendTrustedIndicator(v1, u41.trustedLabelText, v3, prefixTextProperties.TextSize, u52)
        end

        return v1
    end)
    local v16 = v15:map(function(a1) -- Line: 419; upvalues: u93 (val)
        if string.len(u93) == 0 then
            return a1
        end

        return trim(a1)
    end)
    local v17 = v15:map(function(a1_2)
        -- Line: 426
        -- upvalues: u90 (ref), FFlagEnableInExpChatSummaryOnLua (upval), FFlagExpChatPolishSummaryMessageUI (upval)
        -- upvalues: TextSize (val), u52 (val), a1 (val), TextChatMessageChatActionType (upval)
        -- upvalues: summaryMessageRichText (upval), FFlagExpChatPresetChatEnabled (upval), isPresetMessage (upval)
        -- upvalues: getPresetIconRichText (upval), u93 (val), showTranslationButton (val), u148 (upval)
        -- upvalues: duplicateInvisibleText (upval), prefixTextProperties (val)
        local v1 = u90

        if FFlagEnableInExpChatSummaryOnLua then
            local v2 = if not FFlagExpChatPolishSummaryMessageUI then nil else TextSize
            v1 = u90 or ""

            if a1.message.chatActionType == TextChatMessageChatActionType.Summary then
                v1 = summaryMessageRichText.wrapInSummaryMutedStyle((summaryMessageRichText.getSummaryIconPrefix(v2)) .. " " .. v1, u52.Color.Content.Muted.Color3:ToHex(), v2)
            end
        end

        if FFlagExpChatPresetChatEnabled and isPresetMessage(a1.message) then
            v1 = v1 .. (" %*"):format((getPresetIconRichText(TextSize)))
        end

        if string.len(u93) == 0 then
            if FFlagEnableInExpChatSummaryOnLua then
                return v1
            end

            return u90
        end

        if showTranslationButton then
            v1 = if not u148 then "   " .. v1 else "     " .. v1
        end

        return (duplicateInvisibleText(a1_2, prefixTextProperties.FontFace, prefixTextProperties.TextSize))
            .. " " .. v1
    end)

    if FFlagExpChatRewriteInline then
        v17 = (React.joinBindings({v17})):map(function(a1_2)
            -- Line: 451
            -- upvalues: a1 (val), Foundation (upval), prefixTextProperties (val), u52 (val), rewrittenLabelText (ref)
            local v1 = a1_2[1] or ""

            if not a1.wasRewritten then
                return v1
            end

            local ChevronLargeUp = if not a1.isRewriteMenuOpen then
                Foundation.Enums.IconName.ChevronLargeDown
            else
                Foundation.Enums.IconName.ChevronLargeUp

            return (("%* <font size='%*' color='#%*'>%*<font transparency='1'><stroke transparency='1'>_</stroke></font>%*</font>"):format(v1, prefixTextProperties.TextSize - 4, u52.Color.Content.Muted.Color3:ToHex(), ("(%*)"):format(rewrittenLabelText), (("<font weight='600' family='rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json'>%*</font>"):format(ChevronLargeUp))))
        end)
    end

    local v18 = useCursor()
    local v19 = nil

    if FFlagExpChatMessageEffectChatWindowEnlargePadding and isChatWindowEnlargeEnabled() then
        v19 = UDim.new(0, if not u85 then 0 else if not table.find(u85, MessageEffect.ChatWindowEnlarge) then 0 else FIntExpChatMessageEffectChatWindowEnlargePaddingPixels)
    end

    if not FFlagEnableInExpChatRewrite then
        local v20 = showChatEnabledUI((SignalsReact.useSignalState((GetChatStatusStore(false)).getChatStatus)))
        v1 = React.createElement(
            "UIPadding",
            {
                PaddingRight = UDim.new(0, if isChatRegionLocked() or not v20 then FIntExpChatDefaultARButtonPadding else FIntExpChatVisibleARButtonPadding),
                PaddingTop = v19,
                PaddingBottom = v19,
            }
        )
    else
        if not FFlagExpChatPresetChatEnabled or not FFlagExpChatTopBannerForPresetChatAccess then
            v3 = showChatEnabledUI((SignalsReact.useSignalState((GetChatStatusStore(false)).getChatStatus)))
            v2 = if isChatRegionLocked() or not v3 then
                FIntExpChatDefaultARButtonPadding
            else
                FIntExpChatVisibleARButtonPadding
        else
            v2 = if not useIsARButtonVisible() then
                FIntExpChatDefaultARButtonPadding
            else
                FIntExpChatVisibleARButtonPadding
        end

        v1 = React.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, v2), PaddingTop = v19, PaddingBottom = v19}
        )
    end

    v2 = nil

    if FFlagExpChatRewriteInline and a1.wasRewritten then
        v2 = if a1.chatWindowTransparencyBindable == nil then
            true
        else
            if typeof(a1.chatWindowTransparencyBindable) ~= "number" then
                a1.chatWindowTransparencyBindable:map(function(a1)
                    -- Line: 516
                    -- upvalues: FIntExpChatWindowTransparencyRewriteInteractableThreshold (upval)
                    return a1 < FIntExpChatWindowTransparencyRewriteInteractableThreshold
                end)
            else
                a1.chatWindowTransparencyBindable < FIntExpChatWindowTransparencyRewriteInteractableThreshold
    end

    local createElement_3 = React.createElement
    local v21 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.new(1, 0, 0, 0),
        LayoutOrder = a1.LayoutOrder,
    }
    v3 = {}
    v3.UIPadding = v1
    local createElement_4 = React.createElement
    local v22 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.new(1, 0, 0, 0),
    }
    local v23 = {}
    local v24 = false

    if 0 < (string.len(u93)) then
        local createElement_5 = React.createElement
        v4 = {
            BackgroundTransparency = 1,
            RichText = true,
            TextWrapped = true,
            AutomaticSize = Enum.AutomaticSize.XY,
            FontFace = prefixTextProperties.FontFace,
            LineHeight = v14,
            Position = v13,
            Text = v15,
            TextColor3 = prefixTextProperties.TextColor3,
            TextSize = prefixTextProperties.TextSize,
            TextStrokeColor3 = prefixTextProperties.TextStrokeColor3,
        }
        local TextStrokeTransparency = prefixTextProperties.TextStrokeTransparency
        v4.TextStrokeTransparency = a1.textTransparency:map(function(a1)
            -- Line: 139
            -- upvalues: TextStrokeTransparency (val)
            if TextStrokeTransparency == nil then
                return 1
            end

            return TextStrokeTransparency + a1 * (1 - TextStrokeTransparency)
        end)
        local textTransparency_2 = a1.textTransparency
        local u638 = 0
        v4.TextTransparency = textTransparency_2:map(function(a1) -- Line: 139; upvalues: u638 (val)
            if u638 == nil then
                return 1
            end

            return u638 + a1 * (1 - u638)
        end)
        v4.TextXAlignment = Enum.TextXAlignment.Left
        v4.TextYAlignment = Enum.TextYAlignment.Top
        v5 = {}
        v6 = false

        if prefixTextProperties.UIGradient ~= nil then
            v6 = React.createElement("UIGradient", prefixTextProperties.UIGradient)
        end

        v5.UIGradient = v6
        v24 = createElement_5("TextLabel", v4, v5)
    end

    v23.PrefixText = v24
    local createElement_6 = React.createElement
    local v25 = if not FFlagExpChatRewriteInline then
        "TextLabel"
    else
        if not a1.wasRewritten then "TextLabel" else "TextButton"
    v4 = {}
    v4.AutomaticSize = Enum.AutomaticSize.XY
    v4.BackgroundTransparency = 1
    v4.FontFace = bodyTextProperties.FontFace
    v4.LineHeight = v14
    v4.RichText = true
    v4.Size = UDim2.new(1, 0, 0, 0)
    v4.Text = v17
    v4.TextColor3 = bodyTextProperties.TextColor3
    v4.TextSize = TextSize
    v4.TextStrokeColor3 = bodyTextProperties.TextStrokeColor3
    local TextStrokeTransparency_2 = bodyTextProperties.TextStrokeTransparency
    v4.TextStrokeTransparency = a1.textTransparency:map(function(a1)
        -- Line: 139
        -- upvalues: TextStrokeTransparency_2 (val)
        if TextStrokeTransparency_2 == nil then
            return 1
        end

        return TextStrokeTransparency_2 + a1 * (1 - TextStrokeTransparency_2)
    end)
    local textTransparency_4 = a1.textTransparency
    local u747 = 0
    v4.TextTransparency = textTransparency_4:map(function(a1) -- Line: 139; upvalues: u747 (val)
        if u747 == nil then
            return 1
        end

        return u747 + a1 * (1 - u747)
    end)
    v4.TextWrapped = true
    v4.TextXAlignment = Enum.TextXAlignment.Left
    v4.TextYAlignment = Enum.TextYAlignment.Top
    local Activated = React.Event.Activated
    v4[Activated] = if not FFlagExpChatRewriteInline then
        nil
    else
        if not a1.wasRewritten then nil else a1.onTextBodyActivated
    v4.Interactable = v2
    v23.BodyText = createElement_6(v25, v4)

    if string.len(u93) == 0 then
        v24 = nil
    else
        local createElement_7 = React.createElement
        v4 = {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Position = v13,
            Size = UDim2.new(1, 0, 0, 0),
        }
        v5 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4),
                }
            ),
        }
        local createElement_9 = React.createElement
        local v26 = {
            AutomaticSize = Enum.AutomaticSize.XY,
            BackgroundTransparency = 1,
            FontFace = prefixTextProperties.FontFace,
            LineHeight = v14,
            RichText = true,
            SelectionImageObject = v18,
            Size = UDim2.new(0, 0, 0, 0),
            Text = v16,
            TextSize = prefixTextProperties.TextSize,
            TextStrokeTransparency = 1,
            TextTransparency = 1,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            LayoutOrder = 1,
        }

        v26[React.Event.Activated] = function() -- Line: 614; upvalues: a1 (val)
            a1.onTextMessageLabelButtonActivated(a1.message)
        end

        v5.TextButton = createElement_9("TextButton", v26)

        if not showTranslationButton then
            v6 = nil
        else
            local createElement_10 = React.createElement
            v26 = {
                BackgroundTransparency = 1,
                HoverImage = "rbxasset://textures/translateIconDark.png",
                Image = "rbxasset://textures/translateIcon.png",
            }
            local textTransparency_5 = a1.textTransparency
            local u920 = 0
            v26.ImageTransparency = textTransparency_5:map(function(a1) -- Line: 139; upvalues: u920 (val)
                if u920 == nil then
                    return 1
                end

                return u920 + a1 * (1 - u920)
            end)
            v26.LayoutOrder = 2
            v26.PressedImage = "rbxasset://textures/translateIconDark.png"
            v26.SelectionImageObject = v18
            v26.Size = UDim2.new(0, v12, 0, v12)

            v26[React.Event.Activated] = function() -- Line: 629; upvalues: a1 (val)
                a1.onToggle(not a1.message.useTranslation, a1.message.messageId)
            end

            v6 = createElement_10("ImageButton", v26)
        end

        v5.TranslationButton = v6
        v24 = createElement_7("Frame", v4, v5)
    end

    v23.TextMessageButton = v24
    v3.TextMessage = createElement_4("Frame", v22, v23)
    local v27 = createElement_3("Frame", v21, v3)

    if FFlagDebugMessageProfiling then
        debug.profileend()
    end

    return v27
end

local function TranslatedTextMessageWithToggle(a1)
    -- Line: 644
    -- upvalues: RoactRodux (val), GetMessagesStore (val), u275 (val)
    return RoactRodux.connect(
        function() -- Line: 645
        end,
        function(a1) -- Line: 645; upvalues: GetMessagesStore (upval)
            return {
                onToggle = function(a1, a2) -- Line: 647; upvalues: GetMessagesStore (upval); types: a1: boolean, a2: string
                    GetMessagesStore(false).toggleMessageTranslation(a1, a2)
                end,
            }
        end
    )(u275)
end

local function RewriteLabelWithButton(a1)
    -- Line: 655
    -- upvalues: Foundation (val), Localization (val), FStringInExpChatRewriteLabelKey (val), React (val)
    local v1 = Foundation.Hooks.useTokens()
    local v2 = Localization.useLocalization({
        defaultRewrittenLabelText = "CoreScripts.TextChat.ChatWindow.RewrittenLabel",
        rewrittenLabelText = FStringInExpChatRewriteLabelKey,
    })
    local rewrittenLabelText = if not v2.rewrittenLabelText then
        v2.defaultRewrittenLabelText
    else
        if v2.rewrittenLabelText == "" then
            v2.defaultRewrittenLabelText
        else
            v2.rewrittenLabelText
    local createElement = React.createElement
    local View = Foundation.View
    local v3 = {tag = "size-full-0 auto-y row align-y-center gap-xsmall", LayoutOrder = a1.LayoutOrder}
    local v4 = {}
    local createElement_2 = React.createElement
    local Text = Foundation.Text
    local v5 = {
        tag = "size-0-0 auto-xy text-caption-small text-align-x-left",
        LayoutOrder = 1,
        RichText = true,
        Text = "(" .. rewrittenLabelText .. ")",
    }
    local v6 = {Color3 = v1.Color.Content.Muted.Color3}
    local Transparency = v1.Color.Content.Muted.Transparency
    v6.Transparency = a1.textTransparency:map(function(a1) -- Line: 139; upvalues: Transparency (val)
        if Transparency == nil then
            return 1
        end

        return Transparency + a1 * (1 - Transparency)
    end)
    v5.textStyle = v6
    v6 = {Color = Color3.fromRGB(0, 0, 0)}
    local textTransparency_2 = a1.textTransparency
    local u58 = 0.5
    v6.Transparency = textTransparency_2:map(function(a1) -- Line: 139; upvalues: u58 (val)
        if u58 == nil then
            return 1
        end

        return u58 + a1 * (1 - u58)
    end)
    v6.Thickness = v1.Stroke.Thin
    v5.stroke = v6
    v4.Label = createElement_2(Text, v5)
    local createElement_3 = React.createElement
    local IconButton = Foundation.IconButton
    v5 = {isCircular = true, LayoutOrder = 2, size = Foundation.Enums.InputSize.XSmall}
    local ChevronLargeUp = if not a1.isRewriteMenuOpen then
        Foundation.Enums.IconName.ChevronLargeDown
    else
        Foundation.Enums.IconName.ChevronLargeUp
    v5.icon = ChevronLargeUp
    v5.variant = Foundation.Enums.ButtonVariant.Utility
    v5.Visible = a1.textTransparency:map(function(a1) -- Line: 693
        return a1 < 1
    end)
    v5.onActivated = a1.onActivated
    v4.IconButton = createElement_3(IconButton, v5)

    return createElement(View, v3, v4)
end

return React.memo(
    function(a1)
        -- Line: 701
        -- upvalues: getMessageSettings (val), FFlagEnableInExpChatRewrite (val), FFlagExpChatPresetChatEnabled (val)
        -- upvalues: FFlagExpChatTopBannerForPresetChatAccess (val), useIsARButtonVisible (val)
        -- upvalues: FIntExpChatVisibleARButtonPadding (val), FIntExpChatDefaultARButtonPadding (val)
        -- upvalues: GetChatStatusStore (val), SignalsReact (val), showChatEnabledUI (val), isChatRegionLocked (val)
        -- upvalues: Localization (val), FStringInExpChatRewriteReasonKey (val), Foundation (val), React (val)
        -- upvalues: FFlagExpChatRewriteToggleAnalytics (val), ExpChatShared (val)
        -- upvalues: FFlagExpChatRewriteInlineIxpEnabled (val), IXPService (val)
        -- upvalues: FStringExpChatRewriteInlineIxpLayer (val), FFlagExpChatRewriteInline (val), Dictionary (val)
        -- upvalues: TranslatedTextMessageWithToggle (val), u275 (val), RewriteLabelWithButton (val)
        local v1, v2, v3, v4
        local v5 = getMessageSettings(a1.message, a1.chatWindowSettings)
        local showTranslationButton = a1.showTranslationButton
        local v6 = nil
        local u70 = nil
        local v7 = nil
        local originalText = nil
        local u84 = false
        local wasRewritten = false
        local v8 = 0
        local rewrittenReasonLabelText = ""

        if FFlagEnableInExpChatRewrite then
            if not FFlagExpChatPresetChatEnabled or not FFlagExpChatTopBannerForPresetChatAccess then
                v4 = showChatEnabledUI((SignalsReact.useSignalState((GetChatStatusStore(false)).getChatStatus)))
                v1 = if isChatRegionLocked() or not v4 then
                    FIntExpChatDefaultARButtonPadding
                else
                    FIntExpChatVisibleARButtonPadding
            else
                v1 = if not useIsARButtonVisible() then
                    FIntExpChatDefaultARButtonPadding
                else
                    FIntExpChatVisibleARButtonPadding
            end

            v8 = math.max(v1 - FIntExpChatDefaultARButtonPadding, 0)
            local v9 = Localization.useLocalization({
                defaultRewrittenReasonLabelText = "CoreScripts.TextChat.ChatWindows.RewrittenReasonLabel",
                rewrittenReasonLabelText = FStringInExpChatRewriteReasonKey,
            })
            rewrittenReasonLabelText = if not v9.rewrittenReasonLabelText then
                v9.defaultRewrittenReasonLabelText
            else
                if v9.rewrittenReasonLabelText == "" then
                    v9.defaultRewrittenReasonLabelText
                else
                    v9.rewrittenReasonLabelText
            v6 = Foundation.Hooks.useTokens()
            v2, v3 = React.useState(false)
            u70 = v2
            local u71 = v3
            wasRewritten = v5.wasRewritten
            originalText = v5.originalText
            v2 = wasRewritten

            if v2 then
                v2 = false

                if originalText ~= nil then
                    v2 = originalText ~= ""
                end
            end

            u84 = v2
            local useCallback = React.useCallback
            local v10 = {u70, u84, a1.message.messageId}
            v7 = useCallback(
                function()
                    -- Line: 732
                    -- upvalues: FFlagExpChatRewriteToggleAnalytics (upval), ExpChatShared (upval), a1 (val), u70 (ref)
                    -- upvalues: u84 (ref), u71 (ref)
                    if FFlagExpChatRewriteToggleAnalytics then
                        ExpChatShared.Analytics:TelemetryLogEvent(
                            ExpChatShared.Analytics.RewriteDropdownToggledConfig,
                            {
                                messageId = a1.message.messageId,
                                isDropdownOpen = tostring(u70),
                                showOriginalText = tostring(u84),
                            },
                            ExpChatShared.Analytics.DefaultStandardizedFields
                        )
                    end

                    u71(function(a1) -- Line: 740
                        return not a1
                    end)
                end,
                v10
            )

            if FFlagExpChatRewriteInlineIxpEnabled then
                v10 = {wasRewritten}
                React.useEffect(
                    function()
                        -- Line: 746
                        -- upvalues: wasRewritten (ref), IXPService (upval), FStringExpChatRewriteInlineIxpLayer (upval)
                        if wasRewritten then
                            IXPService:LogFlagLinkedUserLayerExposure(FStringExpChatRewriteInlineIxpLayer)
                        end
                    end,
                    v10
                )
            end
        end

        v2 = a1

        if not FFlagExpChatRewriteInline then
            if FFlagEnableInExpChatRewrite and wasRewritten then
                v2 = Dictionary.join(
                    v2,
                    {LayoutOrder = 1}
                )
            end
        elseif wasRewritten then
            v2 = Dictionary.join(
                v2,
                {
                    LayoutOrder = 1,
                    isRewriteMenuOpen = u70,
                    wasRewritten = wasRewritten,
                    onTextBodyActivated = v7,
                }
            )
        elseif FFlagEnableInExpChatRewrite and wasRewritten then
            v2 = Dictionary.join(
                v2,
                {LayoutOrder = 1}
            )
        end

        v1 = if not showTranslationButton then
            React.createElement(u275, v2)
        else
            React.createElement(TranslatedTextMessageWithToggle, v2)

        if not FFlagEnableInExpChatRewrite or not wasRewritten then
            v3 = v1
        else
            local v11
            local createElement = React.createElement
            local View = Foundation.View
            v4 = {
                tag = ("size-full-0 auto-y align-y-top col%*"):format(if not FFlagExpChatRewriteInline then "" else " gap-xsmall"),
                LayoutOrder = a1.LayoutOrder,
            }
            local v12 = {
                UIPadding = if not u70 then
                    nil
                else
                    React.createElement(
                        "UIPadding",
                        {PaddingBottom = UDim.new(0, 4)}
                    ),
                TranslatedTextMessage = v1,
            }
            v12.RewriteLabelWithButton = if not wasRewritten or FFlagExpChatRewriteInline then
                nil
            else
                React.createElement(
                    RewriteLabelWithButton,
                    {
                        LayoutOrder = 2,
                        onActivated = v7,
                        isRewriteMenuOpen = u70,
                        transparencyValue = a1.transparencyValue,
                        textTransparency = a1.textTransparency,
                    }
                )

            if not u70 then
                v11 = nil
            else
                local v13, v14, v15
                local createElement_4 = React.createElement
                local View_2 = Foundation.View
                local v16 = {
                    tag = "align-x-left col radius-medium gap-xxsmall padding-small",
                    LayoutOrder = 3,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, -FIntExpChatDefaultARButtonPadding, 0, 0),
                }
                local v17 = {Color3 = v6.Color.Common.Scrim.Color3}
                local transparencyValue = a1.transparencyValue
                local u251 = 0.7
                v17.Transparency = transparencyValue:map(function(a1) -- Line: 139; upvalues: u251 (val)
                    if u251 == nil then
                        return 1
                    end

                    return u251 + a1 * (1 - u251)
                end)
                v16.backgroundStyle = v17
                v17 = {}

                if not u84 then
                    v13 = nil
                else
                    local createElement_5 = React.createElement
                    local Text = Foundation.Text
                    v14 = {
                        tag = "text-body-small text-align-x-left",
                        LayoutOrder = 1,
                        RichText = true,
                        TextWrapped = true,
                        Text = originalText,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        Size = UDim2.new(1, -v8, 0, 0),
                    }
                    v15 = {Color3 = v6.Color.Content.Muted.Color3}
                    local Transparency = v6.Color.Content.Muted.Transparency
                    v15.Transparency = a1.textTransparency:map(function(a1) -- Line: 139; upvalues: Transparency (val)
                        if Transparency == nil then
                            return 1
                        end

                        return Transparency + a1 * (1 - Transparency)
                    end)
                    v14.textStyle = v15
                    v15 = {Color = Color3.fromRGB(0, 0, 0)}
                    local textTransparency_2 = a1.textTransparency
                    local u320 = 0.5
                    v15.Transparency = textTransparency_2:map(function(a1) -- Line: 139; upvalues: u320 (val)
                        if u320 == nil then
                            return 1
                        end

                        return u320 + a1 * (1 - u320)
                    end)
                    v15.Thickness = v6.Stroke.Thin
                    v14.stroke = v15
                    v13 = createElement_5(Text, v14)
                end

                v17.OriginalText = v13
                v17.Divider = if not u84 then
                    nil
                else
                    React.createElement(
                        Foundation.Divider,
                        {
                            LayoutOrder = 2,
                            orientation = Foundation.Enums.Orientation.Horizontal,
                            Visible = a1.textTransparency:map(function(a1) -- Line: 834
                                return a1 < 1
                            end),
                            DividerVariant = Foundation.Enums.DividerVariant.Default,
                        }
                    )
                local createElement_7 = React.createElement
                local Text_2 = Foundation.Text
                v14 = {
                    tag = "text-body-small text-align-x-left",
                    LayoutOrder = 3,
                    RichText = true,
                    TextWrapped = true,
                    Text = rewrittenReasonLabelText,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, -v8, 0, 0),
                }
                v15 = {Color3 = v6.Color.Content.Default.Color3}
                local Transparency_2 = v6.Color.Content.Default.Transparency
                v15.Transparency = a1.textTransparency:map(function(a1) -- Line: 139; upvalues: Transparency_2 (val)
                    if Transparency_2 == nil then
                        return 1
                    end

                    return Transparency_2 + a1 * (1 - Transparency_2)
                end)
                v14.textStyle = v15
                v15 = {Color = Color3.fromRGB(0, 0, 0)}
                local textTransparency_4 = a1.textTransparency
                local u407 = 0.5
                v15.Transparency = textTransparency_4:map(function(a1) -- Line: 139; upvalues: u407 (val)
                    if u407 == nil then
                        return 1
                    end

                    return u407 + a1 * (1 - u407)
                end)
                v15.Thickness = v6.Stroke.Thin
                v14.stroke = v15
                v17.ReasoningText = createElement_7(Text_2, v14)
                v11 = createElement_4(View_2, v16, v17)
            end

            v12.DropdownMenu = v11
            v3 = createElement(View, v4, v12)
        end

        return v3
    end,
    function(a1, a2)
        -- Line: 874
        -- upvalues: FFlagExpChatFixLocalUserVerifiedBadge (val), FFlagEnableInExpChatRewrite (val)
        -- upvalues: FFlagExpChatRewriteInline (val), FFlagEnableInExpChatSummaryOnLua (val)
        -- upvalues: FFlagExpChatPresetChatEnabled (val), FFlagExpChatRenderHistoricalMessages (val)
        local v1 = false

        if a1.message.text == a2.message.text then
            v1 = false

            if a1.message.prefixText == a2.message.prefixText then
                v1 = false

                if a1.message.translation == a2.message.translation then
                    v1 = false

                    if a1.message.useTranslation == a2.message.useTranslation then
                        v1 = false

                        if a1.message.messageId == a2.message.messageId then
                            if not FFlagExpChatFixLocalUserVerifiedBadge then
                                v1 = true
                            else
                                v1 = false

                                if a1.message.userId == a2.message.userId then
                                    v1 = a1.isUserVerified == a2.isUserVerified
                                end
                            end

                            if v1 then
                                v1 = false

                                if a1.chatWindowSettings == a2.chatWindowSettings then
                                    if not FFlagEnableInExpChatRewrite then
                                        v1 = true
                                    else
                                        v1 = false

                                        if a1.message.wasRewritten == a2.message.wasRewritten then
                                            v1 = a1.message.originalText
                                                == a2.message.originalText
                                        end
                                    end

                                    if v1 then
                                        v1 = if not FFlagExpChatRewriteInline then
                                            true
                                        else
                                            a1.chatWindowTransparencyBindable
                                                == a2.chatWindowTransparencyBindable

                                        if v1 then
                                            v1 = if not FFlagEnableInExpChatSummaryOnLua then
                                                true
                                            else
                                                a1.message.chatActionType
                                                    == a2.message.chatActionType

                                            if v1 then
                                                v1 = if not FFlagExpChatPresetChatEnabled then
                                                    true
                                                else
                                                    a1.message.presetId == a2.message.presetId

                                                if v1 then
                                                    if FFlagExpChatRenderHistoricalMessages
                                                        and a2.message.isHistorical then
                                                        return a1.LayoutOrder == a2.LayoutOrder
                                                    end

                                                    v1 = true
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        return v1
    end
)