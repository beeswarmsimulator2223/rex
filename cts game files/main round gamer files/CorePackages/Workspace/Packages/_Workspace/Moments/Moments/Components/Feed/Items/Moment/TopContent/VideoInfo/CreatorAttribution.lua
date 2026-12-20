-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.VideoInfo.CreatorAttribution
-- Decompile time: 44.28 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)

require(Parent.ReactFocusNavigation)

local SignalsReact = require(Parent.SignalsReact)
local MomentsCommon = require(Parent.MomentsCommon)
local Localization = require(Parent.Localization)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local SharedFlags = require(Parent.SharedFlags)
local FFlagSocialFollowAttribution = SharedFlags.FFlagSocialFollowAttribution
local FollowAttribution = if not FFlagSocialFollowAttribution then
    nil
else
    require(Parent.SocialCommon.FollowAttribution)
local Analytics = MomentsCommon.Analytics
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent
local EventNames = Analytics.EventNames
local useLocalization = Localization.Hooks.useLocalization
local makeFeedActionFields = require(Moments.Analytics.makeFeedActionFields)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local Loading = Foundation.Loading
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconSize = Foundation.Enums.IconSize
local Radius = Foundation.Enums.Radius
local ThumbnailType = Foundation.Enums.ThumbnailType
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local ControlState = Foundation.Enums.ControlState
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local getRbxThumb = Foundation.Utility.getRbxThumb
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useTokens = Foundation.Hooks.useTokens
local useUsername = require(Moments.Hooks.useUsername)
local useCreatorVerified = require(Moments.Hooks.useCreatorVerified)
local FFlagMomentsCreatorFollow = SharedFlags.FFlagMomentsCreatorFollow
local FFlagLuaAppAddTestIdsForArrow = SharedFlags.FFlagLuaAppAddTestIdsForArrow
local FFlagMomentsFlushDwellBeforeNavigation = require(Moments.Flags.FFlagMomentsFlushDwellBeforeNavigation)
local NavigationDestinationType = require(Moments.Enums.NavigationDestinationType)
local FFlagMomentsNavigationEvent = require(Moments.Flags.FFlagMomentsNavigationEvent)
local FFlagMomentsCreatorFollowPreference = require(Moments.Flags.FFlagMomentsCreatorFollowPreference)
local FFlagMomentsHideFollowSuccessToast = require(Moments.Flags.FFlagMomentsHideFollowSuccessToast)
local SignalActionType = require(Moments.Enums.SignalActionType)
local SignalPreferenceType = require(Moments.Enums.SignalPreferenceType)
local Following = require(Parent.DataHydration.Following)
local FollowingStore = Following.FollowingStore
local FollowingUpdateErrorTypeEnum = Following.FollowingUpdateErrorTypeEnum
local ImageWithSkeleton = require(Moments.Components.ImageWithSkeleton)
local FeedContext = require(Moments.Components.Feed.FeedContext)
local GetToastStore = require(Moments.Stores.GetToastStore)
local useMomentsHost = require(Moments.MomentsHostContext).useMomentsHost
local MomentContext = require(script.Parent.Parent.Parent.MomentContext)

require(script.Parent.Parent.Parent.createMomentStore)

