-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialBlockingModal.SocialBlockingModal.BlockingModal.BlockingModal
-- Decompile time: 10.55 ms

local SocialBlockingModal = script:FindFirstAncestor("SocialBlockingModal")
local Parent = SocialBlockingModal.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useOverlay = Foundation.Hooks.useOverlay
local useTokens = Foundation.Hooks.useTokens
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local useScreenSize = RobloxAppHooks.useScreenSize
local useLocalUserId = RobloxAppHooks.useLocalUserId
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Url = require(Parent.Http).Url
local UIBlox = require(Parent.UIBlox)
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector
local UserProfiles = require(Parent.UserProfiles)
local AbuseVector = require(Parent.GenericAbuseReporting.AbuseVector)
local OpenDynamicAbuseReport = require(Parent.GenericAbuseReporting.OpenDynamicAbuseReport)
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local myUserBlockingNetworking = require(SocialBlockingModal.Networking.myUserBlockingNetworking)
local useShowToastOnError = require(script.Parent.useShowToastOnError)
local Analytics = require(script.Parent.Parent.Analytics)
local useSocialBlockingModalAnalytics = Analytics.useSocialBlockingModalAnalytics
local EventNames = Analytics.EventNames
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FFlagEnableAbuseReportRevampFlow = require(Parent.SharedFlags).FFlagEnableAbuseReportRevampFlow
local FFlagDisableBlockAndReport = require(Parent.SharedFlags).FFlagDisableBlockAndReport
local FFlagEnableMomentsCommentBlocking = require(Parent.SharedFlags).FFlagEnableMomentsCommentBlocking
local FFlagMomentsBlockingModalInOverlay = (require(Parent.SharedFlags)).FFlagMomentsBlockingModalInOverlay

