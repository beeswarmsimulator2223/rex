-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.PromptsHandler.PromptsHandler
-- Decompile time: 43.27 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local React = require(Parent.React)
local AppNavBar = require(Parent.AppNavBar)
local Foundation = require(Parent.Foundation)
local CentralOverlay = require(Parent.CentralOverlay)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local SignalsReact = require(Parent.SignalsReact)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SharedFlags = require(Parent.SharedFlags)
local FFlagPushNotificationsUpsellPassClientAttributesToPrompts = SharedFlags.FFlagPushNotificationsUpsellPassClientAttributesToPrompts
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local View = Foundation.View
local Logger = require(ServerTriggeredModals.Logger)
local reportPromptImpression = require(ServerTriggeredModals.reportPromptImpression)
local logPromptModalSkipped = require(ServerTriggeredModals.logPromptModalSkipped)
local sendModalImpressionEvent = require(Parent.ServerTriggeredModalImpressions).sendModalImpressionEvent
local fetchPrompts = require(ServerTriggeredModals.SduiV2.fetchPrompts)
local PromptsEntryPoint = require(ServerTriggeredModals.SduiV2.PromptsEntryPoint)
local PromptStyle = require(ServerTriggeredModals.SduiV2.PromptStyle)
local usePromptEntries = require(ServerTriggeredModals.SduiV2.usePromptEntries)
local useModalSignalStore = require(ServerTriggeredModals.SignalStores.useModalSignalStore)
local FFlagPromptsActionEventLogging = require(ServerTriggeredModals.Flags.FFlagPromptsActionEventLogging)
local FFlagPlusUpsellSheetHomePrompt = require(ServerTriggeredModals.Flags.FFlagPlusUpsellSheetHomePrompt)
local PlusUpsellSheetPrompt = if not FFlagPlusUpsellSheetHomePrompt then
    nil
else
    require(script.Parent.Parent.PlusUpsellSheetPrompt)
local getEntryPointSurfaceConfig = require(script.Parent.getEntryPointSurfaceConfig)
local getHomepagePromptsClientAttributes = require(script.Parent.Parent.getHomepagePromptsClientAttributes)
local CoachmarkRenderer = require(script.Parent.CoachmarkRenderer)
local SurfaceBanner = require(script.Parent.SurfaceBanner)
local FFlagSduiAllowNoConfigsBuilt = SharedFlags.FFlagSduiAllowNoConfigsBuilt
local FFlagPromptsImpressionUsesTitle = SharedFlags.FFlagPromptsImpressionUsesTitle
local FFlagPromptsHandlerCoachmarkEnabled = SharedFlags.FFlagPromptsHandlerCoachmarkEnabled
local FFlagEdpGameLeavePromptsHandlerEnabled = SharedFlags.FFlagEdpGameLeavePromptsHandlerEnabled
local FFlagEdpOpenPromptsHandlerEnabled = SharedFlags.FFlagEdpOpenPromptsHandlerEnabled
local FFlagNotificationStreamPromptsHandlerEnabled = SharedFlags.FFlagNotificationStreamPromptsHandlerEnabled
local FFlagSduiSystemBannerComponent = SharedFlags.FFlagSduiSystemBannerComponent
local FFlagSduiSurfaceBannerScrollAwaySticky = SharedFlags.FFlagSduiSurfaceBannerScrollAwaySticky
local FFlagSduiSurfaceBannerAlwaysMounted = SharedFlags.FFlagSduiSurfaceBannerAlwaysMounted
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagSduiDismissPromptAction = SharedFlags.FFlagSduiDismissPromptAction
local FFlagHomepagePromptsPaddingFix = SharedFlags.FFlagHomepagePromptsPaddingFix
local FFlagPromptsEdpOpenReplaceOnFetch = SharedFlags.FFlagPromptsEdpOpenReplaceOnFetch
local FFlagPromptsHandlerFetchOncePerSession = SharedFlags.FFlagPromptsHandlerFetchOncePerSession
local FIntPromptsHandlerSessionTimeoutMs = SharedFlags.FIntPromptsHandlerSessionTimeoutMs
local FFlagChatPushUpsellPromptsEnabled = SharedFlags.FFlagChatPushUpsellPromptsEnabled
local u139 = {}
local u140 = {}

