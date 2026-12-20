-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.ExperienceDetailsFullPage
-- Decompile time: 16.45 ms

local GameDetail = script:FindFirstAncestor("GameDetail")
local Parent = GameDetail.Parent
local isTenFootInterface = require(Parent.AppCommonLib).isTenFootInterface
local FFlagSduiEdpRenderStarted = require(GameDetail.Flags.FFlagSduiEdpRenderStarted)
local ExperienceDetailsPageUtils = require(script.Parent.ExperienceDetailsPageUtils)
local ExperienceDetailsPageConstants = require(script.Parent.ExperienceDetailsPageConstants)
local ExperienceDetailsPageScopeFields = require(script.Parent.ExperienceDetailsPageScopeFields)
local fetchExperienceDetailsPage = require(script.Parent.fetchExperienceDetailsPage)
local getExperienceDetailsPageKey = require(script.Parent.getExperienceDetailsPageKey)
local removeGameDetailSessionIfDeparted = require(script.Parent.removeGameDetailSessionIfDeparted)
local useEdpFunctionallyReadyLogger = require(script.Parent.useEdpFunctionallyReadyLogger)
local createExperienceDetailsPageTimer = require(script.Parent.createExperienceDetailsPageTimer)
local ExperienceDetailsFallbackBannerImage = require(script.Parent.Fallback.ExperienceDetailsFallbackBannerImage)
local ExperienceDetailsFallbackFeed = require(script.Parent.Fallback.ExperienceDetailsFallbackFeed)
local ExperienceDetailsPersistentActionBar = require(script.Parent.ExperienceDetailsPersistentActionBar)

require(Parent.Navigation)

local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useTokens = Foundation.Hooks.useTokens
local AppSessionService = (require(Parent.RoactServiceTags)).AppSessionService
local useNavigation = require(Parent.Navigation).useNavigation
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local DetailsPageLayout = require(Parent.AppBlox).DetailsPageLayout
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DataHydration = require(Parent.DataHydration)
local Responsive = require(Parent.Responsive)
local useGetCurrentLegacyRoute = require(Parent.DiscoveryRouting).useGetCurrentLegacyRoute
local EDPTTIConstants = (require(Parent.GameDetailTelemetry)).EDPTTIConstants
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local SduiSurfaceLoadTimeTracker = SduiSharedUtilities.SduiSurfaceLoadTimeTracker
local usePageScopeRef = SduiSharedUtilities.usePageScopeRef
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local UiStatus = SduiSharedUtilities.UiStatus
local usePublishContainerWidth = SduiSharedUtilities.usePublishContainerWidth
local useUiStatus = SduiSharedUtilities.useUiStatus
local FilterPlayWithReward = ExperienceDetailsPageScopeFields.FilterPlayWithReward
local IsTenFoot = ExperienceDetailsPageScopeFields.IsTenFoot
local CompositionTags = require(Parent.AppComposition).CompositionTags
local SharedFlags = require(Parent.SharedFlags)
local FFlagEDPTTIParityDefinitions = SharedFlags.FFlagEDPTTIParityDefinitions
local FFlagSduiPageEntryUseSharedHooks = SharedFlags.FFlagSduiPageEntryUseSharedHooks
local FFlagSduiContainerQueries = SharedFlags.FFlagSduiContainerQueries
local u144 = game:DefineFastFlag("SduiEdpPageScopeIsTenFoot", false)
local FFlagLuaAppMediaGalleryGamepadSupport = SharedFlags.FFlagLuaAppMediaGalleryGamepadSupport
local FFlagLuaAppEdpDirectionalGradientMidTransparency = SharedFlags.FFlagLuaAppEdpDirectionalGradientMidTransparency
local FFlagEnableSplitPaneEDPFix = SharedFlags.FFlagEnableSplitPaneEDPFix
local u153 = game:DefineFastInt("EdpBannerAspectRatioTenths", 0)
local u159 = game:DefineFastInt("EdpFullBleedOverlapOffset", 180)
local u165 = game:DefineFastInt("EdpGradientTopBleedOffset", 120)
local u171 = game:DefineFastInt("EdpBannerBottomVisiblePercent", 20)
local u177 = game:DefineFastInt("EdpDirectionalFullBleedOverlapOffset", 195)
local u183 = game:DefineFastInt("EdpDirectionalBannerBottomVisiblePercent", 50)
local u189 = game:DefineFastInt("EdpDirectionalGradientMidTransparencyHundredths", 12)
local u190 = {
    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
}

