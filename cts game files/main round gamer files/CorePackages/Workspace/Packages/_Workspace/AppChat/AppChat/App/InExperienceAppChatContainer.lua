-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.InExperienceAppChatContainer
-- Decompile time: 30.99 ms

local NotificationService = game:GetService("NotificationService")
local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppCommonLib = require(Parent.AppCommonLib)
local FormFactor = require(Parent.FormFactor)
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local Responsive = require(Parent.Responsive)
local RoactUtils = require(Parent.RoactUtils)
local SharedFlags = require(Parent.SharedFlags)
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local ButtonSize = Foundation.Enums.ButtonSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local Loading = Foundation.Loading
local useSignalState = require(Parent.SignalsReact).useSignalState
local SetFormFactor = FormFactor.Actions.SetFormFactor
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local AppChatEntryPoint = require(AppChat.AppChatEntryPoint)
local ChatEventReceiver = require(AppChat.Components.EventReceivers.ChatEventReceiver)
local ChatExternalEventReceiver = require(AppChat.App.Components.ChatExternalEventReceiver)
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)

require(AppChat.App.InExperienceAppChatModal)

local useParentContainerExtents = require(AppChat.Contexts.ParentContainer.useParentContainerExtents)
local Container = require(AppChat.Components.ExternalNavigationHandler.Container)
local useExternalNavigationByScreen = require(AppChat.Hooks.useExternalNavigationByScreen)
local useAppChatIsWideMode = require(AppChat.Hooks.useAppChatIsWideMode)
local useIsChatBesideSideSheet = require(AppChat.App.useIsChatBesideSideSheet)
local ParentContainerContext = require(AppChat.Contexts.ParentContainer.ParentContainerContext)
local LocalPlayer = Players.LocalPlayer
local RobloxEventReceiver = RealtimeDelivery.RobloxEventReceiver
local Signal = AppCommonLib.Signal
local SquadAppChatEventReceiver = require(Parent.SquadsCore.Components).SquadAppChatEventReceiver
local useMemo = React.useMemo
local useState = React.useState
local useEffect = React.useEffect
local useCallback = React.useCallback
local useContext = React.useContext
local useRef = React.useRef
local u126 = game:DefineFastInt("AppChatInExperienceMountMinLoadingTimeMs", 0)
local FFlagAppChatInExpSelectChatMembersMobileHeight = require(AppChat.Flags.FFlagAppChatInExpSelectChatMembersMobileHeight)
local FFlagSquadAppChatRTNFix = SharedFlags.FFlagSquadAppChatRTNFix
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FIntAppChatWideBreakpointMinHeight = require(AppChat.Flags.FIntAppChatWideBreakpointMinHeight)
local FIntAppChatWideBreakpointMinWidth = require(AppChat.Flags.FIntAppChatWideBreakpointMinWidth)
local PartyPageCarouselExperimentation = require(Parent.SocialExperiments).PartyPageCarouselExperimentation
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local GetRootedNavigationStore = require(AppChat.Stores.GetRootedNavigationStore)
local DomLocators = require(AppChat.Utils.DomLocators)

local function hasRoomForWideChat(a1)
    -- Line: 63
    -- upvalues: FIntAppChatWideBreakpointMinWidth (val), FIntAppChatWideBreakpointMinHeight (val)
    -- types: a1: userdata
    local v1 = false

    if 0 < a1.Y then
        v1 = false

        if a1.Y <= a1.X then
            v1 = false

            if FIntAppChatWideBreakpointMinWidth <= a1.X then
                v1 = FIntAppChatWideBreakpointMinHeight <= a1.Y
            end
        end
    end

    return v1
end

local function getEnumScreens() -- Line: 70; upvalues: AppChat (val)
    return require(AppChat.EnumScreens)
end

