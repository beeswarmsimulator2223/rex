-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.InExperienceAppChat
-- Decompile time: 38.86 ms

local SessionService = game:GetService("SessionService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local Responsive = require(Parent.Responsive)
local UIBlox = require(Parent.UIBlox)
local UserLib = require(Parent.UserLib)
local RoactUtils = require(Parent.RoactUtils)
local SocialCommon = require(Parent.SocialCommon)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local Constants = UIBlox.App.Style.Constants
local AppSessionService = require(Parent.RoactServiceTags).AppSessionService
local RoactServices = require(Parent.RoactServices).RoactServices
local GetAppLoadedStore = require(AppChat.Stores.GetAppLoadedStore)
local EnteredChatFromEntryPoint = require(AppChat.Actions.EnteredChatFromEntryPoint)
local InExperienceAppChatContainer = require(AppChat.App.InExperienceAppChatContainer)
local useIsChatBesideSideSheet = require(AppChat.App.useIsChatBesideSideSheet)
local getAllFriendsAsync = require(AppChat.Conversations.Thunks.getAllFriendsAsync)
local getLocalUserFriendsCount = require(AppChat.Conversations.Thunks.getLocalUserFriendsCount)
local GetLocalUser = UserLib.Thunks.GetLocalUser
local LayerCollectorProvider = UIBlox.Core.Layout.LayerCollector.LayerCollectorProvider
local AppChatToastManagerInExp = require(AppChat.App.AppChatToastManagerInExp)
local AppChatPersistentEventReceivers = require(AppChat.Components.EventReceivers.AppChatPersistentEventReceivers)
local useIsAppChatVisible = require(AppChat.App.Hooks.useIsAppChatVisible)
local usePreventExperienceControls = require(AppChat.App.Hooks.usePreventExperienceControls)
local useAppChatUpdateSession = require(AppChat.Hooks.useAppChatUpdateSession)
local usePartyChatReactiveFeatureRestriction = require(AppChat.Hooks.usePartyChatReactiveFeatureRestriction)
local Style = require(Parent.Style)
local UiModeStyleProvider = Style.UiModeStyleProvider
local DesignTokenProvider = Style.DesignTokenProvider
local SquadEventReceiver = require(Parent.SquadsCore.SquadEventReceiver)
local SquadOverlay = require(Parent.SquadsCore.SquadOverlay)
local useParentContainerVisibilitySignal = require(AppChat.App.Hooks.useParentContainerVisibilitySignal)
local ParentContainerContext = require(AppChat.Contexts.ParentContainer.ParentContainerContext)
local Foundation = require(Parent.Foundation)
local ColorMode = Foundation.Enums.ColorMode
local OverlayHost = require(AppChat.Components.OSA.OverlayHost)
local u143 = game:DefineFastFlag("DebugAppChatDisplayOnJoin", false)
local u149 = game:DefineFastInt("AppChatInExperienceDisplayOrder", 5)
local FFlagAppChatReactiveFeatureRestrictions = require(Parent.SharedFlags).FFlagAppChatReactiveFeatureRestrictions
local FFlagKeepSideSheetOpenBesideMenu = require(Parent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagAppChatGateInExpSquadEventReceiver = require(AppChat.Flags.FFlagAppChatGateInExpSquadEventReceiver)
local FFlagFriendsCallingClientGate_DEV = require(Parent.SharedFlags).FFlagFriendsCallingClientGate_DEV
local AppChatOpenConversationEventReceiver = if not FFlagFriendsCallingClientGate_DEV then
    nil
else
    require(AppChat.Components.EventReceivers.AppChatOpenConversationEventReceiver)
local GetFFlagAppChatInExpToastSnoozeMenuDismissFix = require(Parent.SharedFlags).GetFFlagAppChatInExpToastSnoozeMenuDismissFix
local PartyPageCarouselExperimentation = require(Parent.SocialExperiments).PartyPageCarouselExperimentation
local FFlagEnableAppChatSnoozeMenuFocus = require(Parent.SharedFlags).FFlagEnableAppChatSnoozeMenuFocus
local isSideSheetEnabled = require(Parent.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagEnableDrawerAnimatingHook = require(Parent.SharedFlags).FFlagEnableDrawerAnimatingHook
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local FocusRoot = FocusNavigationUtils.FocusRoot
local InputHandlers = require(Parent.InputHandlers)
local NotificationSnoozeMenuVisibleSignal = require(Parent.ToastNotification).Signals.NotificationSnoozeMenuVisibleSignal
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local Drawer = require(Parent.Drawer)
local useDrawerVisible = Drawer.Hooks.useDrawerVisible
local useDrawerAnimating = Drawer.Hooks.useDrawerAnimating
local u228 = {}
u228[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u228[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

function wrapWithFocusRoot(a1, a2, a3)
    -- Line: 90
    -- upvalues: React (val), FocusRoot (val), u228 (val), FFlagEnableAppChatSnoozeMenuFocus (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val)
    return React.createElement(
        FocusRoot,
        {
            isIsolated = true,
            eventHandlers = a2,
            eventMap = u228,
            isAutoFocusRoot = if not FFlagEnableAppChatSnoozeMenuFocus then true else a3,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        },
        a1
    )
end

function InExperienceAppChat()
    -- Line: 100
    -- upvalues: React (val), useDispatch (val), useIsAppChatVisible (val), u143 (val), ParentContainerContext (val)
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), useIsChatBesideSideSheet (val), isSideSheetEnabled (val)
    -- upvalues: FFlagEnableDrawerAnimatingHook (val), useDrawerVisible (val), useDrawerAnimating (val)
    -- upvalues: useParentContainerVisibilitySignal (val), useAppChatUpdateSession (val)
    -- upvalues: usePreventExperienceControls (val), FFlagAppChatReactiveFeatureRestrictions (val)
    -- upvalues: usePartyChatReactiveFeatureRestriction (val), GetAppLoadedStore (val), getAllFriendsAsync (val)
    -- upvalues: PartyPageCarouselExperimentation (val), getLocalUserFriendsCount (val), GetLocalUser (val)
    -- upvalues: GetFFlagIsSquadEnabled (val), useSelector (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val), useAppPolicy (val), FFlagEnableAppChatSnoozeMenuFocus (val)
    -- upvalues: NotificationSnoozeMenuVisibleSignal (val), EnteredChatFromEntryPoint (val)
    -- upvalues: FFlagFriendsCallingClientGate_DEV (val), SocialCommon (val)
    -- upvalues: FFlagAppChatGateInExpSquadEventReceiver (val), u149 (val), Parent (val), SquadEventReceiver (val)
    -- upvalues: AppChatPersistentEventReceivers (val), AppChatToastManagerInExp (val)
    -- upvalues: GetFFlagAppChatInExpToastSnoozeMenuDismissFix (val), AppChatOpenConversationEventReceiver (val)
    -- upvalues: UiModeStyleProvider (val), ColorMode (val), Constants (val), DesignTokenProvider (val)
    -- upvalues: SquadOverlay (val), LayerCollectorProvider (val), Responsive (val), RoactServices (val)
    -- upvalues: AppSessionService (val), SessionService (val), InExperienceAppChatContainer (val), OverlayHost (val)
    -- upvalues: Foundation (val)
    local v1, v2
    local u3 = React.useRef(nil)
    local u5 = useDispatch()
    local u8, v3 = useIsAppChatVisible(u143)
    local u13 = React.useContext(ParentContainerContext)
    local showParentContainer = u13.showParentContainer
    local hideParentContainer = u13.hideParentContainer
    local updateCurrentSquadId = u13.updateCurrentSquadId
    local visibilitySignal = u13.visibilitySignal
    local requestedRouteSignal = u13.requestedRouteSignal
    local getRequestedRoute = u13.getRequestedRoute
    local clearRequestedRoute = u13.clearRequestedRoute
    local v4, u25 = React.useState("")
    local v5, u31 = React.useState(getRequestedRoute())
    local v6, u36 = React.useState(true)
    local v7 = if not FFlagKeepSideSheetOpenBesideMenu then false else useIsChatBesideSideSheet()
    local u47 = nil
    local u50 = nil

    if isSideSheetEnabled and FFlagEnableDrawerAnimatingHook then
        u47 = useDrawerVisible()
        u50 = useDrawerAnimating()
    end

    useParentContainerVisibilitySignal()
    useAppChatUpdateSession(u8)
    usePreventExperienceControls(u8)

    if FFlagAppChatReactiveFeatureRestrictions then
        usePartyChatReactiveFeatureRestriction(u8)
    end

    local v8 = {u5, u8}
    React.useEffect(
        function()
            -- Line: 130
            -- upvalues: u8 (val), GetAppLoadedStore (upval), u5 (val), getAllFriendsAsync (upval)
            -- upvalues: PartyPageCarouselExperimentation (upval), getLocalUserFriendsCount (upval)
            if u8 then
                GetAppLoadedStore(false).setAppLoaded(true)
                u5(getAllFriendsAsync())

                if PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
                    u5(getLocalUserFriendsCount())
                end
            end
        end,
        v8
    )

    v8 = {u5}
    React.useEffect(
        function() -- Line: 141; upvalues: u5 (val), GetLocalUser (upval)
            u5(GetLocalUser())
        end,
        v8
    )

    v8 = {visibilitySignal}
    React.useEffect(
        function() -- Line: 146; upvalues: visibilitySignal (val), u3 (val)
            local u4 = visibilitySignal:connect(function(a1) -- Line: 147; upvalues: u3 (upval)
                if not a1 and u3.current then
                    u3.current.Enabled = false
                end
            end)
            return function() -- Line: 153; upvalues: u4 (val)
                u4:disconnect()
            end
        end,
        v8
    )

    v8 = {requestedRouteSignal}
    React.useEffect(
        function() -- Line: 158; upvalues: requestedRouteSignal (val), u31 (val)
            local u4 = requestedRouteSignal:connect(function(a1) -- Line: 159; upvalues: u31 (upval)
                u31(a1)
            end)
            return function() -- Line: 163; upvalues: u4 (val)
                u4:disconnect()
            end
        end,
        v8
    )

    if GetFFlagIsSquadEnabled() then
        local u110 = useSelector(function(a1) -- Line: 169
            local Squad = a1.Squad
                and a1.Squad.Squad and a1.Squad.Squad.currentSquad

            if Squad and Squad.squadId then
                return Squad.squadId
            end

            return ""
        end)
        v1 = {u110, updateCurrentSquadId}

        React.useEffect(
            function() -- Line: 174; upvalues: updateCurrentSquadId (val), u110 (val)
                updateCurrentSquadId(u110)
            end,
            v1
        )
    end

    local v9 = if not GetFFlagIsSquadEnabled() then
        nil
    else
        useSelector(function(a1) -- Line: 180
            return a1.Squad.SquadPrompt.arguments
        end)
    v1 = {hideParentContainer}
    local v10 = React.useMemo(
        function()
            -- Line: 185
            -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), hideParentContainer (val)
            local v1 = {}
            v1[FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(a1) -- Line: 188; upvalues: hideParentContainer (upval)
                    hideParentContainer()
                    a1:cancel()
                end),
            }

            return v1
        end,
        v1
    )
    v8 = useAppPolicy(function(a1) -- Line: 196
        return a1.getCanAccessParty()
    end)
    local promptType = GetFFlagIsSquadEnabled() and v9 and v9.promptType

    if FFlagEnableAppChatSnoozeMenuFocus then
        React.useEffect(
            function() -- Line: 203; upvalues: NotificationSnoozeMenuVisibleSignal (upval), u36 (val)
                local u4 = NotificationSnoozeMenuVisibleSignal:connect(function(a1)
                    -- Line: 204
                    -- upvalues: u36 (upval)
                    -- types: a1: table
                    u36(not a1.visible)
                end)
                return function() -- Line: 208; upvalues: u4 (val)
                    u4:disconnect()
                end
            end,
            {}
        )
    end

    local useCallback = React.useCallback
    local v11 = {u5, u13.openFriendsChatConversation, showParentContainer}
    local v12 = useCallback(
        function(a1, a2)
            -- Line: 214
            -- upvalues: showParentContainer (val), u25 (val), u5 (val), EnteredChatFromEntryPoint (upval)
            -- upvalues: FFlagFriendsCallingClientGate_DEV (upval), SocialCommon (upval), u13 (val)
            -- types: a1: string
            local function openLegacyAppChat()
                -- Line: 215
                -- upvalues: showParentContainer (upval), u25 (upval), a1 (val), u5 (upval)
                -- upvalues: EnteredChatFromEntryPoint (upval), FFlagFriendsCallingClientGate_DEV (upval), a2 (val)
                -- upvalues: SocialCommon (upval)
                showParentContainer()
                u25(a1)

                local v1 = u5
                local ToastInExp = if not FFlagFriendsCallingClientGate_DEV then
                    SocialCommon.Enums.ChatEntryPointNames.ToastInExp
                else
                    if not a2 then SocialCommon.Enums.ChatEntryPointNames.ToastInExp else a2

                v1(EnteredChatFromEntryPoint(ToastInExp))
            end

            return (u13.openFriendsChatConversation(a1)):andThen(function(a1_2)
                -- Line: 226
                -- upvalues: showParentContainer (upval), u25 (upval), a1 (val), u5 (upval)
                -- upvalues: EnteredChatFromEntryPoint (upval), FFlagFriendsCallingClientGate_DEV (upval), a2 (val)
                -- upvalues: SocialCommon (upval)
                if not a1_2 then
                    showParentContainer()
                    u25(a1)

                    local v1 = u5
                    local ToastInExp = if not FFlagFriendsCallingClientGate_DEV then
                        SocialCommon.Enums.ChatEntryPointNames.ToastInExp
                    else
                        if not a2 then SocialCommon.Enums.ChatEntryPointNames.ToastInExp else a2

                    v1(EnteredChatFromEntryPoint(ToastInExp))
                end

                return a1_2
            end)
        end,
        v11
    )

    if isSideSheetEnabled and FFlagEnableDrawerAnimatingHook then
        local v13 = {u47, u50}
        React.useEffect(
            function() -- Line: 241; upvalues: u36 (val), u47 (ref), u50 (ref)
                u36(not u47 and not u50)
            end,
            v13
        )
    end

    local v14 = v8

    if FFlagAppChatGateInExpSquadEventReceiver then
        v14 = GetFFlagIsSquadEnabled() and v8
    end

    local FriendsChatDisplayOrder = u149
    local CoreUISafeInsets = Enum.ScreenInsets.CoreUISafeInsets

    if u8 and v7 then
        FriendsChatDisplayOrder = require(Parent.InExperienceSideSheetStore.Constants).FriendsChatDisplayOrder
        CoreUISafeInsets = Enum.ScreenInsets.DeviceSafeInsets
    end

    local v15 = {
        SquadEventReceiver = if not v14 then nil else React.createElement(SquadEventReceiver),
    }
    v15.AppChatPersistentEventReceivers = React.createElement(
        AppChatPersistentEventReceivers,
        {isInExperience = true}
    )
    v15.AppChatToastManagerInExp = React.createElement(
        AppChatToastManagerInExp,
        {
            hideAllChatToasts = if not GetFFlagAppChatInExpToastSnoozeMenuDismissFix() then u8 else nil,
            isAppChatVisible = if not GetFFlagAppChatInExpToastSnoozeMenuDismissFix() then nil else u8,
            navigateToChat = v12,
        }
    )
    v15.AppChatOpenConversationEventReceiver = if not AppChatOpenConversationEventReceiver then
        nil
    else
        React.createElement(
            AppChatOpenConversationEventReceiver,
            {navigateToChat = v12}
        )
    local createElement_3 = React.createElement
    local v16 = {style = {themeName = ColorMode.Dark, fontName = Constants.FontName.Gotham}}
    local v17 = {}
    local createElement_4 = React.createElement
    local v18 = {}

    if u8 then
        v2 = React.createElement(
            "ScreenGui",
            {
                ResetOnSpawn = false,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                ScreenInsets = CoreUISafeInsets,
                DisplayOrder = FriendsChatDisplayOrder,
                ref = u3,
            },
            wrapWithFocusRoot(
                {
                    SquadOverlay = if not promptType then nil else React.createElement(SquadOverlay),
                    AppChat = if not u8 then
                        nil
                    else
                        React.createElement(
                            LayerCollectorProvider,
                            {},
                            {
                                containerRef = React.createElement(
                                    Responsive.ContainerRef.Provider,
                                    {value = u3},
                                    {
                                        React.createElement(
                                            RoactServices.ServiceProvider,
                                            {services = {[AppSessionService] = SessionService}},
                                            {
                                                InExperienceAppChatContainer = React.createElement(
                                                    InExperienceAppChatContainer,
                                                    {
                                                        hideAppChat = v3,
                                                        initialConversationId = v4,
                                                        setInitialConversationId = u25,
                                                        requestedRoute = v5,
                                                        clearRequestedRoute = clearRequestedRoute,
                                                    }
                                                ),
                                            }
                                        ),
                                    }
                                ),
                            }
                        ),
                },
                v10,
                v6
            )
        )
    elseif not promptType then
        v2 = nil
    else
        v2 = React.createElement(
            "ScreenGui",
            {
                ResetOnSpawn = false,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                ScreenInsets = CoreUISafeInsets,
                DisplayOrder = FriendsChatDisplayOrder,
                ref = u3,
            },
            wrapWithFocusRoot(
                {
                    SquadOverlay = if not promptType then nil else React.createElement(SquadOverlay),
                    AppChat = if not u8 then
                        nil
                    else
                        React.createElement(
                            LayerCollectorProvider,
                            {},
                            {
                                containerRef = React.createElement(
                                    Responsive.ContainerRef.Provider,
                                    {value = u3},
                                    {
                                        React.createElement(
                                            RoactServices.ServiceProvider,
                                            {services = {[AppSessionService] = SessionService}},
                                            {
                                                InExperienceAppChatContainer = React.createElement(
                                                    InExperienceAppChatContainer,
                                                    {
                                                        hideAppChat = v3,
                                                        initialConversationId = v4,
                                                        setInitialConversationId = u25,
                                                        requestedRoute = v5,
                                                        clearRequestedRoute = clearRequestedRoute,
                                                    }
                                                ),
                                            }
                                        ),
                                    }
                                ),
                            }
                        ),
                },
                v10,
                v6
            )
        )
    end

    v18.AppChatScreenGui = v2
    v17[1] = createElement_4(
        DesignTokenProvider,
        {tokenMappers = {}},
        v18
    )
    v15.AppChatContainer = createElement_3(UiModeStyleProvider, v16, v17)
    v15.OverlayHost = React.createElement(
        OverlayHost,
        {
            providers = {
                {
                    class = Foundation.FoundationProvider,
                    props = {colorMode = ColorMode.Dark},
                },
            },
        }
    )

    return (React.createElement(
        React.Fragment,
        {},
        v15
    ))
end

return InExperienceAppChat