return React.memo(function(a1)
    -- Line: 81
    -- upvalues: GameDetail (val), ExperienceDetailsPageUtils (val), getExperienceDetailsPageKey (val), React (val)
    -- upvalues: usePageScopeRef (val), FFlagEDPTTIParityDefinitions (val), createExperienceDetailsPageTimer (val)
    -- upvalues: EDPTTIConstants (val), SduiSurfaceLoadTimeTracker (val), getSduiClientPageScope (val)
    -- upvalues: FFlagSduiEdpRenderStarted (val), useEdpFunctionallyReadyLogger (val), useNavigation (val)
    -- upvalues: useRoactService (val), AppSessionService (val), useTokens (val), useGetCurrentLegacyRoute (val)
    -- upvalues: FilterPlayWithReward (val), u144 (val), IsTenFoot (val), isTenFootInterface (val)
    -- upvalues: removeGameDetailSessionIfDeparted (val), fetchExperienceDetailsPage (val), useUiStatus (val)
    -- upvalues: UiStatus (val), DataHydration (val), FFlagSduiContainerQueries (val), usePublishContainerWidth (val)
    -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (val), Responsive (val), FFlagEnableSplitPaneEDPFix (val)
    -- upvalues: ExperienceDetailsPageScopeFields (val), DetailsPageLayout (val), u190 (val), u153 (val), u177 (val)
    -- upvalues: u159 (val), u165 (val), FFlagLuaAppEdpDirectionalGradientMidTransparency (val), u189 (val), u183 (val)
    -- upvalues: u171 (val), SduiFeatureEntryPoint (val), AppPage (val), ExperienceDetailsPageConstants (val)
    -- upvalues: ExperienceDetailsFallbackBannerImage (val), Foundation (val), SduiPageEntryPoint (val)
    -- upvalues: FFlagSduiPageEntryUseSharedHooks (val), CompositionTags (val), ExperienceDetailsFallbackFeed (val)
    -- upvalues: ExperienceDetailsPersistentActionBar (val)
    local useExperienceDetailsFocusNavigation = require(GameDetail.FocusNavigation.useExperienceDetailsFocusNavigation)
    local u9 = ExperienceDetailsPageUtils.getUniverseId(a1)
    local u12 = getExperienceDetailsPageKey(u9)
    local v1 = React.useRef(nil)

    usePageScopeRef(u12)

    local u24 = React.useMemo(
        function()
            -- Line: 89
            -- upvalues: ExperienceDetailsPageUtils (upval), a1 (val), FFlagEDPTTIParityDefinitions (upval)
            -- upvalues: createExperienceDetailsPageTimer (upval), u12 (val), EDPTTIConstants (upval)
            -- upvalues: SduiSurfaceLoadTimeTracker (upval), getSduiClientPageScope (upval)
            local v1 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "pageTimer")
            local v2 = if not FFlagEDPTTIParityDefinitions then
                v1
                    or SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
                        u12,
                        {
                            manualSurfaceReady = true,
                            eventName = EDPTTIConstants.EDP_TTI_EVENT_NAME,
                            metadata = {
                                page = "Untracked",
                                category = EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_FULL_PAGE,
                            },
                        }
                    )
            else
                v1
                    or createExperienceDetailsPageTimer(
                        u12,
                        {
                            page = "Untracked",
                            category = EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_FULL_PAGE,
                        }
                    )

            getSduiClientPageScope(u12).set(SduiSurfaceLoadTimeTracker.SURFACE_LOAD_TIME_PAGE_SCOPE_KEY, v2)

            return v2
        end,
        {}
    )

    if FFlagSduiEdpRenderStarted then
        u24.logRenderStarted()
    end

    useEdpFunctionallyReadyLogger(u24, u9)

    local u35 = useNavigation()
    local u38 = useRoactService(AppSessionService)
    local v2 = useTokens()
    local u42 = useGetCurrentLegacyRoute()
    local u48 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "referralSource")
    local u53 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "experienceJoinData")
    local u58 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "placeIdOverride")
    local v3 = {u12, u48, u53, u58}

    React.useEffect(
        function()
            -- Line: 127
            -- upvalues: getSduiClientPageScope (upval), u12 (val), u48 (val), u53 (val), u58 (val)
            -- upvalues: FilterPlayWithReward (upval), u144 (upval), IsTenFoot (upval), isTenFootInterface (upval)
            local v1 = getSduiClientPageScope(u12)
            v1.set("referralSource", u48)
            v1.set("experienceJoinData", u53)
            v1.set("placeId", u58)
            v1.set("launchSource", "ExperienceDetailsPage")
            v1.set(FilterPlayWithReward, nil)

            if u144 then
                v1.set(IsTenFoot, isTenFootInterface())
            end
        end,
        v3
    )

    v3 = {u35, u38, u42}
    local v4 = React.useCallback(
        function() -- Line: 140; upvalues: u42 (val), u35 (val), removeGameDetailSessionIfDeparted (upval), u38 (val)
            local v1 = u42()
            u35.goBack()
            removeGameDetailSessionIfDeparted(u38, v1)
        end,
        v3
    )
    local v5 = {u9, u24}

    React.useEffect(
        function() -- Line: 152; upvalues: u9 (val), u24 (val), fetchExperienceDetailsPage (upval)
            if u9 and u24 then
                fetchExperienceDetailsPage(u9, u24)
            end
        end,
        v5
    )

    local u86 = useUiStatus(u12)
    local v6 = {u86, u9}

    React.useEffect(
        function() -- Line: 159; upvalues: u86 (val), UiStatus (upval), u9 (val), DataHydration (upval)
            if u86 == UiStatus.Error and u9 then
                DataHydration.Game.getGameInfoStore(false).getAndFetchGameInfo(
                    u9,
                    function(a1) -- Line: 163
                        local v1 = true

                        if a1 ~= nil then
                            v1 = a1.creator == nil
                        end

                        return v1
                    end
                )

                DataHydration.Game.getAgeRecommendationStore(false).getAndFetchAgeRecommendation(u9)
            end
        end,
        v6
    )

    v6 = {u9, u24}
    v3 = React.useCallback(
        function() -- Line: 170; upvalues: u9 (val), u24 (val), fetchExperienceDetailsPage (upval)
            if u9 and u24 then
                fetchExperienceDetailsPage(u9, u24, true)
            end
        end,
        v6
    )
    v5 = useExperienceDetailsFocusNavigation(v4)
    v6 = if not FFlagSduiContainerQueries then v5 else usePublishContainerWidth(u12, v5)
    local v7 = if not FFlagLuaAppMediaGalleryGamepadSupport then
        Responsive.usePreferredInput() == Responsive.Input.Directional
    else
        Responsive.useLastInput() == Responsive.Input.Directional
    local u134 = if not FFlagEnableSplitPaneEDPFix then nil else a1.hideCloseButtonOnHeader == true

    if FFlagEnableSplitPaneEDPFix then
        local v8 = {u12, u134}
        React.useEffect(
            function()
                -- Line: 186
                -- upvalues: getSduiClientPageScope (upval), u12 (val), ExperienceDetailsPageScopeFields (upval)
                -- upvalues: u134 (val)
                getSduiClientPageScope(u12).set(ExperienceDetailsPageScopeFields.HideCloseButtonOnHeader, u134)
            end,
            v8
        )
    end

    local v9 = nil
    local v10 = v7

    if FFlagEnableSplitPaneEDPFix then
        v9 = a1.showBottomActionBar == true
        v10 = v7 or v9
    end

    if u9 == nil then
        return nil
    end

    local createElement = React.createElement
    local Root = DetailsPageLayout.Root
    local v11 = {ref = v6}
    v11.onClose = if v10 then nil else if not u134 then v4 else nil
    v11.selectionGroup = u190
    v11.fullBleedAspectRatio = if not FFlagLuaAppMediaGalleryGamepadSupport then
        nil
    else
        if not v7 then nil else if not (u153 > 0) then nil else u153 / 10
    v11.fullBleedOverlapOffset = if not FFlagLuaAppMediaGalleryGamepadSupport then
        u159
    else
        if not v7 then u159 else u177
    v11.gradientTopBleedOffset = if not FFlagLuaAppMediaGalleryGamepadSupport then
        nil
    else
        if not v7 then nil else u165
    v11.gradientMidTransparency = if not FFlagLuaAppEdpDirectionalGradientMidTransparency then
        nil
    else
        if not FFlagLuaAppMediaGalleryGamepadSupport then nil else if not v7 then nil else u189 / 100
    local v12 = if not FFlagLuaAppMediaGalleryGamepadSupport then
        u171 / 100
    else
        if not v7 then u171 / 100 else u183 / 100
    v11.bannerBottomVisiblePercent = v12
    v11.reserveHeaderBarSpace = if not FFlagLuaAppMediaGalleryGamepadSupport then
        nil
    else
        if not v7 then nil else false
    v11.disableFocusNavEngineScroll = if not FFlagLuaAppMediaGalleryGamepadSupport then
        nil
    else
        if not v7 then nil else true
    v11.fullBleedContent = React.createElement(
        SduiFeatureEntryPoint,
        {
            appPage = AppPage.ExperienceDetail,
            configKey = u12,
            identifier = ExperienceDetailsPageConstants.EDP_BANNER_IMAGE_IDENTIFIER,
            loadTimer = u24,
            Size = UDim2.fromScale(1, 1),
            loadingSlot = React.createElement(ExperienceDetailsFallbackBannerImage.Skeleton),
            errorSlot = React.createElement(
                ExperienceDetailsFallbackBannerImage.Error,
                {universeId = u9}
            ),
        }
    )
    v12 = {
        Header = if not v10 then
            React.createElement(
                DetailsPageLayout.Header,
                {
                    fullWidthContent = true,
                    closeIconName = Foundation.Enums.IconName.X,
                    backgroundColor = v2.Color.Surface.Surface_300,
                },
                {
                    StickyHeaderContent = React.createElement(
                        SduiFeatureEntryPoint,
                        {
                            shouldDisplayLoading = false,
                            shouldDisplayError = false,
                            appPage = AppPage.ExperienceDetail,
                            configKey = u12,
                            identifier = ExperienceDetailsPageConstants.EDP_STICKY_HEADER_IDENTIFIER,
                            loadTimer = u24,
                            Size = UDim2.fromScale(1, 1),
                            AutomaticSize = Enum.AutomaticSize.None,
                        }
                    ),
                }
            )
        else
            nil,
    }
    local createElement_6 = React.createElement
    local Content = DetailsPageLayout.Content
    local v13 = {}
    local createElement_7 = React.createElement
    local v14 = {
        includeNavigationHeaderBar = false,
        disableRootPadding = true,
        clipsDescendantsOverride = false,
        snackbarPortalLayoutOrder = 2147483647,
        appPage = AppPage.ExperienceDetail,
        configKey = u12,
    }
    local EDP_FEED_IDENTIFIER = if not FFlagSduiPageEntryUseSharedHooks then
        ExperienceDetailsPageUtils.getResolvedIdentifier(u12, ExperienceDetailsPageConstants.EDP_FEED_IDENTIFIER_SUFFIX)
    else
        ExperienceDetailsPageConstants.EDP_FEED_IDENTIFIER
    v14.identifier = EDP_FEED_IDENTIFIER
    v14.pageTimer = u24
    v14.scrollingFrameRef = v1
    v14.scrollToSelectionRevealOnly = if not FFlagLuaAppMediaGalleryGamepadSupport then
        nil
    else
        if not v7 then nil else true
    v14.backgroundStyle = v2.Color.None
    v14.contentTag = CompositionTags.ContentRegion.Body
    v14.loadingSlot = React.createElement(
        ExperienceDetailsFallbackFeed.Skeleton,
        {
            launchSource = "ExperienceDetailsPage",
            isSmallScreen = false,
            universeId = u9,
            referralSource = u48,
            experienceJoinData = u53,
            placeIdOverride = u58,
        }
    )
    v14.errorSlot = React.createElement(
        ExperienceDetailsFallbackFeed.Error,
        {
            launchSource = "ExperienceDetailsPage",
            isSmallScreen = false,
            universeId = u9,
            refresh = v3,
            referralSource = u48,
            experienceJoinData = u53,
            placeIdOverride = u58,
        }
    )
    v13.Feed = createElement_7(SduiPageEntryPoint, v14)
    v12.Content = createElement_6(
        Content,
        {scrollingFrameRef = v1},
        v13
    )
    v12.Actions = if not FFlagEnableSplitPaneEDPFix or not v9 then
        nil
    else
        React.createElement(
            DetailsPageLayout.Actions,
            {},
            {
                ActionBar = React.createElement(
                    ExperienceDetailsPersistentActionBar,
                    {
                        launchSource = "ExperienceDetailsPage",
                        showOutline = false,
                        universeId = u9,
                        configKey = u12,
                        loadTimer = u24,
                        referralSource = u48,
                        experienceJoinData = u53,
                        placeIdOverride = u58,
                    }
                ),
            }
        )

    return createElement(Root, v11, v12)
end)