-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.BottomLockedScrollViewV3.useV2MessagePool
-- Decompile time: 48.25 ms

local TextChatService = game:GetService("TextChatService")
local Players = game:GetService("Players")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local UserProfiles = require(Parent.UserProfiles)
local VerifiedBadgeDisplayStore = UserProfiles.Stores.VerifiedBadgeDisplayStore
local SharedFlags = require(Parent.SharedFlags)
local ExpChatShared = require(Parent.ExpChatShared)

require(ExpChat.MessageEffects.MessageEffect)

local getMessageEffects = require(ExpChat.MessageEffects.getMessageEffects)
local FFlagEnableVerifiedBadgeStore = SharedFlags.FFlagEnableVerifiedBadgeStore
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local FFlagExpChatReportHistoricalRenders = SharedFlags.FFlagExpChatReportHistoricalRenders
local EngineFeatureTextChatReportEmojiTelemetryEnabled = require(ExpChat.Flags.EngineFeatureTextChatReportEmojiTelemetryEnabled)
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local UserProfileStore = UserProfiles.Stores.UserProfileStore
local getChatWindowMessageEffects = require(ExpChat.MessageEffects.getChatWindowMessageEffects)
local TranslatedTextMessageV2 = require(ExpChat.ChatWindow.UI.TranslatedTextMessageV2)
local shouldSendHighFrequencyTelemetry = require(ExpChat.shouldSendHighFrequencyTelemetry)
local isChatWindowEnlargeEnabled = require(ExpChat.isChatWindowEnlargeEnabled)
local Helpers = ExpChat.ChatWindow.Helpers
local getMessageSettings = require(Helpers.getMessageSettings)
local Localization = require(ExpChat.Localization)
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local getMessageText = require(Helpers.getMessageText)
local Flags = ExpChat.Flags
local getFFlagExpChatUseUpdatedMessageRendered = require(Flags.getFFlagExpChatUseUpdatedMessageRendered)
local shouldReportMessageRender = require(ExpChat.shouldReportMessageRender)
local u104 = require(Flags.getFIntExpChatMessageRenderUserThrottlePermyriad)()
local getFFlagExpChatExcludeFOMORenders = require(Flags.getFFlagExpChatExcludeFOMORenders)
local FFlagExpChatEnableFOMOUpsell = require(Flags.FFlagExpChatEnableFOMOUpsell)
local FFlagExpChatEnableCrossAgeChatActivity = require(Flags.FFlagExpChatEnableCrossAgeChatActivity)
local FFlagExpChatDynamicV2Pool = require(Flags.FFlagExpChatDynamicV2Pool)
local FFlagExpChatKeepV2PoolMounted = require(Flags.FFlagExpChatKeepV2PoolMounted)
local FFlagExpChatFixRateLimitedMessageRemoval = require(ExpChat.Flags.FFlagExpChatFixRateLimitedMessageRemoval)
local FFlagExpChatEvictFloodcheckedFromWindowOrder = require(ExpChat.Flags.FFlagExpChatEvictFloodcheckedFromWindowOrder)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatTopBannerForPresetChatAccess = require(Flags.FFlagExpChatTopBannerForPresetChatAccess)
local FFlagExpChatAddWindowSettingDependency = require(Flags.FFlagExpChatAddWindowSettingDependency)
local FFlagEnableInExpChatRewrite = require(Flags.FFlagEnableInExpChatRewrite)
local FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2 = require(Flags.FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2)
local FIntExpChatVisibleARButtonPadding = require(Flags.FIntExpChatVisibleARButtonPadding)
local FIntExpChatDefaultARButtonPadding = require(Flags.FIntExpChatDefaultARButtonPadding)
local EngineFeatureExpChatGlobalChatEngineTelemetryEnabled = require(Flags.EngineFeatureExpChatGlobalChatEngineTelemetryEnabled)
local TextChatMessageChatActionType = require(ExpChat.TextChatMessageChatActionType)
local RewriteDropdown = require(ExpChat.ChatWindow.UI.TranslatedTextMessageV2.RewriteDropdown)
local GetRewriteDropdownStore = require(ExpChat.Stores.GetRewriteDropdownStore)
local GetChatStatusStore = require(ExpChat.Stores.GetChatStatusStore)
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local isChatRegionLocked = require(ExpChat.isChatRegionLocked)
local showChatEnabledUI = require(ExpChat.showChatEnabledUI)
local getIsARButtonVisible = require(ExpChat.getIsARButtonVisible)
local u188 = DataHydration.TrustedConnections.TrustedConnectionsStore.get()
local u194 = game:DefineFastInt("ExpChatSlotBatchSize", 10)