local function parsePromptStyles(a1) -- Line: 101; types: a1: string
    local v1 = {}

    for i in string.gmatch(a1, "[^,%s]+") do
        table.insert(v1, i)
    end

    if #v1 == 0 then
        return nil
    end

    return v1
end

local function claimAppSessionRequest(a1, a2)
    -- Line: 114
    -- upvalues: FFlagChatPushUpsellPromptsEnabled (val), PromptsEntryPoint (val), LocalUserIdStore (val), u140 (val)
    -- types: a2: string
    if FFlagChatPushUpsellPromptsEnabled and a1 == PromptsEntryPoint.ChatLandingOpen then
        local v1 = LocalUserIdStore.getCurrentUserId(false)

        if u140[a2] == v1 then
            return false
        end

        u140[a2] = v1

        return true
    end

    return true
end

local function forwardsClientAttributes(a1)
    -- Line: 127
    -- upvalues: FFlagEdpGameLeavePromptsHandlerEnabled (val), FFlagEdpOpenPromptsHandlerEnabled (val)
    -- upvalues: FFlagChatPushUpsellPromptsEnabled (val), PromptsEntryPoint (val)
    if not FFlagEdpGameLeavePromptsHandlerEnabled and not FFlagEdpOpenPromptsHandlerEnabled then
        return FFlagChatPushUpsellPromptsEnabled and a1 == PromptsEntryPoint.ChatLandingOpen
    end

    return true
end

local function getHomepagePromptStyles(a1)
    -- Line: 134
    -- upvalues: PromptsEntryPoint (val), parsePromptStyles (val), SharedFlags (val)
    if a1 ~= PromptsEntryPoint.HomepageLaunch then
        return nil
    end

    return (parsePromptStyles(SharedFlags.FStringHomePromptsHandlerPromptStyles))
end