return function()
    -- Line: 69
    -- upvalues: useNavigation (val), FFlagDisableBlockAndReport (val), useLocalUserId (val), useDispatch (val)
    -- upvalues: useScreenSize (val), useLayerCollector (val), React (val), useSocialBlockingModalAnalytics (val)
    -- upvalues: EventNames (val), useShowToastOnError (val), FFlagEnableMomentsCommentBlocking (val)
    -- upvalues: myUserBlockingNetworking (val), FFlagEnableAbuseReportRevampFlow (val), OpenDynamicAbuseReport (val)
    -- upvalues: AbuseVector (val), CloseCentralOverlay (val), AppPage (val), Url (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), UserProfiles (val), useLocalization (val)
    -- upvalues: ButtonType (val), InteractiveAlert (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: FFlagMomentsBlockingModalInOverlay (val), useOverlay (val), useTokens (val), ReactRoblox (val)
    -- upvalues: View (val), StateLayerAffordance (val)
    local u1 = useNavigation()
    local navProps = u1.getParam("navProps")
    local userId = navProps.userId
    local onBlockSuccess = navProps.onBlockSuccess
    local openReportUser = navProps.openReportUser
    local disableReportOption = if not FFlagDisableBlockAndReport then nil else navProps.disableReportOption
    local u12 = useLocalUserId()
    local u14 = useDispatch()
    local absoluteSize = useScreenSize()
    local v1 = useLayerCollector()

    if not absoluteSize and v1 and v1.absoluteSize then
        absoluteSize = v1.absoluteSize
    end

    local v2 = {u1}
    local u28 = React.useCallback(
        function() -- Line: 87; upvalues: u1 (val)
            u1.pop()
        end,
        v2
    )
    local fireAnalyticsEvent = useSocialBlockingModalAnalytics({userId = userId}).fireAnalyticsEvent
    local v3 = {userId}

    React.useEffect(
        function() -- Line: 93; upvalues: fireAnalyticsEvent (val), EventNames (upval)
            fireAnalyticsEvent(EventNames.SocialBlockingModalSeen)
        end,
        v3
    )

    local u42 = useShowToastOnError()
    local v4 = {onBlockSuccess, navProps, u28, userId, u12, u14, u42}
    local u60 = React.useCallback(
        function()
            -- Line: 99
            -- upvalues: FFlagEnableMomentsCommentBlocking (upval), navProps (val), u14 (val)
            -- upvalues: myUserBlockingNetworking (upval), userId (val), u12 (val), onBlockSuccess (val), u42 (val)
            -- upvalues: u28 (val)
            if FFlagEnableMomentsCommentBlocking and navProps.onBlockConfirmed then
                navProps.onBlockConfirmed()
            end

            ;((u14(
                (myUserBlockingNetworking.BlockUserById.API({userId = userId, currentUserId = u12}))
            )):andThen(function() -- Line: 107; upvalues: onBlockSuccess (upval)
                if onBlockSuccess then
                    onBlockSuccess()
                end
            end)):catch(function(a1)
                -- Line: 112
                -- upvalues: u42 (upval), FFlagEnableMomentsCommentBlocking (upval), navProps (upval)
                u42(a1)

                if FFlagEnableMomentsCommentBlocking and navProps.onBlockFailed then
                    navProps.onBlockFailed()
                end
            end)

            u28()
        end,
        v4
    )
    local v5 = {u60, userId, fireAnalyticsEvent}
    local u68 = React.useCallback(
        function() -- Line: 122; upvalues: fireAnalyticsEvent (val), EventNames (upval), u60 (val)
            fireAnalyticsEvent(EventNames.SocialBlockingModalBlockPressed)
            u60()
        end,
        v5
    )
    local v6 = {u60, u14, userId, fireAnalyticsEvent, openReportUser}
    local u80 = React.useCallback(
        function()
            -- Line: 128
            -- upvalues: fireAnalyticsEvent (val), EventNames (upval), u60 (val), openReportUser (val)
            -- upvalues: FFlagEnableAbuseReportRevampFlow (upval), u14 (val), OpenDynamicAbuseReport (upval)
            -- upvalues: AbuseVector (upval), userId (val), CloseCentralOverlay (upval), AppPage (upval), Url (upval)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDown (upval)
            fireAnalyticsEvent(EventNames.SocialBlockingModalBlockAndReportPressed)
            u60()

            if openReportUser then
                openReportUser()
                return
            end

            if FFlagEnableAbuseReportRevampFlow then
                u14(
                    OpenDynamicAbuseReport({
                        abuseVector = AbuseVector.UserProfile,
                        targetId = userId,
                        onClose = function() -- Line: 139; upvalues: u14 (upval), CloseCentralOverlay (upval)
                            u14(CloseCentralOverlay())
                        end,
                    })
                )
                return
            end

            local v1 = {
                name = AppPage.GenericWebPage,
                detail = ("%*abusereport/userprofile?id=%*"):format(Url.BASE_URL, userId),
                extraProps = {title = ""},
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u14(NavigateDown(v1))
        end,
        v6
    )
    local v7 = {u28, fireAnalyticsEvent}
    local u87 = React.useCallback(
        function() -- Line: 168; upvalues: fireAnalyticsEvent (val), EventNames (upval), u28 (val)
            fireAnalyticsEvent(EventNames.SocialBlockingModalCancelPressed)
            u28()
        end,
        v7
    )
    v6 = UserProfiles.Hooks.useUserProfilesFetch({userIds = {userId}, query = UserProfiles.Queries.userProfilesCombinedNameByUserIds})
    local u111 = useLocalization({
        bodyText = "Feature.BlockingModal.Message.BlockConfirmation.FriendsRename",
        cancelBtnText = "Feature.BlockingModal.Action.Cancel",
        blockBtnText = "Feature.BlockingModal.Action.Block",
        blockAndReportBtnText = "Feature.BlockingModal.Action.BlockAndReport",
        title = {
            "Feature.BlockingModal.Heading.BlockUser",
            DisplayName = if not v6.data then
                nil
            else
                UserProfiles.Selectors.getCombinedNameFromId(v6.data, userId),
        },
    })
    local v8 = {u111, u87, u80, disableReportOption, u68}
    local v9 = React.useMemo(
        function()
            -- Line: 194
            -- upvalues: ButtonType (upval), u111 (val), u87 (val), FFlagDisableBlockAndReport (upval)
            -- upvalues: disableReportOption (val), u80 (val), u68 (val)
            local v1 = {}
            table.insert(
                v1,
                {
                    buttonType = ButtonType.Secondary,
                    props = {text = u111.cancelBtnText, onActivated = u87},
                }
            )

            if not FFlagDisableBlockAndReport or not disableReportOption then
                table.insert(
                    v1,
                    {
                        buttonType = ButtonType.Alert,
                        props = {text = u111.blockAndReportBtnText, onActivated = u80},
                    }
                )
            end

            table.insert(
                v1,
                {
                    buttonType = ButtonType.Alert,
                    props = {text = u111.blockBtnText, onActivated = u68},
                }
            )

            return v1
        end,
        v8
    )
    local createElement = React.createElement
    local v10 = {
        richText = true,
        isRoactGamepadEnabled = false,
        screenSize = absoluteSize,
        title = u111.title,
        bodyText = u111.bodyText,
        buttonStackInfo = {buttons = v9 or {}},
    }
    local v11 = createElement(InteractiveAlert, v10)
    local createElement_2 = React.createElement
    local v12 = {
        isIsolated = true,
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
    }
    v8 = createElement_2(
        FocusRoot,
        v12,
        {BlockingModalScreen = v11}
    )

    if FFlagMomentsBlockingModalInOverlay and navProps.presentInOverlay then
        v10 = useOverlay()
        v12 = useTokens()

        if v10 ~= nil then
            return ReactRoblox.createPortal(
                React.createElement(
                    View,
                    {
                        tag = "size-full",
                        ZIndex = 300,
                        backgroundStyle = v12.Color.Common.Backdrop,
                        stateLayer = {affordance = StateLayerAffordance.None},
                        onActivated = function() -- Line: 264
                        end,
                    },
                    {BlockingModal = v8}
                ),
                v10
            )
        end
    end

    return v8
end