local getColorStyleWithTransparency = require(Moments.Utils.getColorStyleWithTransparency)
local getLocalUserId = require(Moments.Utils.getLocalUserId)
local u169 = Vector2.new(120, 16)
local u170 = {Transparency = 0}
u170.Color3 = Color3.new(1, 1, 1)
local u178 = utf8.char(57344)
local u179 = {}
u179[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u179[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
local u184 = {
    cancel = "Feature.Groups.Action.Cancel",
    follow = "Feature.Groups.Action.Follow",
    followed = "Feature.Friends.Label.Followed",
    following = "Feature.Friends.Label.Following",
    somethingIsWrong = "Feature.Toast.NetworkingError.SomethingIsWrong",
    unfollow = "Feature.Groups.Action.Unfollow",
    unfollowed = "Feature.Friends.Label.Unfollowed",
    userNotPassedCaptchaError = "Feature.Friends.Error.UserNotPassedCaptcha",
}

local function showFollowToast(a1) -- Line: 109; upvalues: GetToastStore (val); types: a1: string
    (GetToastStore(false)).triggerToast({text = "", title = a1})
end

local u186 = nil

local function getCreatorFollowLogger() -- Line: 117; upvalues: u186 (ref), Parent (val)
    if u186 == nil then
        u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
    end

    return u186
end

local function createLoggedChallengeNetwork(a1) -- Line: 124; upvalues: Parent (val), u186 (ref); types: a1: number
    local Middleware = require(Parent.GenericChallenges).Middleware
    return Middleware.createChallengeNetwork(function(a1_2)
        -- Line: 126
        -- upvalues: u186 (upval), Parent (upval), a1 (val), Middleware (val)
        if u186 == nil then
            u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
        end

        u186:debug("captcha required creatorId={}", a1)

        local v1 = Middleware.InterceptChallenge(a1_2)

        if u186 == nil then
            u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
        end

        u186:debug("captcha opened creatorId={}", a1)

        return v1:andThen(
            function(a1_2) -- Line: 130; upvalues: u186 (upval), Parent (upval), a1 (upval)
                if u186 == nil then
                    u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
                end

                u186:debug("captcha completed creatorId={}", a1)

                return a1_2
            end,
            function(a1_2) -- Line: 133; upvalues: u186 (upval), Parent (upval), a1 (upval)
                if u186 == nil then
                    u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
                end

                u186:warning("captcha failed creatorId={} error={}", a1, (tostring(a1_2)))
                error(a1_2)
            end
        )
    end)
end

local function UnfollowConfirmationDialog(a1)
    -- Line: 148
    -- upvalues: useLocalization (val), React (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u179 (val), Dialog (val)
    -- upvalues: Foundation (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useLocalization({title = {"Feature.Moments.Title.UnfollowConfirmationDialog", username = a1.creatorUsername}})
    local onCancel = a1.onCancel

    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            testId = "moments-creator-unfollow-dialog",
            ref = useFocusRoot({
                isAutoFocusRoot = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                eventMap = u179,
                eventHandlers = React.useMemo(
                    function()
                        -- Line: 156
                        -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onCancel (val)
                        local v1 = {}
                        v1[FocusNavigationEventNameEnum.NavigateBack] = {
                            handler = InputHandlers.onRelease(function(a1) -- Line: 159; upvalues: onCancel (upval)
                                onCancel()
                                a1:cancel()
                            end),
                        }

                        return v1
                    end,
                    {onCancel}
                ),
            }),
            size = Foundation.Enums.DialogSize.Medium,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.title}
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 2,
                    actions = {
                        {
                            testId = "moments-creator-unfollow-confirm",
                            text = a1.unfollowText,
                            variant = ButtonVariant.Alert,
                            onActivated = a1.onConfirm,
                        },
                        {
                            testId = "moments-creator-unfollow-cancel",
                            text = a1.cancelText,
                            variant = ButtonVariant.Standard,
                            onActivated = a1.onCancel,
                        },
                    },
                }
            ),
        }
    )
end