local v1 = React.memo(function(a1)
    -- Line: 154
    -- upvalues: FFlagNotificationStreamPromptsHandlerEnabled (val), PromptsEntryPoint (val), SharedFlags (val)
    -- upvalues: useDispatch (val), FFlagSduiDismissPromptAction (val), useStore (val), useModalSignalStore (val)
    -- upvalues: FFlagEdpGameLeavePromptsHandlerEnabled (val), FFlagEdpOpenPromptsHandlerEnabled (val)
    -- upvalues: FFlagPromptsEdpOpenReplaceOnFetch (val)
    -- upvalues: FFlagPushNotificationsUpsellPassClientAttributesToPrompts (val)
    -- upvalues: getHomepagePromptsClientAttributes (val), React (val), getEntryPointSurfaceConfig (val)
    -- upvalues: SignalsReact (val), FFlagChatPushUpsellPromptsEnabled (val), FFlagSduiAllowNoConfigsBuilt (val)
    -- upvalues: SduiLoadTimer (val), parsePromptStyles (val), FIntPromptsHandlerSessionTimeoutMs (val)
    -- upvalues: FFlagPromptsHandlerFetchOncePerSession (val), u139 (val), fetchPrompts (val), LocalUserIdStore (val)
    -- upvalues: u140 (val), usePromptEntries (val), PromptStyle (val), logPromptModalSkipped (val)
    -- upvalues: SetCentralOverlay (val), CentralOverlayType (val), FFlagPromptsImpressionUsesTitle (val)
    -- upvalues: FFlagPlusUpsellSheetHomePrompt (val), PlusUpsellSheetPrompt (val), reportPromptImpression (val)
    -- upvalues: Logger (val), sendModalImpressionEvent (val), FFlagPromptsHandlerCoachmarkEnabled (val)
    -- upvalues: FFlagSduiSurfaceBannerScrollAwaySticky (val), FFlagAppIaScrollAway (val), AppNavBar (val)
    -- upvalues: FFlagSduiSurfaceBannerAlwaysMounted (val), FFlagSduiSystemBannerComponent (val), SurfaceBanner (val)
    -- upvalues: SduiFeatureEntryPoint (val), FFlagPromptsActionEventLogging (val), FFlagHomepagePromptsPaddingFix (val)
    -- upvalues: View (val), CoachmarkRenderer (val)
    -- types: a1: table
    local identifier, identifier_2, v1, v2, v3, v4
    local entryPoint = a1.entryPoint
    local u6 = FFlagNotificationStreamPromptsHandlerEnabled

    if u6 then
        u6 = entryPoint == PromptsEntryPoint.NotificationStreamOpen
    end

    local promptStyle = a1.promptStyle
    local FFlagHomePromptsHandlerRestrictPromptStyles = SharedFlags.FFlagHomePromptsHandlerRestrictPromptStyles

    if FFlagHomePromptsHandlerRestrictPromptStyles then
        FFlagHomePromptsHandlerRestrictPromptStyles = SharedFlags.FFlagLuaAppEnableSduiHomePage
    end

    local u14 = useDispatch()
    local u18 = if not FFlagSduiDismissPromptAction then nil else useStore()
    local u20 = useModalSignalStore()
    local universeId = if FFlagEdpGameLeavePromptsHandlerEnabled then
        if a1.clientAttributes == nil then nil else a1.clientAttributes.universeId
    else
        if not FFlagEdpOpenPromptsHandlerEnabled then
            nil
        else
            if a1.clientAttributes == nil then nil else a1.clientAttributes.universeId
    local replaceOnFetch = if not FFlagPromptsEdpOpenReplaceOnFetch then nil else a1.replaceOnFetch
    local u49 = if not FFlagPushNotificationsUpsellPassClientAttributesToPrompts then
        nil
    else
        getHomepagePromptsClientAttributes.use(entryPoint, a1.clientAttributes)
    local u71 = React.useMemo(
        function()
            -- Line: 177
            -- upvalues: FFlagEdpGameLeavePromptsHandlerEnabled (upval), FFlagEdpOpenPromptsHandlerEnabled (upval)
            -- upvalues: getEntryPointSurfaceConfig (upval), entryPoint (val), universeId (val)
            if not FFlagEdpGameLeavePromptsHandlerEnabled and not FFlagEdpOpenPromptsHandlerEnabled then
                return getEntryPointSurfaceConfig(entryPoint)
            end

            return getEntryPointSurfaceConfig(entryPoint, universeId)
        end,
        if FFlagEdpGameLeavePromptsHandlerEnabled then
            {entryPoint, universeId}
        else
            if not FFlagEdpOpenPromptsHandlerEnabled then {entryPoint} else {entryPoint, universeId}
    )
    local u85 = SignalsReact.useSignalState(u20.getHasShownGetter(entryPoint))
    local u91 = SignalsReact.useSignalState(u20.getMetadataGetter(entryPoint))
    local useMemo_2 = React.useMemo
    local v5 = {entryPoint, u49, a1.clientAttributes, u6}
    local u116 = useMemo_2(
        function()
            -- Line: 198
            -- upvalues: u6 (val), a1 (val), FFlagPushNotificationsUpsellPassClientAttributesToPrompts (upval)
            -- upvalues: entryPoint (val), PromptsEntryPoint (upval), FFlagEdpGameLeavePromptsHandlerEnabled (upval)
            -- upvalues: FFlagEdpOpenPromptsHandlerEnabled (upval), u49 (val), FFlagChatPushUpsellPromptsEnabled (upval)
            -- upvalues: getHomepagePromptsClientAttributes (upval)
            if u6 then
                return a1.clientAttributes
            end

            if FFlagPushNotificationsUpsellPassClientAttributesToPrompts
                and entryPoint == PromptsEntryPoint.HomepageLaunch then
                if not FFlagEdpGameLeavePromptsHandlerEnabled and not FFlagEdpOpenPromptsHandlerEnabled then
                    return u49
                end

                if a1.clientAttributes == nil then
                    return u49
                end
            end

            if (if FFlagEdpGameLeavePromptsHandlerEnabled then
                    true
                else
                    if not FFlagEdpOpenPromptsHandlerEnabled then
                        FFlagChatPushUpsellPromptsEnabled
                            and entryPoint == PromptsEntryPoint.ChatLandingOpen
                    else
                        true)
                and a1.clientAttributes ~= nil then
                return a1.clientAttributes
            end

            if entryPoint == PromptsEntryPoint.HomepageLaunch then
                return getHomepagePromptsClientAttributes.get()
            end

            return nil
        end,
        v5
    )
    local v6 = {
        entryPoint,
        u71,
        u116,
        FFlagHomePromptsHandlerRestrictPromptStyles,
        if not FFlagPromptsEdpOpenReplaceOnFetch then nil else replaceOnFetch,
    }
    local u149 = React.useMemo(
        function()
            -- Line: 228
            -- upvalues: entryPoint (val), u71 (val), FFlagSduiAllowNoConfigsBuilt (upval), SduiLoadTimer (upval)
            -- upvalues: u116 (val), FFlagPromptsEdpOpenReplaceOnFetch (upval), replaceOnFetch (val)
            -- upvalues: FFlagHomePromptsHandlerRestrictPromptStyles (val), PromptsEntryPoint (upval)
            -- upvalues: parsePromptStyles (upval), SharedFlags (upval)
            return {
                clearOnEmptyResponse = true,
                entryPoint = entryPoint,
                surfaceKey = u71.surfaceKey,
                configKey = u71.configKey,
                allowNoConfigsBuilt = if not FFlagSduiAllowNoConfigsBuilt then nil else true,
                loadTimer = SduiLoadTimer.createLoadTimer(u71.configKey),
                clientAttributes = u116,
                replaceOnFetch = if not FFlagPromptsEdpOpenReplaceOnFetch then nil else replaceOnFetch,
                promptStyles = if not FFlagHomePromptsHandlerRestrictPromptStyles then
                    nil
                else
                    if entryPoint == PromptsEntryPoint.HomepageLaunch then
                        parsePromptStyles(SharedFlags.FStringHomePromptsHandlerPromptStyles)
                    else
                        nil,
            }
        end,
        v6
    )
    local u157 = React.useRef(os.clock() + FIntPromptsHandlerSessionTimeoutMs / 1000)

    if not FFlagPushNotificationsUpsellPassClientAttributesToPrompts then
        local useEffect_2 = React.useEffect

        local function v7()
            -- Line: 319
            -- upvalues: entryPoint (val), u149 (val), FFlagChatPushUpsellPromptsEnabled (upval)
            -- upvalues: PromptsEntryPoint (upval), LocalUserIdStore (upval), u140 (upval)
            -- upvalues: FFlagEdpOpenPromptsHandlerEnabled (upval), u6 (val), fetchPrompts (upval)
            local v1
            local configKey = u149.configKey

            if not FFlagChatPushUpsellPromptsEnabled then
                v1 = true
            elseif entryPoint == PromptsEntryPoint.ChatLandingOpen then
                local v2 = LocalUserIdStore.getCurrentUserId(false)

                if u140[configKey] ~= v2 then
                    u140[configKey] = v2
                    v1 = true
                else
                    v1 = false
                end
            else
                v1 = true
            end

            if not v1 then
                return
            end

            v1 = if not FFlagEdpOpenPromptsHandlerEnabled then
                nil
            else
                entryPoint == PromptsEntryPoint.ExperienceDetailsPageOpen

            if u6 then
                fetchPrompts(u149, true)
                return
            end

            if FFlagEdpOpenPromptsHandlerEnabled and v1 then
                fetchPrompts(u149, true)
                return
            end

            fetchPrompts(u149)
        end

        v1 = {
            u149,
            if FFlagEdpOpenPromptsHandlerEnabled then
                entryPoint
            else
                if not FFlagChatPushUpsellPromptsEnabled then nil else entryPoint,
        }
        v1[3] = u6

        useEffect_2(v7, v1)
    else
        local useEffect = React.useEffect
        v1 = {entryPoint, u149, a1.clientAttributes, u116, u6}

        useEffect(
            function()
                -- Line: 254
                -- upvalues: entryPoint (val), PromptsEntryPoint (upval), FFlagEdpGameLeavePromptsHandlerEnabled (upval)
                -- upvalues: FFlagEdpOpenPromptsHandlerEnabled (upval), a1 (val)
                -- upvalues: getHomepagePromptsClientAttributes (upval), u116 (val)
                -- upvalues: FFlagPromptsHandlerFetchOncePerSession (upval), u149 (val), u139 (upval), u157 (val)
                -- upvalues: fetchPrompts (upval), FFlagChatPushUpsellPromptsEnabled (upval), LocalUserIdStore (upval)
                -- upvalues: u140 (upval), u6 (val)
                local configKey, configKey_2, u42, v1, v2, v3
                local v4 = false

                if entryPoint == PromptsEntryPoint.HomepageLaunch then
                    v4 = not (if FFlagEdpGameLeavePromptsHandlerEnabled then
                        a1.clientAttributes ~= nil
                    else
                        FFlagEdpOpenPromptsHandlerEnabled and a1.clientAttributes ~= nil)
                end

                local sessionClientAttribute = if not v4 then
                    nil
                else
                    getHomepagePromptsClientAttributes.sessionClientAttribute

                if v4 and u116 == nil then
                    if FFlagPromptsHandlerFetchOncePerSession and sessionClientAttribute ~= nil then
                        if FFlagPromptsHandlerFetchOncePerSession and sessionClientAttribute ~= nil then
                            configKey = u149.configKey

                            if (if not u116 then nil else u116[sessionClientAttribute]) == nil then
                                if u139[configKey] ~= nil then
                                    return
                                end

                                u42 = task.delay(
                                    math.max(0, u157.current - (os.clock())),
                                    function()
                                        -- Line: 279
                                        -- upvalues: u139 (upval), configKey (val), fetchPrompts (upval), u149 (upval)
                                        if u139[configKey] == nil then
                                            u139[configKey] = false
                                            fetchPrompts(u149, true)
                                        end
                                    end
                                )

                                return function() -- Line: 285; upvalues: u42 (val)
                                    task.cancel(u42)
                                end
                            end

                            if u139[configKey] == false then
                                u139[configKey] = v2
                                return
                            end

                            if u139[configKey] == v2 then
                                return
                            end

                            u139[configKey] = v2
                            fetchPrompts(u149, true)

                            return
                        end

                        configKey_2 = u149.configKey

                        if not FFlagChatPushUpsellPromptsEnabled then
                            v1 = true
                        elseif entryPoint == PromptsEntryPoint.ChatLandingOpen then
                            v3 = LocalUserIdStore.getCurrentUserId(false)

                            if u140[configKey_2] ~= v3 then
                                u140[configKey_2] = v3
                                v1 = true
                            else
                                v1 = false
                            end
                        else
                            v1 = true
                        end

                        if not v1 then
                            return
                        end

                        v1 = if not FFlagEdpOpenPromptsHandlerEnabled then
                            nil
                        else
                            v4 or entryPoint == PromptsEntryPoint.ExperienceDetailsPageOpen

                        if u6 then
                            fetchPrompts(u149, true)
                            return
                        end

                        if not FFlagEdpOpenPromptsHandlerEnabled and v4 then
                            fetchPrompts(u149, true)
                            return
                        end

                        if FFlagEdpOpenPromptsHandlerEnabled and v1 then
                            fetchPrompts(u149, true)
                            return
                        end

                        fetchPrompts(u149)

                        return
                    end

                    return
                end

                if FFlagPromptsHandlerFetchOncePerSession and sessionClientAttribute ~= nil then
                    configKey = u149.configKey

                    if (if not u116 then nil else u116[sessionClientAttribute]) == nil then
                        if u139[configKey] ~= nil then
                            return
                        end

                        u42 = task.delay(
                            math.max(0, u157.current - (os.clock())),
                            function()
                                -- Line: 279
                                -- upvalues: u139 (upval), configKey (val), fetchPrompts (upval), u149 (upval)
                                if u139[configKey] == nil then
                                    u139[configKey] = false
                                    fetchPrompts(u149, true)
                                end
                            end
                        )

                        return function() -- Line: 285; upvalues: u42 (val)
                            task.cancel(u42)
                        end
                    end

                    if u139[configKey] == false then
                        u139[configKey] = v2
                        return
                    end

                    if u139[configKey] == v2 then
                        return
                    end

                    u139[configKey] = v2
                    fetchPrompts(u149, true)

                    return
                end

                configKey_2 = u149.configKey

                if not FFlagChatPushUpsellPromptsEnabled then
                    v1 = true
                elseif entryPoint == PromptsEntryPoint.ChatLandingOpen then
                    v3 = LocalUserIdStore.getCurrentUserId(false)

                    if u140[configKey_2] ~= v3 then
                        u140[configKey_2] = v3
                        v1 = true
                    else
                        v1 = false
                    end
                else
                    v1 = true
                end

                if not v1 then
                    return
                end

                v1 = if not FFlagEdpOpenPromptsHandlerEnabled then
                    nil
                else
                    v4 or entryPoint == PromptsEntryPoint.ExperienceDetailsPageOpen

                if u6 then
                    fetchPrompts(u149, true)
                    return
                end

                if not FFlagEdpOpenPromptsHandlerEnabled and v4 then
                    fetchPrompts(u149, true)
                    return
                end

                if FFlagEdpOpenPromptsHandlerEnabled and v1 then
                    fetchPrompts(u149, true)
                    return
                end

                fetchPrompts(u149)
            end,
            v1
        )
    end

    local u204 = usePromptEntries(u71.configKey, PromptStyle.Modal)
    local u205 = u204[1]
    local u211 = if not FFlagSduiDismissPromptAction then nil else React.useRef(nil)
    local u217 = if not FFlagSduiDismissPromptAction then nil else React.useRef(nil)
    local v8 = {u85, u91, u14, u20, u205, u71, entryPoint, u204}

    React.useEffect(
        function()
            -- Line: 359
            -- upvalues: u85 (val), logPromptModalSkipped (upval), entryPoint (val), u204 (val), u91 (val), u205 (val)
            -- upvalues: u20 (val), u14 (val), SetCentralOverlay (upval), CentralOverlayType (upval), u71 (val)
            -- upvalues: FFlagPromptsImpressionUsesTitle (upval), FFlagSduiDismissPromptAction (upval), u211 (val)
            -- upvalues: u217 (val)
            if u85 then
                logPromptModalSkipped.logAll(logPromptModalSkipped.Reason.AlreadyShown, entryPoint, u204)
                return
            end

            if u91 then
                logPromptModalSkipped.logAll(logPromptModalSkipped.Reason.LegacyMetadata, entryPoint, u204)
                return
            end

            if u205 ~= nil
                and u205.config ~= nil
                and u205.identifier ~= nil
                and u205.robloxComponentType ~= nil
                and u205.title ~= nil then
                u20.setHasShown(entryPoint, true)
                logPromptModalSkipped.markShown(entryPoint, u205)

                local SduiPromptModal = CentralOverlayType.SduiPromptModal
                local v1 = {
                    configKey = u71.configKey,
                    appPage = u71.appPage,
                    modalId = u205.identifier,
                }
                local title = if not FFlagPromptsImpressionUsesTitle then
                    u205.robloxComponentType
                else
                    u205.title
                v1.modalType = title

                u14(SetCentralOverlay(SduiPromptModal, v1))

                if FFlagSduiDismissPromptAction then
                    u211.current = u205.title
                    u217.current = u205.identifier
                end

                return
            end

            if u205 ~= nil then
                logPromptModalSkipped.log(logPromptModalSkipped.Reason.IncompleteEntry, entryPoint, u205)
            end
        end,
        v8
    )

    if FFlagSduiDismissPromptAction then
        v8 = {u204, u14, u18}
        React.useEffect(
            function()
                -- Line: 418
                -- upvalues: u211 (val), u204 (val), u217 (val), u18 (val), CentralOverlayType (upval), u14 (val)
                -- upvalues: SetCentralOverlay (upval)
                local current = u211.current

                if current == nil then
                    return
                end

                for i, j in u204 do
                    if j.title == current then
                        return
                    end
                end

                local current_2 = u217.current
                u211.current = nil
                u217.current = nil
                local CentralOverlay = u18:getState().CentralOverlay

                if CentralOverlay ~= nil
                    and CentralOverlay.OverlayType == CentralOverlayType.SduiPromptModal
                    and CentralOverlay.Arguments ~= nil
                    and CentralOverlay.Arguments.modalId == current_2 then
                    u14(SetCentralOverlay())
                end
            end,
            v8
        )
    end

    if FFlagPlusUpsellSheetHomePrompt then
        PlusUpsellSheetPrompt.usePlusUpsellSheetPrompt({entryPoint = entryPoint, hasShownKey = entryPoint, modalSignalStore = u20})
    end

    local v9 = promptStyle == PromptStyle.SurfaceBanner
    local v10 = usePromptEntries(u71.configKey, PromptStyle.SurfaceBanner)
    v8 = if not v9 then nil else v10[1]

    if not v8 then
        identifier = nil
    else
        identifier = v8.identifier

        if not identifier then
            identifier = nil
        end
    end

    local title = if not v8 then
        nil
    else
        if not FFlagPromptsImpressionUsesTitle then v8.robloxComponentType else v8.title
    local v11 = promptStyle == PromptStyle.InlineBanner
    local v12 = usePromptEntries(u71.configKey, PromptStyle.InlineBanner)
    local v13 = if not v11 then nil else v12[1]

    if not v13 then
        identifier_2 = nil
    else
        identifier_2 = v13.identifier

        if not identifier_2 then
            identifier_2 = nil
        end
    end

    local title_2 = if not v13 then
        nil
    else
        if not FFlagPromptsImpressionUsesTitle then v13.robloxComponentType else v13.title
    local v14 = {identifier, title}

    React.useEffect(
        function()
            -- Line: 477
            -- upvalues: identifier (val), title (val), reportPromptImpression (upval), Logger (upval)
            -- upvalues: sendModalImpressionEvent (upval)
            if identifier and title then
                (reportPromptImpression(title, identifier)):catch(function() -- Line: 479; upvalues: Logger (upval)
                    Logger:warning("Failed to report prompt impression")
                end)

                sendModalImpressionEvent(identifier, title)
            end
        end,
        v14
    )

    v14 = {identifier_2, title_2}
    React.useEffect(
        function()
            -- Line: 486
            -- upvalues: identifier_2 (val), title_2 (val), reportPromptImpression (upval), Logger (upval)
            -- upvalues: sendModalImpressionEvent (upval)
            if identifier_2 and title_2 then
                (reportPromptImpression(title_2, identifier_2)):catch(function()
                    -- Line: 488
                    -- upvalues: Logger (upval)
                    Logger:warning("Failed to report prompt impression")
                end)

                sendModalImpressionEvent(identifier_2, title_2)
            end
        end,
        v14
    )

    local v15 = false

    if FFlagPromptsHandlerCoachmarkEnabled then
        for i, j in (usePromptEntries(u71.configKey, PromptStyle.Coachmark)) do
            if j.config and j.identifier and j.title then
                v15 = true
                break
            end
        end
    end

    local v16 = FFlagSduiSurfaceBannerScrollAwaySticky
        and FFlagAppIaScrollAway and AppNavBar.getScrollAwayEnabled()
    v14 = true

    if v8 == nil then
        v14 = FFlagSduiSurfaceBannerAlwaysMounted
    end

    local surfaceBannerContent = nil

    if not v9 then
        if v11 then
            if not v13 then
                surfaceBannerContent = a1.inlineBannerFallback
            else
                local createElement_7 = React.createElement
                v3 = {
                    shouldDisplayLoading = false,
                    shouldDisplayError = false,
                    configKey = u71.configKey,
                    identifier = v13.identifier,
                    appPage = u71.appPage,
                }
                v3.additionalAnalyticsData = if not FFlagPromptsActionEventLogging then
                    nil
                else
                    {
                        promptInstanceId = if not v13.identifier then nil else v13.identifier,
                    }
                surfaceBannerContent = createElement_7(SduiFeatureEntryPoint, v3)
            end
        end
    else
        local createElement_2, createElement_3, createElement_4, v17, v18

        if not FFlagSduiSystemBannerComponent or not v14 then
            if not FFlagSduiSystemBannerComponent or not v14 then
                surfaceBannerContent = a1.surfaceBannerContent
            else
                createElement_2 = React.createElement
                v3 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
                v4 = {}
                createElement_3 = React.createElement
                v18 = {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
                v4.Layout = createElement_3("UIListLayout", v18)

                if not v8 then
                    v17 = nil
                else
                    createElement_4 = React.createElement
                    v18 = {
                        shouldDisplayLoading = false,
                        shouldDisplayError = false,
                        LayoutOrder = 1,
                        configKey = u71.configKey,
                        identifier = v8.identifier,
                        appPage = u71.appPage,
                    }
                    v18.additionalAnalyticsData = if not FFlagPromptsActionEventLogging then
                        nil
                    else
                        {
                            promptInstanceId = if not v8.identifier then nil else v8.identifier,
                        }
                    v17 = createElement_4(SduiFeatureEntryPoint, v18)
                end

                v4.SurfaceBanner = v17
                v4.ContentContainer = React.createElement(
                    "Frame",
                    {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0)},
                    {
                        UIFlexItem = React.createElement(
                            "UIFlexItem",
                            {FlexMode = Enum.UIFlexMode.Fill}
                        ),
                        Content = a1.surfaceBannerContent,
                    }
                )
                surfaceBannerContent = createElement_2("Frame", v3, v4)
            end
        elseif v16 then
            surfaceBannerContent = React.createElement(
                SurfaceBanner,
                {
                    identifier = if not v8 then nil else v8.identifier,
                    configKey = u71.configKey,
                    appPage = u71.appPage,
                    surfaceBannerContent = a1.surfaceBannerContent,
                }
            )
        elseif not FFlagSduiSystemBannerComponent or not v14 then
            surfaceBannerContent = a1.surfaceBannerContent
        else
            createElement_2 = React.createElement
            v3 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
            v4 = {}
            createElement_3 = React.createElement
            v18 = {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
            v4.Layout = createElement_3("UIListLayout", v18)

            if not v8 then
                v17 = nil
            else
                createElement_4 = React.createElement
                v18 = {
                    shouldDisplayLoading = false,
                    shouldDisplayError = false,
                    LayoutOrder = 1,
                    configKey = u71.configKey,
                    identifier = v8.identifier,
                    appPage = u71.appPage,
                }
                v18.additionalAnalyticsData = if not FFlagPromptsActionEventLogging then
                    nil
                else
                    {
                        promptInstanceId = if not v8.identifier then nil else v8.identifier,
                    }
                v17 = createElement_4(SduiFeatureEntryPoint, v18)
            end

            v4.SurfaceBanner = v17
            v4.ContentContainer = React.createElement(
                "Frame",
                {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0)},
                {
                    UIFlexItem = React.createElement(
                        "UIFlexItem",
                        {FlexMode = Enum.UIFlexMode.Fill}
                    ),
                    Content = a1.surfaceBannerContent,
                }
            )
            surfaceBannerContent = createElement_2("Frame", v3, v4)
        end
    end

    if FFlagHomepagePromptsPaddingFix then
        if v11 then
            v2 = v10[1] ~= nil

            if surfaceBannerContent ~= nil then
                v3 = v2 and a1.topPadding ~= nil
                v4 = a1.bottomPadding ~= nil
                surfaceBannerContent = React.createElement(
                    View,
                    {
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        padding = {
                            top = if not v3 then nil else UDim.new(0, a1.topPadding),
                            bottom = if not v4 then nil else UDim.new(0, a1.bottomPadding),
                        },
                    },
                    {InlineBanner = surfaceBannerContent}
                )
            elseif v2 and a1.topPadding then
                surfaceBannerContent = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, a1.topPadding),
                    }
                )
            end
        end
    elseif u6 and v11 then
        v2 = v10[1] ~= nil

        if surfaceBannerContent ~= nil then
            v3 = v2 and a1.topPadding ~= nil
            v4 = a1.bottomPadding ~= nil
            surfaceBannerContent = React.createElement(
                View,
                {
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    padding = {
                        top = if not v3 then nil else UDim.new(0, a1.topPadding),
                        bottom = if not v4 then nil else UDim.new(0, a1.bottomPadding),
                    },
                },
                {InlineBanner = surfaceBannerContent}
            )
        elseif v2 and a1.topPadding then
            surfaceBannerContent = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, a1.topPadding)}
            )
        end
    end

    if FFlagPromptsHandlerCoachmarkEnabled and v15 then
        return React.createElement(
            React.Fragment,
            nil,
            {
                Slot = surfaceBannerContent,
                Coachmarks = React.createElement(
                    CoachmarkRenderer,
                    {surfaceConfig = u71, hasShownKey = entryPoint}
                ),
            }
        )
    end

    return surfaceBannerContent
end)

function v1.resetFetchedSessionsForTests() -- Line: 629; upvalues: u139 (val), u140 (val)
    table.clear(u139)
    table.clear(u140)
end

return v1