-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.MomentsTabEntry
-- Decompile time: 38.79 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local HttpService = game:GetService("HttpService")
local MomentsCommon = require(Parent.MomentsCommon)
local MomentsTypes = require(Parent.MomentsTypes)
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local SharedFlags = require(Parent.SharedFlags)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RobloxAppEvents = require(Parent.RobloxAppEvents)
local GetDeepLinkStore = require(Moments.Stores.GetDeepLinkStore)

require(Moments.Stores.GetDeepLinkStore.createDeepLinkStore)

local createMomentsStore = require(Moments.Stores.GetMomentsStore.createMomentsStore)
local GetImmersiveChromeStore = require(Moments.Stores.GetImmersiveChromeStore)
local FFlagMomentsEmojiSetsApi = require(Moments.Flags.FFlagMomentsEmojiSetsApi)
local FFlagMomentsFixDeepLinkRefocusStaleNavigation = require(Moments.Flags.FFlagMomentsFixDeepLinkRefocusStaleNavigation)
local useMomentsTabIsVisible = require(Moments.Hooks.useMomentsTabIsVisible)
local consumeEntrySource = require(Moments.Utils.consumeEntrySource)
local logMomentsLayerExposure = MomentsCommon.Utils.logMomentsLayerExposure
local InnerNavigator = require(Moments.Navigation.InnerNavigator)
local MomentSearchProvider = require(Moments.Components.MomentSearch.MomentSearchProvider)
local FFlagMomentsSearchInterface = require(Moments.Flags.FFlagMomentsSearchInterface)
local MomentsHostShell = require(Moments.Components.MomentsHostShell)

require(Moments.MomentsHostContext)

local useResetTeleportingOnGameLeave = require(Moments.Hooks.useResetTeleportingOnGameLeave)
local getExperienceDetailsSheetStore = require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore)
local MomentsGetMomentsReactionsStore = require(Parent.DataHydration.MomentsGetMomentsReactionsStore)
local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local FunnelEventNames = Analytics.FunnelEventNames
local SessionManager = Analytics.SessionManager
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent
local fireFunnelAnalyticsEvent = Analytics.fireFunnelAnalyticsEvent
local MomentsSurfaceLoadManager = MomentsCommon.Performance.MomentsSurfaceLoadManager
local useMomentsGating = MomentsCommon.Hooks.useMomentsGating
local canRenderNativeMoments = MomentsCommon.canRenderNativeMoments
local u116 = {}
local FFlagMomentsCreateAvatarPosts = SharedFlags.FFlagMomentsCreateAvatarPosts
local FFlagMomentsAvatarLookTryOn = SharedFlags.FFlagMomentsAvatarLookTryOn
local FFlagMomentsCommentDeepLinks = SharedFlags.FFlagMomentsCommentDeepLinks
local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType
local getActiveRoutes = Navigation.getActiveRoutes

local function normalizeDeepLinkedMomentId(a1) -- Line: 100
    if type(a1) == "string" and a1 ~= "" then
        return a1
    end

    if type(a1) == "number" then
        return (tostring(a1))
    end

    return nil
end

local function getMomentIdFromLaunchData(a1) -- Line: 109; upvalues: HttpService (val)
    if type(a1) == "string" and a1 ~= "" then
        local success, err = pcall(function() -- Line: 114; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONDecode(a1)
        end)

        if success and type(err) == "table" then
            local postId = err.postId

            if type(postId) == "string" and postId ~= "" then
                return postId
            end

            if type(postId) == "number" then
                return (tostring(postId))
            end

            return nil
        end

        return nil
    end

    return nil
end

local function normalizeTargetIdType(a1) -- Line: 124; upvalues: ShareLinkTargetIdType (val)
    if a1 == ShareLinkTargetIdType.FeedItemId then
        return ShareLinkTargetIdType.FeedItemId
    end

    return nil
end