return (React.memo(function(a1)
    -- Line: 205
    -- upvalues: useTokens (val), MomentContext (val), FFlagMomentsCreatorFollow (val), useLocalization (val)
    -- upvalues: u184 (val), React (val), FollowingStore (val), SignalsReact (val), ReactOtter (val), useUsername (val)
    -- upvalues: useCreatorVerified (val), useMomentsHost (val), FFlagMomentsFlushDwellBeforeNavigation (val)
    -- upvalues: FeedContext (val), makeFeedActionFields (val), fireAnalyticsEvent (val), EventNames (val)
    -- upvalues: FFlagMomentsNavigationEvent (val), NavigationDestinationType (val), u178 (val), u186 (ref)
    -- upvalues: Parent (val), GetToastStore (val), FFlagSocialFollowAttribution (val), FollowAttribution (val)
    -- upvalues: FFlagMomentsCreatorFollowPreference (val), SignalPreferenceType (val), SignalActionType (val)
    -- upvalues: FFlagMomentsHideFollowSuccessToast (val), FollowingUpdateErrorTypeEnum (val), View (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), StateLayerAffordance (val), ControlState (val)
    -- upvalues: ImageWithSkeleton (val), getRbxThumb (val), ThumbnailType (val), ThumbnailSize (val), Radius (val)
    -- upvalues: getColorStyleWithTransparency (val), u170 (val), Text (val), Skeleton (val), u169 (val)
    -- upvalues: getLocalUserId (val), Loading (val), IconSize (val), UnfollowConfirmationDialog (val)
    -- types: a1: table
    local u210, u79, v1, v2, v3, v4
    local u2 = useTokens()
    local v5 = MomentContext.useMoment()
    local u9 = v5.store.getData(false)
    local u24 = nil
    local u36 = nil
    local v6 = nil
    local v7 = nil
    local v8 = nil
    local v9 = nil
    local u50 = nil
    local u57 = nil
    local u64 = nil
    local u69 = nil

    if FFlagMomentsCreatorFollow then
        local v10
        u24 = useLocalization(u184)
        local useMemo = React.useMemo
        v1 = {u9.creatorId}
        local v11 = useMemo(
            function() -- Line: 225; upvalues: FollowingStore (upval), u9 (val)
                return (FollowingStore.get()).GetIsFollowing((tostring(u9.creatorId)))
            end,
            v1
        )
        u36 = SignalsReact.useSignalState(v11.data) == true
        v6 = SignalsReact.useSignalState(v11.status) == "NotReady"
        v10, v1 = React.useState(false)
        v7 = v10
        u50 = v1
        v10, v1 = React.useState(nil)
        v9 = v10
        u57 = v1
        v10, v1 = React.useState(false)
        v8 = v10
        u64 = v1
        u69 = React.useRef(false)
    end

    local u73, u74 = React.useState(false)
    v1, u79 = ReactOtter.useAnimatedBinding(0)
    local v12 = {u73}

    React.useEffect(
        function() -- Line: 245; upvalues: u79 (val), ReactOtter (upval), u73 (val)
            u79(
                ReactOtter.ease(
                    if not u73 then 0 else 0.6,
                    {
                        duration = if not u73 then 0.03 else 0.05,
                        easingStyle = Enum.EasingStyle.Quad,
                    }
                )
            )
        end,
        v12
    )

    local v13 = React.joinBindings({v5.animationRatio, v1}):map(function(a1) -- Line: 253; types: a1: table
        return 1 - (1 - a1[1]) * (1 - a1[2])
    end)
    v12 = useUsername(u9.creatorId)
    local v14 = useCreatorVerified(u9.creatorId)
    local openProfile = useMomentsHost().openProfile
    local u118 = nil

    if FFlagMomentsCreatorFollow or FFlagMomentsFlushDwellBeforeNavigation then
        u118 = FeedContext.useFeedOptional()
    end

    local useCallback = React.useCallback
    local v15 = if not FFlagMomentsFlushDwellBeforeNavigation then
        {
            openProfile,
            u9.creatorId,
            u9.momentId,
            u9.feedItemId,
            u9.feedSessionId,
        }
    else
        {
            openProfile,
            u118,
            u9.creatorId,
            u9.momentId,
            u9.feedItemId,
            u9.feedSessionId,
        }
    local v16 = useCallback(
        function()
            -- Line: 275
            -- upvalues: openProfile (val), makeFeedActionFields (upval), u9 (val), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval), FFlagMomentsFlushDwellBeforeNavigation (upval), u118 (ref)
            -- upvalues: FFlagMomentsNavigationEvent (upval), NavigationDestinationType (upval)
            if openProfile ~= nil then
                local v1 = makeFeedActionFields(u9.momentId, u9.feedItemId, u9.feedSessionId)

                if v1 ~= nil then
                    fireAnalyticsEvent(EventNames.ProfileCreatorInfoTapped, v1)
                end

                if FFlagMomentsFlushDwellBeforeNavigation and u118 ~= nil then
                    u118.flushView(if not FFlagMomentsNavigationEvent then nil else NavigationDestinationType.CreatorProfile)
                end

                openProfile(u9.creatorId)
            end
        end,
        v15
    )
    local Size_800 = u2.Size.Size_800
    v15 = if not v12 then v12 else if not v14 then v12 else ("%* %*"):format(v12, u178)

    if not FFlagMomentsCreatorFollow then
        u210 = nil
    else
        local useCallback_2 = React.useCallback
        v3 = {u9.creatorId, u9.feedItemId, u9.feedSessionId, u118, u24}
        u210 = useCallback_2(
            function(a1)
                -- Line: 302
                -- upvalues: u69 (ref), u24 (ref), u57 (ref), u50 (ref), u186 (upval), Parent (upval), u9 (val)
                -- upvalues: FollowingStore (upval), GetToastStore (upval), FFlagSocialFollowAttribution (upval)
                -- upvalues: FollowAttribution (upval), u118 (ref), FFlagMomentsCreatorFollowPreference (upval)
                -- upvalues: SignalPreferenceType (upval), SignalActionType (upval)
                -- upvalues: FFlagMomentsHideFollowSuccessToast (upval), FollowingUpdateErrorTypeEnum (upval)
                -- types: a1: boolean
                if u69.current then
                    return
                end

                local u3 = u24
                u69.current = true

                u57(a1)
                u50(true)

                if u186 == nil then
                    u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
                end

                u186:debug("request started creatorId={}", u9.creatorId)

                local success, err = pcall(function()
                    -- Line: 313
                    -- upvalues: u9 (upval), Parent (upval), u186 (upval), FollowingStore (upval), a1 (val)
                    local creatorId = u9.creatorId
                    local Middleware = require(Parent.GenericChallenges).Middleware
                    local v1 = Middleware.createChallengeNetwork(function(a1)
                        -- Line: 126
                        -- upvalues: u186 (upval), Parent (upval), creatorId (val), Middleware (val)
                        if u186 == nil then
                            u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
                        end

                        u186:debug("captcha required creatorId={}", creatorId)

                        local v1 = Middleware.InterceptChallenge(a1)

                        if u186 == nil then
                            u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
                        end

                        u186:debug("captcha opened creatorId={}", creatorId)

                        return v1:andThen(
                            function(a1) -- Line: 130; upvalues: u186 (upval), Parent (upval), creatorId (upval)
                                if u186 == nil then
                                    u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
                                end

                                u186:debug("captcha completed creatorId={}", creatorId)

                                return a1
                            end,
                            function(a1) -- Line: 133; upvalues: u186 (upval), Parent (upval), creatorId (upval)
                                if u186 == nil then
                                    u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
                                end

                                u186:warning("captcha failed creatorId={} error={}", creatorId, (tostring(a1)))
                                error(a1)
                            end
                        )
                    end)

                    if u186 == nil then
                        u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
                    end

                    u186:debug("challenge network ready creatorId={}", u9.creatorId)

                    local v2 = FollowingStore.get()
                    local v3 = if not a1 then
                        v2.Unfollow(tostring(u9.creatorId), v1)
                    else
                        v2.Follow(tostring(u9.creatorId), v1)

                    if u186 == nil then
                        u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
                    end

                    u186:debug("request dispatched creatorId={}", u9.creatorId)

                    return v3
                end)

                if success then
                    return err:andThen(
                        function()
                            -- Line: 336
                            -- upvalues: u69 (upval), u57 (upval), u50 (upval), FFlagSocialFollowAttribution (upval)
                            -- upvalues: a1 (val), FollowAttribution (upval), u9 (upval), u118 (upval)
                            -- upvalues: FFlagMomentsCreatorFollowPreference (upval), SignalPreferenceType (upval)
                            -- upvalues: SignalActionType (upval), u186 (upval), Parent (upval)
                            -- upvalues: FFlagMomentsHideFollowSuccessToast (upval), u3 (val), GetToastStore (upval)
                            u69.current = false
                            u57(nil)
                            u50(false)

                            if FFlagSocialFollowAttribution and a1 then
                                FollowAttribution.reportFollowSuccess({
                                    surface = FollowAttribution.Surface.Moments,
                                    source = FollowAttribution.Source.MomentsFeed,
                                })
                            end

                            local feedItemId = u9.feedItemId

                            if u118 ~= nil then
                                if FFlagMomentsCreatorFollowPreference
                                    or feedItemId ~= nil and feedItemId ~= "" then
                                    local success, err = pcall(function()
                                        -- Line: 351
                                        -- upvalues: FFlagMomentsCreatorFollowPreference (upval), u118 (upval)
                                        -- upvalues: a1 (upval), SignalPreferenceType (upval), u9 (upval)
                                        -- upvalues: feedItemId (val), SignalActionType (upval)
                                        if not FFlagMomentsCreatorFollowPreference then
                                            if feedItemId ~= nil and feedItemId ~= "" then
                                                u118.logAction(
                                                    if not a1 then SignalActionType.RemoveFollow else SignalActionType.AddFollow,
                                                    {itemId = feedItemId, tracingId = u9.feedSessionId},
                                                    {}
                                                )
                                            end

                                            return
                                        end

                                        local logPreference = u118.logPreference
                                        assert(logPreference ~= nil, "Expected preference telemetry when follow preferences are enabled")

                                        local AddFollow = if not a1 then
                                            SignalPreferenceType.RemoveFollow
                                        else
                                            SignalPreferenceType.AddFollow
                                        local v1 = {targetId = tostring(u9.creatorId)}
                                        v1.itemId = if feedItemId == nil then
                                            nil
                                        else
                                            if feedItemId == "" then nil else feedItemId
                                        v1.tracingId = u9.feedSessionId

                                        logPreference(AddFollow, v1)
                                    end)

                                    if not success then
                                        if u186 == nil then
                                            u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
                                        end

                                        u186:warning("preference signal failed creatorId={} error={}", u9.creatorId, (tostring(err)))
                                    end
                                end
                            end

                            if u186 == nil then
                                u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
                            end

                            u186:debug("request succeeded creatorId={}", u9.creatorId)

                            if not FFlagMomentsHideFollowSuccessToast then
                                local followed = if not a1 then u3.unfollowed else u3.followed
                                ;(GetToastStore(false)).triggerToast({text = "", title = followed})
                            end
                        end,
                        function(a1)
                            -- Line: 388
                            -- upvalues: u69 (upval), u57 (upval), u50 (upval), u186 (upval), Parent (upval), u9 (upval)
                            -- upvalues: FollowingUpdateErrorTypeEnum (upval), u3 (val), GetToastStore (upval)
                            u69.current = false
                            u57(nil)
                            u50(false)

                            local v1 = if type(a1) ~= "table" or a1.errorType == nil then
                                "Unknown"
                            else
                                tostring(a1.errorType)
                            local v2 = if type(a1) ~= "table" or a1.responseCode == nil then
                                "Unknown"
                            else
                                tostring(a1.responseCode)

                            if u186 == nil then
                                u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
                            end

                            u186:warning("request failed creatorId={} errorType={} responseCode={}", u9.creatorId, v1, v2)

                            local userNotPassedCaptchaError = if v1
                                ~= FollowingUpdateErrorTypeEnum.Captcha then
                                u3.somethingIsWrong
                            else
                                u3.userNotPassedCaptchaError
                            ;(GetToastStore(false)).triggerToast({text = "", title = userNotPassedCaptchaError})
                        end
                    )
                end

                u69.current = false
                u57(nil)
                u50(false)

                if u186 == nil then
                    u186 = require(Parent.Loggers).Logger:new("Moments.CreatorFollow")
                end

                u186:warning("request setup failed creatorId={} error={}", u9.creatorId, (tostring(err)))

                local somethingIsWrong = u3.somethingIsWrong
                ;(GetToastStore(false)).triggerToast({text = "", title = somethingIsWrong})
            end,
            v3
        )
    end

    if not FFlagMomentsCreatorFollow then
        v2 = nil
    else
        v4 = {u36, u210}
        v2 = React.useCallback(
            function() -- Line: 414; upvalues: u36 (ref), u64 (ref), u210 (val)
                if not u36 then
                    return u210(true)
                end

                u64(true)
            end,
            v4
        )
    end

    if not FFlagMomentsCreatorFollow then
        v3 = nil
    else
        local v17 = {u210}
        v3 = React.useCallback(
            function() -- Line: 424; upvalues: u64 (ref), u210 (val)
                u64(false)
                return u210(false)
            end,
            v17
        )
    end

    v4 = if FFlagMomentsCreatorFollow then if v9 == nil then u36 else not v9 else nil
    local u285 = if not FFlagMomentsCreatorFollow then nil else v6 or v7
    local createElement = React.createElement
    local v18 = {tag = "row align-x-left align-y-center gap-small auto-xy", LayoutOrder = a1.LayoutOrder}
    v18.testId = if FFlagMomentsFlushDwellBeforeNavigation then
        "--moments-creator-attribution"
    else
        if not FFlagLuaAppAddTestIdsForArrow then nil else "--moments-creator-attribution"
    v18.stateLayer = {affordance = StateLayerAffordance.None}
    v18.onActivated = if openProfile == nil then nil else v16

    function v18.onStateChanged(a1) -- Line: 447; upvalues: u74 (val), ControlState (upval)
        local v1 = true

        if a1 ~= ControlState.Pressed then
            v1 = a1 == ControlState.SelectedPressed
        end

        u74(v1)
    end

    local v19 = {}
    local createElement_2 = React.createElement
    local v20 = {
        LayoutOrder = 1,
        Image = getRbxThumb(ThumbnailType.AvatarHeadShot, u9.creatorId, ThumbnailSize.Medium),
        Size = UDim2.fromOffset(Size_800, Size_800),
        radius = Radius.Circle,
        backgroundStyle = v13:map(function(a1)
            -- Line: 458
            -- upvalues: getColorStyleWithTransparency (upval), u2 (val)
            -- types: a1: number
            return getColorStyleWithTransparency(u2.Color.Shift.Shift_300, a1)
        end),
        imageStyle = v13:map(function(a1)
            -- Line: 461
            -- upvalues: getColorStyleWithTransparency (upval), u170 (upval)
            -- types: a1: number
            return getColorStyleWithTransparency(u170, a1)
        end),
    }
    v19.Avatar = createElement_2(ImageWithSkeleton, v20)
    local v21 = if not v15 then
        React.createElement(
            Skeleton,
            {
                LayoutOrder = 2,
                radius = Radius.Medium,
                Size = UDim2.fromOffset(u169.X, u169.Y),
            }
        )
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy text-title-large text-align-x-left text-align-y-center text-truncate-end content-emphasis",
                Text = v15,
                testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--moments-creator-username",
                textStyle = v13:map(function(a1)
                    -- Line: 473
                    -- upvalues: getColorStyleWithTransparency (upval), u2 (val)
                    -- types: a1: number
                    return getColorStyleWithTransparency(u2.Color.Content.Emphasis, a1)
                end),
            }
        )
    v19.Username = v21

    if not FFlagMomentsCreatorFollow or u9.creatorId == getLocalUserId() then
        v21 = nil
    else
        local createElement_5 = React.createElement
        v20 = {
            LayoutOrder = 3,
            tag = "row align-x-center align-y-center size-0-600 auto-x padding-x-small radius-small",
            testId = "moments-creator-follow-button",
            backgroundStyle = v13:map(function(a1)
                -- Line: 486
                -- upvalues: getColorStyleWithTransparency (upval), u2 (val)
                -- types: a1: number
                return getColorStyleWithTransparency(u2.Color.ActionStandard.Background, a1)
            end),
            isDisabled = u285,
            onActivated = v2,
            stroke = {
                Color = u2.Color.Content.Emphasis.Color3,
                Transparency = v13:map(function(a1)
                    -- Line: 493
                    -- upvalues: getColorStyleWithTransparency (upval), u2 (val)
                    -- types: a1: number
                    return getColorStyleWithTransparency(u2.Color.Content.Emphasis, a1).Transparency
                        or 0
                end),
                Thickness = if not u285 then u2.Stroke.Standard else 0,
                BorderStrokePosition = Enum.BorderStrokePosition.Inner,
            },
        }
        local v22 = {}
        local createElement_6 = React.createElement
        local v23 = {
            tag = "auto-xy text-label-small content-system-contrast",
            testId = "moments-creator-follow-button--text",
        }
        local following = if not v4 then u24.follow else u24.following
        v23.Text = following
        v23.textStyle = v13:map(function(a1)
            -- Line: 505
            -- upvalues: getColorStyleWithTransparency (upval), u2 (val), u285 (val)
            -- types: a1: number
            return getColorStyleWithTransparency(u2.Color.System.Contrast, if not u285 then a1 else 1)
        end)
        v22.Label = createElement_6(
            Text,
            v23,
            {
                Loading = if not u285 then
                    nil
                else
                    React.createElement(
                        Loading,
                        {
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            size = IconSize.XSmall,
                        }
                    ),
            }
        )
        v21 = createElement_5(View, v20, v22)
    end

    v19.FollowAction = v21

    if not FFlagMomentsCreatorFollow or not v8 then
        v21 = nil
    else
        v21 = React.createElement(
            UnfollowConfirmationDialog,
            {
                cancelText = u24.cancel,
                creatorUsername = v12 or tostring(u9.creatorId),
                onCancel = function() -- Line: 526; upvalues: u64 (ref)
                    u64(false)
                end,
                onConfirm = v3,
                unfollowText = u24.unfollow,
            }
        )
    end

    v19.UnfollowDialog = v21

    return (createElement(View, v18, v19))
end))