return function(a1)
    -- Line: 82
    -- upvalues: useDispatch (val), useContext (val), ParentContainerContext (val), useState (val)
    -- upvalues: useExternalNavigationByScreen (val), useMemo (val), Signal (val), RobloxEventReceiver (val)
    -- upvalues: NotificationService (val), React (val), Responsive (val), FIntAppChatWideBreakpointMinWidth (val)
    -- upvalues: FIntAppChatWideBreakpointMinHeight (val), FFlagAppChatInExpSelectChatMembersMobileHeight (val)
    -- upvalues: useAppChatIsWideMode (val), AppChat (val), useRef (val), useParentContainerExtents (val)
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), useIsChatBesideSideSheet (val), useEffect (val)
    -- upvalues: useSignalState (val), GetRootedNavigationStore (val), PartyPageCarouselExperimentation (val)
    -- upvalues: SetFormFactor (val), FormFactor (val), useCallback (val), u126 (val), AppChatEntryPoint (val)
    -- upvalues: LocalPlayer (val), ChatPlacementContext (val), Loading (val), IconSize (val), IconButton (val)
    -- upvalues: IconName (val), ButtonSize (val), ButtonVariant (val), FFlagDebugAppChatEnableDomLocators (val)
    -- upvalues: DomLocators (val), ChatEventReceiver (val), ChatExternalEventReceiver (val), Container (val)
    -- upvalues: FFlagSquadAppChatRTNFix (val), SquadAppChatEventReceiver (val)
    -- types: a1: table
    local u157, v1, v2
    local u2 = useDispatch()
    local hideParentContainer = useContext(ParentContainerContext).hideParentContainer
    local v3, v4 = useState(0)
    local v5, v6 = useExternalNavigationByScreen()
    local v7 = useMemo(
        function() -- Line: 87; upvalues: Signal (upval)
            return Signal.new()
        end,
        {}
    )
    local v8 = useMemo(
        function() -- Line: 91; upvalues: RobloxEventReceiver (upval), NotificationService (upval)
            return RobloxEventReceiver.new(NotificationService)
        end,
        {}
    )
    local v9 = React.useRef(nil)
    local v10 = Responsive.useOrientation()
    local v11 = Responsive.useResponsive({
        {
            Key = "wide",
            minWidth = FIntAppChatWideBreakpointMinWidth,
            minHeight = FIntAppChatWideBreakpointMinHeight,
        },
    })
        == "wide"
    local v12 = if not FFlagAppChatInExpSelectChatMembersMobileHeight then
        true
    else
        useAppChatIsWideMode(true)

    if not FFlagAppChatInExpSelectChatMembersMobileHeight then
        if v10 == Responsive.Keys.Portrait or not v11 then
            v12 = false
        end
    end

    local v13 = false

    if a1.requestedRoute ~= nil then
        v13 = false

        if a1.requestedRoute.screen == require(AppChat.EnumScreens).ChatDetails then
            v13 = false

            if a1.requestedRoute.params ~= nil then
                v13 = a1.requestedRoute.params.rooted == true
            end
        end
    end

    local v14 = useRef(false)

    if v13 then
        v14.current = true
    end

    local u80, v15 = useParentContainerExtents()
    local v16 = if not FFlagKeepSideSheetOpenBesideMenu then false else useIsChatBesideSideSheet()
    local v17 = false

    if FFlagKeepSideSheetOpenBesideMenu then
        local u92
        v1, u92 = useState(function()
            -- Line: 130
            -- upvalues: u80 (val), FIntAppChatWideBreakpointMinWidth (upval)
            -- upvalues: FIntAppChatWideBreakpointMinHeight (upval)
            local v1 = u80:getValue()
            local v2 = false

            if 0 < v1.Y then
                v2 = false

                if v1.Y <= v1.X then
                    v2 = false
                    local X_2 = v1.X

                    if FIntAppChatWideBreakpointMinWidth <= X_2 then
                        local Y = v1.Y
                        v2 = FIntAppChatWideBreakpointMinHeight <= Y
                    end
                end
            end

            return v2
        end)
        v2 = {u80}

        useEffect(
            function()
                -- Line: 134
                -- upvalues: u92 (val), u80 (val), FIntAppChatWideBreakpointMinWidth (upval)
                -- upvalues: FIntAppChatWideBreakpointMinHeight (upval), React (upval)
                local v1 = u92
                local v2 = u80:getValue()
                local v3 = false

                if 0 < v2.Y then
                    v3 = false

                    if v2.Y <= v2.X then
                        v3 = false
                        local X_2 = v2.X

                        if FIntAppChatWideBreakpointMinWidth <= X_2 then
                            local Y = v2.Y
                            v3 = FIntAppChatWideBreakpointMinHeight <= Y
                        end
                    end
                end

                v1(v3)

                return React.__subscribeToBinding(
                    u80,
                    function(a1)
                        -- Line: 136
                        -- upvalues: u92 (upval), FIntAppChatWideBreakpointMinWidth (upval)
                        -- upvalues: FIntAppChatWideBreakpointMinHeight (upval)
                        -- types: a1: userdata
                        local v1 = u92
                        local v2 = false

                        if 0 < a1.Y then
                            v2 = false

                            if a1.Y <= a1.X then
                                v2 = false
                                local X_2 = a1.X

                                if FIntAppChatWideBreakpointMinWidth <= X_2 then
                                    local Y = a1.Y
                                    v2 = FIntAppChatWideBreakpointMinHeight <= Y
                                end
                            end
                        end

                        v1(v2)
                    end
                )
            end,
            v2
        )

        v17 = v1
    end

    v1 = if not v16 then v12 else v17
    local u117 = if not v14.current then v1 else false
    local v18 = useSignalState(GetRootedNavigationStore(false).getIsNavigationPending)
    local v19 = {u117, u2}

    useEffect(
        function()
            -- Line: 147
            -- upvalues: PartyPageCarouselExperimentation (upval), u117 (val), u2 (val), SetFormFactor (upval)
            -- upvalues: FormFactor (upval)
            if PartyPageCarouselExperimentation.getAppChatFormFactorEnabled() then
                if u117 then
                    u2(SetFormFactor(FormFactor.Enums.FormFactor.WIDE))
                    return
                end

                u2(SetFormFactor(FormFactor.Enums.FormFactor.COMPACT))
            end
        end,
        v19
    )

    local u152 = v10 == Responsive.DefaultKey
    v2, u157 = useState(u152)
    local u161 = useRef(os.clock())
    local v20 = {hideParentContainer, a1.hideAppChat}
    local v21 = useCallback(
        function() -- Line: 161; upvalues: a1 (val), hideParentContainer (val)
            a1.hideAppChat()
            hideParentContainer()
        end,
        v20
    )
    local v22 = {u152, u157}

    useEffect(
        function() -- Line: 166; upvalues: u152 (val), u161 (val), u126 (upval), u157 (val)
            if not u152 then
                local v1 = os.clock() - u161.current
                local v2 = u126 / 1000

                if v1 < v2 then
                    delay(
                        v2 - v1,
                        function() -- Line: 172; upvalues: u157 (upval)
                            u157(false)
                        end
                    )
                    return
                end

                u157(false)
            end
        end,
        v22
    )

    local v23 = React.createElement(
        AppChatEntryPoint,
        {
            isVisible = true,
            setActiveConversationId = v4,
            localUserId = if not LocalPlayer then nil else LocalPlayer.UserId,
            chatPlacement = ChatPlacementContext.Enum.InExperienceDefault,
            initialConversationId = a1.initialConversationId,
            setInitialConversationId = a1.setInitialConversationId,
            requestedRoute = a1.requestedRoute,
            clearRequestedRoute = a1.clearRequestedRoute,
            wideMode = u117,
            navigateToRootStack = v21,
            updateExternalNavigationForScreen = v6,
        }
    )
    local createElement_2 = React.createElement
    local Fragment = React.Fragment
    local v24 = {}
    local createElement_3 = React.createElement
    local v25 = {
        BackgroundTransparency = 1,
        Name = if not FFlagKeepSideSheetOpenBesideMenu then nil else "AppChatWindow",
        BackgroundColor3 = Color3.new(0, 0, 0),
    }
    v25.ClipsDescendants = if not v16 then nil else true
    v25.Size = u80:map(function(a1) -- Line: 204; types: a1: userdata
        return UDim2.fromOffset(a1.X, a1.Y)
    end)
    v25.Position = v15:map(function(a1) -- Line: 207; types: a1: userdata
        return UDim2.fromOffset(a1.X, a1.Y)
    end)
    v25.ref = v9
    local v26 = {
        Corner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 8)}
        ),
    }
    local createElement_5 = React.createElement
    local Provider = Responsive.ContainerRef.Provider
    local v27 = {
        AppChatContent = if not v2 then
            React.createElement(
                "Frame",
                {
                    Name = "AppChatContent",
                    [React.Tag] = "data-testid=app-chat-content",
                    ["BackgroundTransparency"] = 1,
                    ["Size"] = UDim2.fromScale(1, 1),
                    ["Visible"] = not v18,
                },
                {AppChatEntryPoint = v23}
            )
        else
            if not v18 then
                React.createElement(
                    Loading,
                    {
                        size = IconSize.Large,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                    }
                )
            else
                nil,
    }
    v27.LoadingOverlay = if not v18 then
        nil
    else
        React.createElement(
            "Frame",
            {
                Name = "AppChatLoadingOverlay",
                [React.Tag] = "data-testid=app-chat-loading-overlay",
                ["Active"] = true,
                ["BackgroundTransparency"] = 1,
                ["Size"] = UDim2.fromScale(1, 1),
                ["ZIndex"] = 2,
            },
            {
                Spinner = React.createElement(
                    Loading,
                    {
                        size = IconSize.Large,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                    }
                ),
                BackButton = React.createElement(
                    IconButton,
                    {
                        ZIndex = 3,
                        icon = IconName.ChevronLargeLeft,
                        size = ButtonSize.XSmall,
                        variant = ButtonVariant.Utility,
                        AnchorPoint = Vector2.new(0, 0),
                        Position = UDim2.fromOffset(12, 12),
                        onActivated = v21,
                        testId = if not FFlagDebugAppChatEnableDomLocators then
                            nil
                        else
                            DomLocators.appChatLoadingOverlayBackButton(),
                    }
                ),
            }
        )
    v26.containerRef = createElement_5(
        Provider,
        {value = v9},
        v27
    )
    v24.AppChatWindow = createElement_3("Frame", v25, v26)
    v24.ChatEventReceiver = React.createElement(
        ChatEventReceiver,
        {
            robloxEventReceiver = v8,
            rnBypassActionSignal = v7,
            activeConversationId = tostring(v3),
        }
    )
    v24.ChatExternalEventReceiver = React.createElement(
        ChatExternalEventReceiver,
        {
            robloxEventReceiver = v8,
            localUserId = if not LocalPlayer then nil else LocalPlayer.UserId,
        }
    )
    v24.ExternalNavigationHandler = React.createElement(
        Container,
        {navigationByScreen = v5}
    )
    v24.SquadAppChatEventReceiver = if not FFlagSquadAppChatRTNFix then
        nil
    else
        React.createElement(SquadAppChatEventReceiver)

    return createElement_2(
        Fragment,
        {},
        v24
    )
end