local function getTargetIdTypeFromLaunchData(a1)
    -- Line: 128
    -- upvalues: HttpService (val), ShareLinkTargetIdType (val)
    if type(a1) == "string" and a1 ~= "" then
        local success, err = pcall(function() -- Line: 133; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONDecode(a1)
        end)

        if success and type(err) == "table" then
            if err.targetIdType == ShareLinkTargetIdType.FeedItemId then
                return ShareLinkTargetIdType.FeedItemId
            end

            return nil
        end

        return nil
    end

    return nil
end

local function getDeepLinkedMomentIdFromParams(a1) -- Line: 143; upvalues: getMomentIdFromLaunchData (val)
    local v1

    if type(a1) ~= "table" then
        return nil
    end

    local extraProps = a1.extraProps

    if type(extraProps) == "table" then
        local postId = extraProps.postId
        v1 = if type(postId) ~= "string" then
            if type(postId) ~= "number" then nil else tostring(postId)
        else
            if postId == "" then
                if type(postId) ~= "number" then nil else tostring(postId)
            else
                postId

        if v1 ~= nil then
            return v1
        end

        v1 = getMomentIdFromLaunchData(extraProps.launchData)

        if v1 ~= nil then
            return v1
        end
    end

    local postId_2 = a1.postId
    v1 = if type(postId_2) ~= "string" then
        if type(postId_2) ~= "number" then nil else tostring(postId_2)
    else
        if postId_2 == "" then
            if type(postId_2) ~= "number" then nil else tostring(postId_2)
        else
            postId_2

    if v1 ~= nil then
        return v1
    end

    return (getMomentIdFromLaunchData(a1.launchData))
end

local function getDeepLinkedMomentTargetIdTypeFromParams(a1)
    -- Line: 169
    -- upvalues: ShareLinkTargetIdType (val), getMomentIdFromLaunchData (val), getTargetIdTypeFromLaunchData (val)
    if type(a1) ~= "table" then
        return nil
    end

    local extraProps = a1.extraProps

    if type(extraProps) == "table" then
        local postId = extraProps.postId

        if (if type(postId) ~= "string" then
            if type(postId) ~= "number" then nil else tostring(postId)
        else
            if postId == "" then
                if type(postId) ~= "number" then nil else tostring(postId)
            else
                postId)
            ~= nil then
            if extraProps.targetIdType == ShareLinkTargetIdType.FeedItemId then
                return ShareLinkTargetIdType.FeedItemId
            end

            return nil
        end

        if getMomentIdFromLaunchData(extraProps.launchData) ~= nil then
            return (getTargetIdTypeFromLaunchData(extraProps.launchData))
        end
    end

    local postId_2 = a1.postId

    if (if type(postId_2) ~= "string" then
        if type(postId_2) ~= "number" then nil else tostring(postId_2)
    else
        if postId_2 == "" then
            if type(postId_2) ~= "number" then nil else tostring(postId_2)
        else
            postId_2)
        == nil then
        return (getTargetIdTypeFromLaunchData(a1.launchData))
    end

    if a1.targetIdType == ShareLinkTargetIdType.FeedItemId then
        return ShareLinkTargetIdType.FeedItemId
    end

    return nil
end

local function getCommentsTargetFromTable(a1) -- Line: 192
    local commentId_2

    if type(a1) ~= "table" then
        return nil
    end

    if (if type(a1.commentId) ~= "string" then
            nil
        else
            if a1.commentId == "" then nil else a1.commentId)
            == nil
        and a1.openComments ~= true then
        return nil
    end

    return {commentId = commentId_2}
end

local function getCommentsTargetFromLaunchData(a1)
    -- Line: 203
    -- upvalues: HttpService (val), getCommentsTargetFromTable (val)
    if type(a1) == "string" and a1 ~= "" then
        local success, err = pcall(function() -- Line: 208; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONDecode(a1)
        end)

        if success then
            return (getCommentsTargetFromTable(err))
        end

        return nil
    end

    return nil
end