local function createSlot(a1)
    -- Line: 78
    -- upvalues: React (val), TextChatMessageChatActionType (val), FFlagExpChatPresetChatEnabled (val)
    -- upvalues: isChatWindowEnlargeEnabled (val)
    -- types: a1: table
    local v1, v2
    local v3, v4 = React.createBinding("")
    local v5, v6 = React.createBinding("")
    local v7, v8 = React.createBinding(false)
    local v9, v10 = React.createBinding(0)
    local v11, v12 = React.createBinding(false)
    local v13, v14 = React.createBinding(a1)
    local v15, v16 = React.createBinding(a1)
    local v17, v18 = React.createBinding(false)
    local v19, v20 = React.createBinding(false)
    local v21, v22 = React.createBinding(false)
    local v23, v24 = React.createBinding(false)
    local v25 = React.createRef()
    local v26, v27 = React.createBinding(TextChatMessageChatActionType.Unknown)
    local v28 = nil
    local v29 = nil

    if FFlagExpChatPresetChatEnabled then
        v1, v2 = React.createBinding(false)
        v28 = v1
        v29 = v2
    end

    v1 = nil
    v2 = nil

    if isChatWindowEnlargeEnabled() then
        local v30, v31 = React.createBinding(nil)
        v1 = v30
        v2 = v31
    end

    v25.current = {}

    return {
        bodyText = v3,
        setBodyText = v4,
        prefixText = v5,
        setPrefixText = v6,
        shouldShowTranslation = v7,
        setShowTranslation = v8,
        layoutOrder = v9,
        setLayoutOrder = v10,
        visible = v11,
        setVisible = v12,
        bodyTextProperties = v13,
        setBodyTextProperties = v14,
        prefixTextProperties = v15,
        setPrefixTextProperties = v16,
        message = v25,
        isUserVerified = v17,
        setIsUserVerified = v18,
        isTrustedConnection = v19,
        setIsTrustedConnection = v20,
        wasRewritten = v21,
        setWasRewritten = v22,
        isRewriteWindowOpen = v23,
        setIsRewriteWindowOpen = v24,
        chatActionType = v26,
        setChatActionType = v27,
        isPresetMessage = if not FFlagExpChatPresetChatEnabled then nil else v28,
        setIsPresetMessage = if not FFlagExpChatPresetChatEnabled then nil else v29,
        effects = if not isChatWindowEnlargeEnabled() then nil else v1,
        setEffects = if not isChatWindowEnlargeEnabled() then nil else v2,
    }
end

local function resolvePrefixText(a1, a2, a3)
    -- Line: 135
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), UserProfileStore (val)
    -- types: a1: string, a2: table
    if GetFFlagTextChatEnableUniverseChatTabs() and a2.isUniverseChat then
        return a1
    end

    local userId = a2.userId

    if userId and tostring(userId) ~= "0" then
        local v1 = tostring(userId)
        local v2 = (UserProfileStore.get()).fetchNamesByUserIds({v1})(a3)
        local data = v2.data and v2.data[1]

        if data and data.names then
            local v3 = data.names.getDisplayName(a3)
            local v4 = data.names.getInExperienceCombinedName(a3)

            return if not (0 < (string.len(v3))) then
                a1
            else
                if not (0 < (string.len(v4))) then
                    a1
                else
                    if v3 == v4 then a1 else string.gsub(a1, v3, v4)
        end

        return a1
    end

    return a1
end

return function(a1)
    -- Line: 200
    -- upvalues: FFlagExpChatGlobalTabDefault (val), Localization (val), FFlagExpChatKeepV2PoolMounted (val)
    -- upvalues: EngineFeatureExpChatGlobalChatEngineTelemetryEnabled (val), FFlagExpChatUseChannelTabsStore (val)
    -- upvalues: useStore (val), GetChatStatusStore (val), SignalsReact (val), FFlagExpChatPresetChatEnabled (val)
    -- upvalues: FFlagExpChatTopBannerForPresetChatAccess (val), GetPresetChatStore (val), React (val)
    -- upvalues: getIsARButtonVisible (val), FIntExpChatVisibleARButtonPadding (val)
    -- upvalues: FIntExpChatDefaultARButtonPadding (val), isChatRegionLocked (val), showChatEnabledUI (val)
    -- upvalues: FFlagExpChatDynamicV2Pool (val), u194 (val), createSlot (val), Signals (val)
    -- upvalues: FFlagEnableInExpChatRewrite (val), GetRewriteDropdownStore (val), getMessageSettings (val)
    -- upvalues: getMessageText (val), resolvePrefixText (val), FFlagExpChatFixRateLimitedMessageRemoval (val)
    -- upvalues: isChatWindowEnlargeEnabled (val), getMessageEffects (val)
    -- upvalues: FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2 (val), TextChatMessageChatActionType (val)
    -- upvalues: FFlagEnableVerifiedBadgeStore (val), VerifiedBadgeDisplayStore (val)
    -- upvalues: FFlagExpChatEvictFloodcheckedFromWindowOrder (val), getFFlagExpChatUseUpdatedMessageRendered (val)
    -- upvalues: shouldSendHighFrequencyTelemetry (val), u104 (val), getFFlagExpChatExcludeFOMORenders (val)
    -- upvalues: FFlagExpChatReportHistoricalRenders (val), shouldReportMessageRender (val), GetChannelTabsStore (val)
    -- upvalues: EngineFeatureTextChatReportEmojiTelemetryEnabled (val), getChatWindowMessageEffects (val)
    -- upvalues: TextChatService (val), FFlagExpChatEnableFOMOUpsell (val), FFlagExpChatEnableCrossAgeChatActivity (val)
    -- upvalues: Players (val), u188 (val), FFlagExpChatAddWindowSettingDependency (val)
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), TranslatedTextMessageV2 (val), RewriteDropdown (val)
    -- types: a1: table
    local u118, u16, u61, v1, v2
    local hereLabel = if not FFlagExpChatGlobalTabDefault then
        nil
    else
        Localization.useLocalization({hereLabel = "CoreScripts.TextChat.ChannelTabs.Here"}).hereLabel
    local messagesStore = a1.messagesStore
    local enabled = a1.enabled
    local chatWindowSettings = a1.chatWindowSettings

    if not FFlagExpChatKeepV2PoolMounted then
        u16 = enabled
    else
        u16 = enabled

        if u16 then
            u16 = a1.visible ~= false
        end
    end

    local u22 = if not EngineFeatureExpChatGlobalChatEngineTelemetryEnabled then
        nil
    else
        if FFlagExpChatUseChannelTabsStore then nil else useStore()
    local v3 = SignalsReact.useSignalBinding((GetChatStatusStore(false)).getChatStatus)

    if not FFlagExpChatPresetChatEnabled or not FFlagExpChatTopBannerForPresetChatAccess then
        u61 = v3:map(function(a1)
            -- Line: 236
            -- upvalues: isChatRegionLocked (upval), showChatEnabledUI (upval)
            -- upvalues: FIntExpChatVisibleARButtonPadding (upval), FIntExpChatDefaultARButtonPadding (upval)
            return UDim.new(0, if isChatRegionLocked() or not showChatEnabledUI(a1) then FIntExpChatDefaultARButtonPadding else FIntExpChatVisibleARButtonPadding)
        end)
    else
        v1 = GetPresetChatStore(false)
        v2 = SignalsReact.useSignalBinding(v1.getIsEnabled)
        local v4 = SignalsReact.useSignalBinding(v1.getAccessLevel)
        u61 = (React.joinBindings({v3, v2, v4})):map(function(a1)
            -- Line: 228
            -- upvalues: getIsARButtonVisible (upval), FIntExpChatVisibleARButtonPadding (upval)
            -- upvalues: FIntExpChatDefaultARButtonPadding (upval)
            return UDim.new(0, if not (getIsARButtonVisible(a1[1], a1[2], a1[3])) then FIntExpChatDefaultARButtonPadding else FIntExpChatVisibleARButtonPadding)
        end)
    end

    v1 = 50

    if FFlagExpChatDynamicV2Pool and enabled then
        v1 = math.min(
            (math.ceil(
                #(if not a1.isChannelBarVisible or not a1.targetTextChannel then
                    messagesStore.getWindowMessagesInOrder(false) or {}
                else
                    (messagesStore.getWindowMessagesInOrderByTabId(false))[a1.targetTextChannel.Name]
                        or {})
                    / u194
            ))
                * u194,
            50
        )
    end

    v2, u118 = React.useState(v1)
    local u121 = if not FFlagExpChatDynamicV2Pool then 50 else v2
    local u125 = React.useRef(nil)

    if enabled and not u125.current then
        local v5 = {}

        for i = 1, u121 do
            v5[i] = (createSlot(chatWindowSettings))
        end

        u125.current = v5
    end

    if FFlagExpChatDynamicV2Pool and enabled and u125.current then
        for j = #u125.current + 1, u121 do
            u125.current[j] = (createSlot(chatWindowSettings))
        end
    end

    local u197 = React.useRef({})
    local u201 = React.useRef(0)
    local u207 = React.useRef(u121)
    u207.current = u121

    local function createSlotEffects(a1, a2, a3, a4, a5)
        -- Line: 286
        -- upvalues: Signals (upval), FFlagEnableInExpChatRewrite (upval), GetRewriteDropdownStore (upval)
        -- upvalues: getMessageSettings (upval), FFlagExpChatGlobalTabDefault (upval), hereLabel (val)
        -- upvalues: getMessageText (upval), resolvePrefixText (upval), FFlagExpChatFixRateLimitedMessageRemoval (upval)
        -- upvalues: FFlagExpChatPresetChatEnabled (upval), isChatWindowEnlargeEnabled (upval)
        -- upvalues: getMessageEffects (upval), FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2 (upval)
        -- upvalues: TextChatMessageChatActionType (upval), FFlagEnableVerifiedBadgeStore (upval)
        -- upvalues: VerifiedBadgeDisplayStore (upval), FFlagExpChatEvictFloodcheckedFromWindowOrder (upval)
        -- upvalues: getFFlagExpChatUseUpdatedMessageRendered (upval), shouldSendHighFrequencyTelemetry (upval)
        -- upvalues: u104 (upval), getFFlagExpChatExcludeFOMORenders (upval)
        -- upvalues: FFlagExpChatReportHistoricalRenders (upval), shouldReportMessageRender (upval)
        -- upvalues: EngineFeatureExpChatGlobalChatEngineTelemetryEnabled (upval)
        -- upvalues: FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStore (upval), u22 (val)
        -- upvalues: EngineFeatureTextChatReportEmojiTelemetryEnabled (upval), getChatWindowMessageEffects (upval)
        -- upvalues: TextChatService (upval), FFlagExpChatEnableFOMOUpsell (upval)
        -- upvalues: FFlagExpChatEnableCrossAgeChatActivity (upval), Players (upval), u188 (upval)
        -- types: a2: string, a4: table, a5: boolean
        local u7 = a3.registerMessageComponent(a2)
        local u10 = a3.getLayoutOrderSignal(a2)

        return {
            cleanupMsg = Signals.createEffect(function(a1_2)
                -- Line: 296
                -- upvalues: u7 (val), FFlagEnableInExpChatRewrite (upval), GetRewriteDropdownStore (upval), a3 (val)
                -- upvalues: getMessageSettings (upval), a4 (val), FFlagExpChatGlobalTabDefault (upval)
                -- upvalues: hereLabel (upval), a5 (val), getMessageText (upval), a1 (val), resolvePrefixText (upval)
                -- upvalues: FFlagExpChatFixRateLimitedMessageRemoval (upval), FFlagExpChatPresetChatEnabled (upval)
                -- upvalues: isChatWindowEnlargeEnabled (upval), getMessageEffects (upval)
                -- upvalues: FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2 (upval)
                -- upvalues: TextChatMessageChatActionType (upval), a2 (val), FFlagEnableVerifiedBadgeStore (upval)
                -- upvalues: VerifiedBadgeDisplayStore (upval), FFlagExpChatEvictFloodcheckedFromWindowOrder (upval)
                local v1 = u7(a1_2)
                local v2 = nil

                if FFlagEnableInExpChatRewrite then
                    v2 = (GetRewriteDropdownStore(false)).getOpenMessageId(a1_2)
                end

                if not v1 then
                    a1.setVisible(false)
                    a1.setIsUserVerified(false)

                    if FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2 then
                        a1.setChatActionType(TextChatMessageChatActionType.Unknown)
                    end

                    return
                end

                local v3 = a3.getMessage(v1)(a1_2)

                if not v3 then
                    if FFlagExpChatEvictFloodcheckedFromWindowOrder then
                        a1.setVisible(false)
                        return
                    end

                    return
                end

                local v4 = getMessageSettings(v3, a4, if not FFlagExpChatGlobalTabDefault then nil else hereLabel)
                local v5 = a5

                if v5 then
                    v5 = false

                    if v4.translation ~= nil then
                        v5 = v4.translation ~= ""
                    end
                end

                local useTranslation = v4.useTranslation
                local v6 = getMessageText(useTranslation, v4.translation, v4.text)
                local bodyTextProperties = v4.bodyTextProperties
                local prefixTextProperties = v4.prefixTextProperties

                a1.setBodyText(v6)
                a1.setPrefixText((resolvePrefixText(v4.prefixText or "", v3, a1_2)))
                a1.setShowTranslation(v5)
                a1.setVisible(if not FFlagExpChatFixRateLimitedMessageRemoval then true else v3.isVisibleInChatWindow)
                a1.setBodyTextProperties(bodyTextProperties)
                a1.setPrefixTextProperties(prefixTextProperties)

                a1.message.current = v3

                if FFlagExpChatPresetChatEnabled then
                    a1.setIsPresetMessage((v3.presetId or "") ~= "")
                end

                if isChatWindowEnlargeEnabled() then
                    a1.setEffects(getMessageEffects(v6))
                end

                if FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2 then
                    a1.setChatActionType(v3.chatActionType or TextChatMessageChatActionType.Unknown)
                end

                if FFlagEnableInExpChatRewrite then
                    a1.setWasRewritten(v4.wasRewritten or false)

                    if v2 ~= v1 then
                        a1.setIsRewriteWindowOpen(false)
                    else
                        (nil).setComponentId(a2)
                        a1.setIsRewriteWindowOpen(true)
                    end
                end

                if not FFlagEnableVerifiedBadgeStore then
                    a1.setIsUserVerified(false)
                    return
                end

                local v7 = tonumber(v3.userId)

                if v7 then
                    a1.setIsUserVerified((VerifiedBadgeDisplayStore.get()).isBadgeVisible(v7))
                    return
                end

                a1.setIsUserVerified(false)
            end),
            cleanupLayout = if not u10 then
                nil
            else
                Signals.createEffect(function(a1_2) -- Line: 375; upvalues: u10 (val), a1 (val)
                    a1.setLayoutOrder((u10(a1_2)))
                end),
            cleanupTelemetry = if not getFFlagExpChatUseUpdatedMessageRendered() then
                nil
            else
                Signals.createEffect(function(a1)
                    -- Line: 382
                    -- upvalues: u7 (val), a3 (val), shouldSendHighFrequencyTelemetry (upval), u104 (upval)
                    -- upvalues: getFFlagExpChatExcludeFOMORenders (upval), FFlagExpChatReportHistoricalRenders (upval)
                    -- upvalues: shouldReportMessageRender (upval)
                    -- upvalues: EngineFeatureExpChatGlobalChatEngineTelemetryEnabled (upval)
                    -- upvalues: FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStore (upval), u22 (upval)
                    -- upvalues: EngineFeatureTextChatReportEmojiTelemetryEnabled (upval)
                    -- upvalues: isChatWindowEnlargeEnabled (upval), getMessageSettings (upval), a4 (val)
                    -- upvalues: FFlagExpChatGlobalTabDefault (upval), hereLabel (upval), getMessageText (upval)
                    -- upvalues: getChatWindowMessageEffects (upval), getMessageEffects (upval), TextChatService (upval)
                    local v1 = u7(a1)

                    if v1 then
                        local v2 = a3.getMessage(v1)(false)

                        if v2 and v2.textChatMessageInstance and shouldSendHighFrequencyTelemetry(u104) then
                            if getFFlagExpChatExcludeFOMORenders() and v2.isHiddenMessage then
                                return
                            end

                            if if not FFlagExpChatReportHistoricalRenders then
                                not v2.isHistorical
                            else
                                shouldReportMessageRender(v2) then
                                if EngineFeatureExpChatGlobalChatEngineTelemetryEnabled then
                                    local v3, v4, v5
                                    local tabIndex = -1

                                    if not FFlagExpChatUseChannelTabsStore then
                                        local ChannelTabs = u22:getState().ChannelTabs
                                        local selectedTabName = ChannelTabs and ChannelTabs.selectedTabName

                                        if selectedTabName and ChannelTabs.allChannelTabs[selectedTabName] then
                                            tabIndex = ChannelTabs.allChannelTabs[selectedTabName].TabIndex
                                        end
                                    else
                                        v3 = GetChannelTabsStore(false)
                                        v4 = v3.getChannelTabsState(false)
                                        v5 = v3.getSelectedTabName(false)

                                        if v5 and v4.allChannelTabs[v5] then
                                            tabIndex = v4.allChannelTabs[v5].tabIndex
                                        end
                                    end

                                    if not EngineFeatureTextChatReportEmojiTelemetryEnabled then
                                        TextChatService:SendExpChatMessageClientRendered(v2.textChatMessageInstance, "chat_window", tabIndex)
                                        return
                                    end

                                    v3 = {}

                                    if isChatWindowEnlargeEnabled() then
                                        v4 = getMessageSettings(v2, a4, if not FFlagExpChatGlobalTabDefault then nil else hereLabel)
                                        v5 = getMessageText(v4.useTranslation, v4.translation, v4.text)
                                        v3 = getChatWindowMessageEffects(getMessageEffects(v5))
                                    end

                                    TextChatService:SendExpChatMessageClientRendered(v2.textChatMessageInstance, "chat_window", tabIndex, "", v3)

                                    return
                                end

                                TextChatService:SendExpChatMessageClientRendered(v2.textChatMessageInstance, "chat_window")
                            end
                        end
                    end
                end),
            cleanupTc = Signals.createEffect(function(a1_2)
                -- Line: 455
                -- upvalues: u7 (val), a3 (val), FFlagExpChatEnableFOMOUpsell (upval)
                -- upvalues: FFlagExpChatEnableCrossAgeChatActivity (upval), Players (upval), u188 (upval), a1 (val)
                local v1 = u7(a1_2)

                if v1 then
                    local v2 = a3.getMessage(v1)(false)

                    if v2 then
                        local userId = v2.userId
                        local isHiddenMessage = if FFlagExpChatEnableFOMOUpsell then
                            v2.isHiddenMessage
                        else
                            if not FFlagExpChatEnableCrossAgeChatActivity then nil else v2.isHiddenMessage
                        local LocalPlayer = Players.LocalPlayer
                            and Players.LocalPlayer.UserId
                                and tostring(Players.LocalPlayer.UserId)
                        local v3 = LocalPlayer and LocalPlayer == userId

                        a1.setIsTrustedConnection(if not (userId and userId ~= "") or v3 or isHiddenMessage then false else u188.getIsTrustedConnection(userId).data(a1_2))
                    end
                end
            end),
            componentId = a2,
        }
    end

    local v6 = {}

    if FFlagExpChatAddWindowSettingDependency then
        table.insert(v6, chatWindowSettings)
    end

    if FFlagExpChatKeepV2PoolMounted then
        table.insert(v6, u16)
    end

    React.useEffect(
        function()
            -- Line: 503
            -- upvalues: u16 (val), u121 (val), createSlotEffects (val), u125 (val), messagesStore (val)
            -- upvalues: chatWindowSettings (val), a1 (val), u197 (val), u201 (val)
            -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), FFlagEnableInExpChatRewrite (upval)
            -- upvalues: GetRewriteDropdownStore (upval)
            local selectedChannelName, v1

            if not u16 then
                return
            end

            for i = 1, u121 do
                v1 = createSlotEffects(u125.current[i], "msg-component-" .. i, messagesStore, chatWindowSettings, a1.showTranslationButton)
                table.insert(u197.current, v1)
            end

            u201.current = u121

            if not GetFFlagTextChatEnableUniverseChatTabs() then
                selectedChannelName = if not a1.isChannelBarVisible then
                    nil
                else
                    if not a1.targetTextChannel then nil else a1.targetTextChannel.Name
            else
                selectedChannelName = a1.selectedChannelName

                if messagesStore.getChannelTabsConfigurationEnabled(false) and a1.targetTextChannel then
                    selectedChannelName = a1.targetTextChannel.Name
                end
            end

            messagesStore.setActiveChannelFilter(selectedChannelName)
            messagesStore.repopulateMessageComponents()

            return function()
                -- Line: 537
                -- upvalues: u197 (upval), messagesStore (upval), u201 (upval), FFlagEnableInExpChatRewrite (upval)
                -- upvalues: GetRewriteDropdownStore (upval)
                for i, v in ipairs(u197.current) do
                    if v.cleanupMsg then
                        pcall(v.cleanupMsg)
                    end

                    if v.cleanupLayout then
                        pcall(v.cleanupLayout)
                    end

                    if v.cleanupTelemetry then
                        pcall(v.cleanupTelemetry)
                    end

                    if v.cleanupTc then
                        pcall(v.cleanupTc)
                    end

                    messagesStore.unregisterMessageComponent(v.componentId)
                end

                u197.current = {}
                u201.current = 0

                if FFlagEnableInExpChatRewrite then
                    GetRewriteDropdownStore(false).setComponentId(nil)
                end
            end
        end,
        v6
    )

    if FFlagExpChatDynamicV2Pool and enabled then
        local v7 = if not FFlagExpChatKeepV2PoolMounted then {u121} else {u121, u16}
        React.useEffect(
            function()
                -- Line: 564
                -- upvalues: FFlagExpChatKeepV2PoolMounted (upval), u16 (val), u201 (val), u121 (val)
                -- upvalues: createSlotEffects (val), u125 (val), messagesStore (val), chatWindowSettings (val)
                -- upvalues: a1 (val), u197 (val)
                if FFlagExpChatKeepV2PoolMounted and not u16 then
                    return
                end

                local current = u201.current

                if u121 <= current then
                    return
                end

                for i = current + 1, u121 do
                    table.insert(u197.current, (createSlotEffects(u125.current[i], "msg-component-" .. i, messagesStore, chatWindowSettings, a1.showTranslationButton)))
                end

                u201.current = u121
                messagesStore.repopulateMessageComponents()
            end,
            v7
        )

        v7 = if not FFlagExpChatKeepV2PoolMounted then {} else {u16}
        React.useEffect(
            function()
                -- Line: 593
                -- upvalues: FFlagExpChatKeepV2PoolMounted (upval), u16 (val), Signals (upval), messagesStore (val)
                -- upvalues: u194 (upval), u207 (val), u118 (val)
                if FFlagExpChatKeepV2PoolMounted and not u16 then
                    return
                end

                local u5 = Signals.createEffect(function(a1)
                    -- Line: 598
                    -- upvalues: messagesStore (upval), u194 (upval), u207 (upval), u118 (upval)
                    local v1 = messagesStore.getActiveChannelFilter(a1)
                    local v2 = math.min(
                        (math.ceil(
                            (#(if not v1 then
                                messagesStore.getWindowMessagesInOrder(a1) or {}
                            else
                                messagesStore.getWindowMessagesInOrderByTabId(a1)[v1] or {})
                                + 2)
                                / u194
                        ))
                            * u194,
                        50
                    )

                    if u207.current < v2 then
                        u118(v2)
                    end
                end)

                return function() -- Line: 615; upvalues: u5 (val)
                    if u5 then
                        pcall(u5)
                    end
                end
            end,
            v7
        )
    end

    local u363 = React.useRef(false)
    local useEffect_4 = React.useEffect
    local v8 = {}
    local targetTextChannel = a1.targetTextChannel
    local isChannelBarVisible = a1.isChannelBarVisible
    local selectedChannelName = if not GetFFlagTextChatEnableUniverseChatTabs() then
        nil
    else
        a1.selectedChannelName
    v8[1] = u16
    v8[2] = targetTextChannel
    v8[3] = isChannelBarVisible
    v8[4] = selectedChannelName

    useEffect_4(
        function()
            -- Line: 626
            -- upvalues: u16 (val), u363 (val), GetFFlagTextChatEnableUniverseChatTabs (upval), a1 (val)
            -- upvalues: messagesStore (val)
            local selectedChannelName

            if not u16 then
                u363.current = false
                return
            end

            if not u363.current then
                u363.current = true
                return
            end

            if not GetFFlagTextChatEnableUniverseChatTabs() then
                selectedChannelName = if not a1.isChannelBarVisible then
                    nil
                else
                    if not a1.targetTextChannel then nil else a1.targetTextChannel.Name
            else
                selectedChannelName = a1.selectedChannelName

                if messagesStore.getChannelTabsConfigurationEnabled(false) and a1.targetTextChannel then
                    selectedChannelName = a1.targetTextChannel.Name
                end
            end

            messagesStore.setActiveChannelFilter(selectedChannelName)
            messagesStore.repopulateMessageComponents()
        end,
        v8
    )

    local useMemo = React.useMemo
    v8 = if not FFlagExpChatKeepV2PoolMounted then
        {
            enabled,
            a1.textTransparency,
            a1.isSpatialUIEnabled,
            chatWindowSettings,
            a1.onTextMessageLabelButtonActivated,
            u121,
        }
    else
        {enabled, u121}

    return {
        children = useMemo(
            function()
                -- Line: 660
                -- upvalues: enabled (val), u121 (val), u125 (val), React (upval), TranslatedTextMessageV2 (upval)
                -- upvalues: a1 (val), chatWindowSettings (val), FFlagEnableInExpChatRewrite (upval)
                -- upvalues: FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2 (upval), u61 (ref)
                -- upvalues: FFlagExpChatPresetChatEnabled (upval), isChatWindowEnlargeEnabled (upval)
                -- upvalues: RewriteDropdown (upval)
                local createElement, v1, v2, v3

                if not enabled then
                    return nil
                end

                local v4 = {}

                for i = 1, u121 do
                    v1 = "msg-component-" .. i
                    v2 = u125.current[i]
                    createElement = React.createElement
                    v3 = {
                        originalBodyText = v2.bodyText,
                        originalPrefixText = v2.prefixText,
                        shouldShowTranslationToggle = v2.shouldShowTranslation,
                        bodyTextProperties = v2.bodyTextProperties,
                        prefixTextProperties = v2.prefixTextProperties,
                        layoutOrder = v2.layoutOrder,
                        visible = v2.visible,
                        textTransparency = a1.textTransparency,
                        isUserVerified = v2.isUserVerified,
                        userId = v2.userId,
                        useTranslation = v2.useTranslation,
                        messageId = v2.messageId,
                        isSpatialUIEnabled = a1.isSpatialUIEnabled,
                        chatWindowSettings = chatWindowSettings,
                        onTextMessageLabelButtonActivated = a1.onTextMessageLabelButtonActivated,
                        message = v2.message,
                        isTrustedConnection = v2.isTrustedConnection,
                        wasRewritten = if not FFlagEnableInExpChatRewrite then nil else v2.wasRewritten,
                        isRewriteWindowOpen = if not FFlagEnableInExpChatRewrite then nil else v2.isRewriteWindowOpen,
                        chatActionType = if not FFlagEnableInExpChatSummaryOnLuaForTranslatedMessageV2 then
                            nil
                        else
                            v2.chatActionType,
                        chatWindowTransparencyBindable = a1.chatWindowTransparencyBindable,
                        arButtonPadding = u61,
                        isPresetMessage = if not FFlagExpChatPresetChatEnabled then nil else v2.isPresetMessage,
                        effects = if not isChatWindowEnlargeEnabled() then nil else v2.effects,
                    }
                    v4[v1] = (createElement(TranslatedTextMessageV2, v3))
                end

                if FFlagEnableInExpChatRewrite then
                    v4["$rewrite-dropdown"] = React.createElement(
                        RewriteDropdown,
                        {textTransparency = a1.textTransparency, arButtonPadding = u61}
                    )
                end

                v4["$layout"] = React.createElement(
                    "UIListLayout",
                    {SortOrder = Enum.SortOrder.LayoutOrder}
                )

                return v4
            end,
            v8
        ),
    }
end