local function getDeepLinkedCommentsTargetFromParams(a1)
    -- Line: 215
    -- upvalues: getCommentsTargetFromTable (val), getMomentIdFromLaunchData (val), HttpService (val)
    if type(a1) ~= "table" then
        return nil
    end

    local extraProps = a1.extraProps

    if type(extraProps) == "table" then
        local postId = extraProps.postId

        if (if type(postId) ~= "string" then
            if type(postId) ~= "number" then nil else tostring(postId)
        else
            if postId == "" then
                if type(postId) ~= "number" then nil else tostring(postId)
            else
                postId)
            ~= nil then
            return (getCommentsTargetFromTable(extraProps))
        end

        if getMomentIdFromLaunchData(extraProps.launchData) ~= nil then
            local launchData = extraProps.launchData

            if type(launchData) == "string" and launchData ~= "" then
                local success, err = pcall(function() -- Line: 208; upvalues: HttpService (upval), launchData (val)
                    return HttpService:JSONDecode(launchData)
                end)

                if success then
                    return (getCommentsTargetFromTable(err))
                end

                return nil
            end

            return nil
        end
    end

    local postId_2 = a1.postId

    if (if type(postId_2) ~= "string" then
        if type(postId_2) ~= "number" then nil else tostring(postId_2)
    else
        if postId_2 == "" then
            if type(postId_2) ~= "number" then nil else tostring(postId_2)
        else
            postId_2)
        ~= nil then
        return (getCommentsTargetFromTable(a1))
    end

    local launchData_2 = a1.launchData

    if type(launchData_2) == "string" and launchData_2 ~= "" then
        local success_2, err_2 = pcall(function() -- Line: 208; upvalues: HttpService (upval), launchData_2 (val)
            return HttpService:JSONDecode(launchData_2)
        end)

        if success_2 then
            return (getCommentsTargetFromTable(err_2))
        end

        return nil
    end

    return nil
end

local function getCommentsTargetKey(a1) -- Line: 239
    if a1 == nil then
        return ""
    end

    return ((":comments:%*"):format(a1.commentId or ""))
end

local function getDeepLinkRequestFromNavigationParams(a1, a2)
    -- Line: 253
    -- upvalues: FFlagMomentsCommentDeepLinks (val), getDeepLinkedMomentIdFromParams (val)
    -- upvalues: getDeepLinkedMomentTargetIdTypeFromParams (val), getDeepLinkedCommentsTargetFromParams (val)
    -- types: a2: string
    if a1 and a1.getParam then
        local v1
        local v2 = {
            extraProps = a1.getParam("extraProps"),
            postId = a1.getParam("postId"),
            targetIdType = a1.getParam("targetIdType"),
            launchData = a1.getParam("launchData"),
            commentId = if not FFlagMomentsCommentDeepLinks then nil else a1.getParam("commentId"),
            openComments = if not FFlagMomentsCommentDeepLinks then nil else a1.getParam("openComments"),
        }
        local v3 = getDeepLinkedMomentIdFromParams(v2)

        if v3 == nil then
            return nil
        end

        local v4 = getDeepLinkedMomentTargetIdTypeFromParams(v2)

        return {
            momentId = v3,
            targetIdType = v4,
            commentsTarget = if not FFlagMomentsCommentDeepLinks then nil else getDeepLinkedCommentsTargetFromParams(v2),
            key = ("%*:params:%*:%*:%*:%*:%*%*"):format(a2, tostring(v2.extraProps), tostring(v2.postId), tostring(v2.launchData), v3, tostring(v4), if v1 ~= nil then (":comments:%*"):format(v1.commentId or "") else ""),
        }
    end

    return nil
end

local function getDeepLinkRequestFromNavigationState(a1, a2)
    -- Line: 283
    -- upvalues: getActiveRoutes (val), getDeepLinkedMomentIdFromParams (val)
    -- upvalues: getDeepLinkedMomentTargetIdTypeFromParams (val), FFlagMomentsCommentDeepLinks (val)
    -- upvalues: getDeepLinkedCommentsTargetFromParams (val)
    -- types: a2: string
    local v1, v2, v3, v4
    local v5 = getActiveRoutes(a1)

    for i = #v5, 1, -1 do
        v1 = v5[i]
        v2 = getDeepLinkedMomentIdFromParams(v1.params)

        if v2 ~= nil then
            v3 = getDeepLinkedMomentTargetIdTypeFromParams(v1.params)
            return {
                momentId = v2,
                targetIdType = v3,
                commentsTarget = if not FFlagMomentsCommentDeepLinks then
                    nil
                else
                    getDeepLinkedCommentsTargetFromParams(v1.params),
                key = ("%*:state:%*:%*:%*:%*%*"):format(a2, tostring(v1.key), tostring(v1.params), v2, tostring(v3), if v4 ~= nil then (":comments:%*"):format(v4.commentId or "") else ""),
            }
        end
    end

    return nil
end

local function getDeepLinkRequest(a1)
    -- Line: 307
    -- upvalues: getDeepLinkRequestFromNavigationParams (val), getDeepLinkRequestFromNavigationState (val)
    local v1, v2
    local v3 = a1
    local v4 = 0

    while v3 ~= nil do
        v1 = tostring(v4)
        v2 = getDeepLinkRequestFromNavigationParams(v3, v1)
            or getDeepLinkRequestFromNavigationState(v3.state, v1)

        if v2 ~= nil then
            return v2
        end

        if not v3._dangerouslyGetParent then
            break
        end

        v3 = v3._dangerouslyGetParent()
        v4 = v4 + 1
    end

    return nil
end

local function seedDeepLinkedMoment(a1, a2, a3, a4) -- Line: 328; types: a2: string, a3: string?
    a1.setDeepLinkedMoment(a2, a3, a4)
end

local function SearchProviderLifecycle(a1)
    -- Line: 338
    -- upvalues: Moments (val), React (val), MomentSearchProvider (val)
    -- types: a1: table
    local createMomentSearchProvider = require(Moments.Components.MomentSearch.createMomentSearchProvider)
    local u15 = (require(Moments.Stores.GetMomentsStore.MomentsSessionContext)).useMomentsSession()
    local u19 = React.useRef(nil)

    if a1.provider == nil and u19.current == nil then
        u19.current = createMomentSearchProvider({
            getSessionId = function() -- Line: 348; upvalues: u15 (val)
                return u15.getMomentsSessionId(false)
            end,
        })
    end

    React.useEffect(
        function() -- Line: 353; upvalues: u19 (val)
            return function() -- Line: 354; upvalues: u19 (upval)
                if u19.current ~= nil then
                    u19.current.dispose()

                    u19.current = nil
                end
            end
        end,
        {}
    )

    local createElement = React.createElement
    local Provider = MomentSearchProvider.Provider
    local v1 = {}
    local provider = a1.provider or u19.current
    v1.value = provider

    return createElement(Provider, v1, a1.children)
end

local function MomentsTabEntry(a1)
    -- Line: 366
    -- upvalues: React (val), createMomentsStore (val), useResetTeleportingOnGameLeave (val), getDeepLinkRequest (val)
    -- upvalues: GetDeepLinkStore (val), FFlagMomentsCommentDeepLinks (val), RobloxAppEvents (val), AppPage (val)
    -- upvalues: consumeEntrySource (val), Moments (val), logMomentsLayerExposure (val), FFlagMomentsEmojiSetsApi (val)
    -- upvalues: MomentsGetMomentsReactionsStore (val), fireAnalyticsEvent (val), EventNames (val), Analytics (val)
    -- upvalues: u116 (val), SessionManager (val), FunnelEventNames (val), fireFunnelAnalyticsEvent (val)
    -- upvalues: MomentsSurfaceLoadManager (val), getExperienceDetailsSheetStore (val), GetImmersiveChromeStore (val)
    -- upvalues: RoactNavigation (val), FFlagMomentsFixDeepLinkRefocusStaleNavigation (val)
    -- upvalues: useMomentsTabIsVisible (val), FFlagMomentsCreateAvatarPosts (val), FFlagMomentsAvatarLookTryOn (val)
    -- upvalues: useMomentsGating (val), canRenderNativeMoments (val), MomentsHostShell (val)
    -- upvalues: FFlagMomentsSearchInterface (val), SearchProviderLifecycle (val), InnerNavigator (val)
    -- types: a1: table
    local u4 = React.useRef(a1)
    u4.current = a1
    local u8 = React.useRef(false)
    local u12 = React.useRef(false)
    local u16 = React.useRef(nil)

    if u16.current == nil then
        u16.current = createMomentsStore()
    end

    useResetTeleportingOnGameLeave()

    local u25 = React.useRef(nil)
    local u29 = React.useRef({})
    local v1 = getDeepLinkRequest(a1.navigation)
    local momentId = if v1 == nil then nil else v1.momentId
    local key = if v1 == nil then nil else v1.key

    if momentId ~= nil and u25.current ~= key then
        local v2 = GetDeepLinkStore()
        v2.setDeepLinkedMoment(momentId, if v1 == nil then nil else v1.targetIdType, if not FFlagMomentsCommentDeepLinks then nil else if v1 == nil then nil else v1.commentsTarget)

        u25.current = key
    end

    local useEffect = React.useEffect
    local v3 = {key, momentId, a1.navigation}

    useEffect(
        function() -- Line: 405; upvalues: momentId (val), u12 (val), RobloxAppEvents (upval), AppPage (upval)
            if momentId ~= nil and u12.current then
                RobloxAppEvents.ReloadPage:fire(AppPage.Moments)
            end

            u12.current = true
        end,
        v3
    )

    local u129 = React.useCallback(
        function()
            -- Line: 412
            -- upvalues: u8 (val), u16 (val), consumeEntrySource (upval), u4 (val), u29 (val), Moments (upval)
            -- upvalues: logMomentsLayerExposure (upval), FFlagMomentsEmojiSetsApi (upval)
            -- upvalues: MomentsGetMomentsReactionsStore (upval), fireAnalyticsEvent (upval), EventNames (upval)
            -- upvalues: Analytics (upval), u116 (upval), SessionManager (upval), FunnelEventNames (upval)
            -- upvalues: fireFunnelAnalyticsEvent (upval)
            if u8.current then
                return
            end

            u8.current = true
            local current = u16.current
            local v1 = consumeEntrySource(u4.current.navigation, u29.current)

            current.resetSession()
            current.setSessionSource(v1)

            if require(Moments.Flags.FFlagMomentsCTAIxpEnabled) then
                logMomentsLayerExposure(require(Moments.Flags.FStringMomentsCTAIxpLayer))
            end

            if require(Moments.Flags.FFlagMomentsCreatorAttributionIxpEnabled) then
                logMomentsLayerExposure(require(Moments.Flags.FStringMomentsCreatorAttributionIxpLayer))
            end

            if require(Moments.Flags.FFlagMomentsFeedIxpEnabled) then
                logMomentsLayerExposure(require(Moments.Flags.FStringMomentsFeedIxpLayer))
            end

            if require(Moments.Flags.FFlagMomentsReactionsIxpEnabled) then
                logMomentsLayerExposure(require(Moments.Flags.FStringMomentsReactionsIxpLayer))
            end

            if require(Moments.Flags.FFlagMomentsSearchIxpEnabled) then
                logMomentsLayerExposure(require(Moments.Flags.FStringMomentsSearchIxpLayer))
            end

            if FFlagMomentsEmojiSetsApi then
                local getAndFetchEmojiSets = MomentsGetMomentsReactionsStore(false).getAndFetchEmojiSets
                assert(getAndFetchEmojiSets ~= nil, "expected getAndFetchEmojiSets when FFlagMomentsEmojiSetsApi is on")
                getAndFetchEmojiSets()
            end

            fireAnalyticsEvent(
                EventNames.TapMomentsTab,
                {moments_session_id = current.getMomentsSessionId(false), source = v1}
            )

            Analytics.reportMomentsSessionStarted(v1)

            local v2 = Analytics.createMomentsSessionHeartbeat()
            u116[current.getMomentsSessionId(false)] = v2

            v2.start(v1)

            local v3 = SessionManager.startSession(FunnelEventNames.FunnelTypes.AppNavigation)
            fireFunnelAnalyticsEvent(FunnelEventNames.FunnelTypes.AppNavigation, FunnelEventNames.AppNavigationSteps.AppLaunched, v3)
        end,
        {}
    )
    local u134 = React.useCallback(
        function()
            -- Line: 470
            -- upvalues: u8 (val), MomentsSurfaceLoadManager (upval), getExperienceDetailsSheetStore (upval), u16 (val)
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), u116 (upval), Analytics (upval)
            -- upvalues: SessionManager (upval), FunnelEventNames (upval)
            if not u8.current then
                return
            end

            u8.current = false
            MomentsSurfaceLoadManager.abort("blur")
            getExperienceDetailsSheetStore(false).close()

            local current = u16.current
            local v1 = os.clock() - current.getSessionStartTime(false)

            fireAnalyticsEvent(
                EventNames.MomentsSessionEnded,
                {
                    moments_session_id = current.getMomentsSessionId(false),
                    source = current.getSessionSource(false),
                    duration_seconds = tostring((math.floor(v1))),
                }
            )

            local v2 = current.getMomentsSessionId(false)
            local v3 = u116[v2]

            if v3 then
                v3.stop()

                u116[v2] = nil
            end

            Analytics.reportMomentsSessionEnded(current.getSessionSource(false))
            SessionManager.endSession(FunnelEventNames.FunnelTypes.AppNavigation)
        end,
        {}
    )
    local u139 = React.useCallback(
        function() -- Line: 502; upvalues: GetImmersiveChromeStore (upval), u4 (val)
            GetImmersiveChromeStore(false).setOverlayCovering(false)

            local onTabFocused = u4.current.onTabFocused

            if onTabFocused then
                onTabFocused()
            end
        end,
        {}
    )
    local v4 = {u129, u134, u139}

    React.useEffect(
        function()
            -- Line: 516
            -- upvalues: a1 (val), u129 (val), u139 (val), u134 (val), RoactNavigation (upval)
            -- upvalues: FFlagMomentsFixDeepLinkRefocusStaleNavigation (upval), u4 (val), getDeepLinkRequest (upval)
            -- upvalues: u25 (val), GetDeepLinkStore (upval), FFlagMomentsCommentDeepLinks (upval)
            -- upvalues: RobloxAppEvents (upval), AppPage (upval)
            local navigation = a1.navigation

            if navigation and navigation.addListener then
                u129()
                u139()

                local u12 = navigation.addListener(
                    RoactNavigation.Events.DidFocus,
                    function()
                        -- Line: 529
                        -- upvalues: FFlagMomentsFixDeepLinkRefocusStaleNavigation (upval), u4 (upval), navigation (val)
                        -- upvalues: getDeepLinkRequest (upval), u25 (upval), GetDeepLinkStore (upval)
                        -- upvalues: FFlagMomentsCommentDeepLinks (upval), RobloxAppEvents (upval), AppPage (upval)
                        -- upvalues: u129 (upval), u139 (upval)
                        local navigation_2 = if not FFlagMomentsFixDeepLinkRefocusStaleNavigation then
                            navigation
                        else
                            u4.current.navigation
                        local v1 = getDeepLinkRequest(navigation_2)
                        local v2 = false

                        if v1 ~= nil then
                            v2 = u25.current == v1.key
                        end

                        if v1 ~= nil and not v2 then
                            (GetDeepLinkStore()).setDeepLinkedMoment(v1.momentId, v1.targetIdType, if not FFlagMomentsCommentDeepLinks then nil else v1.commentsTarget)

                            u25.current = v1.key
                            RobloxAppEvents.ReloadPage:fire(AppPage.Moments)
                        end

                        u129()
                        u139()
                    end
                )
                local u18 = navigation.addListener(
                    RoactNavigation.Events.WillBlur,
                    function() -- Line: 551; upvalues: u134 (upval)
                        u134()
                    end
                )

                return function() -- Line: 555; upvalues: u134 (upval), u12 (val), u18 (val)
                    u134()
                    u12.remove()
                    u18.remove()
                end
            end

            u129()
            u139()

            return function() -- Line: 521; upvalues: u134 (upval)
                u134()
            end
        end,
        v4
    )

    local u150 = useMomentsTabIsVisible()
    local v5 = {u150, u139}

    React.useEffect(
        function() -- Line: 570; upvalues: u150 (val), u139 (val)
            if u150 then
                u139()
            end
        end,
        v5
    )

    local useMemo = React.useMemo
    v5 = {
        a1.openProfile,
        a1.openOwnMoments,
        if not FFlagMomentsCreateAvatarPosts then nil else a1.openAvatarMomentsCreation,
        a1.openMomentsFeedReport,
        a1.openMomentCommentReport,
        a1.openBlockUser,
        if not FFlagMomentsAvatarLookTryOn then nil else a1.openAvatarLookTryOn,
    }
    local v6 = useMemo(
        function()
            -- Line: 580
            -- upvalues: a1 (val), GetImmersiveChromeStore (upval), FFlagMomentsCreateAvatarPosts (upval)
            -- upvalues: FFlagMomentsAvatarLookTryOn (upval)
            local openProfile = a1.openProfile
            local openOwnMoments = a1.openOwnMoments

            return {
                openProfile = if not openProfile then
                    nil
                else
                    function(a1)
                        -- Line: 585
                        -- upvalues: GetImmersiveChromeStore (upval), openProfile (val)
                        -- types: a1: number
                        GetImmersiveChromeStore(false).setOverlayCovering(true)
                        openProfile(a1)
                    end,
                openOwnMoments = if not openOwnMoments then
                    nil
                else
                    function() -- Line: 591; upvalues: GetImmersiveChromeStore (upval), openOwnMoments (val)
                        GetImmersiveChromeStore(false).setOverlayCovering(true)
                        openOwnMoments()
                    end,
                openAvatarMomentsCreation = if not FFlagMomentsCreateAvatarPosts then nil else a1.openAvatarMomentsCreation,
                openMomentsFeedReport = a1.openMomentsFeedReport,
                openAvatarLookTryOn = if not FFlagMomentsAvatarLookTryOn then nil else a1.openAvatarLookTryOn,
                openMomentCommentReport = a1.openMomentCommentReport,
                openBlockUser = a1.openBlockUser,
            }
        end,
        v5
    )

    if not canRenderNativeMoments((useMomentsGating())) then
        return nil
    end

    return React.createElement(
        MomentsHostShell,
        {
            sessionStore = u16.current,
            openProfile = v6.openProfile,
            openOwnMoments = v6.openOwnMoments,
            openAvatarMomentsCreation = if not FFlagMomentsCreateAvatarPosts then nil else v6.openAvatarMomentsCreation,
            openMomentsFeedReport = v6.openMomentsFeedReport,
            openAvatarLookTryOn = if not FFlagMomentsAvatarLookTryOn then nil else v6.openAvatarLookTryOn,
            openMomentCommentReport = v6.openMomentCommentReport,
            openBlockUser = v6.openBlockUser,
        },
        if not FFlagMomentsSearchInterface then
            React.createElement(
                InnerNavigator,
                {navigation = a1.navigation}
            )
        else
            React.createElement(
                SearchProviderLifecycle,
                {provider = a1.searchProvider},
                {
                    Navigator = React.createElement(
                        InnerNavigator,
                        {navigation = a1.navigation}
                    ),
                }
            )
    )
end

local v1 = React.Component:extend("MomentsTabEntryScreen")

function v1.render(a1) -- Line: 656; upvalues: React (val), MomentsTabEntry (val)
    return React.createElement(MomentsTabEntry, a1.props)
end

v1.router = InnerNavigator.router

return v1