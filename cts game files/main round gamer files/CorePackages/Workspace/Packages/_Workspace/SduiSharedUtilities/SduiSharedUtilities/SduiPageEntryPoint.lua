-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiPageEntryPoint
-- Decompile time: 27.74 ms

local CoreGui = game:GetService("CoreGui")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local ReactRoblox = require(Parent.ReactRoblox)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Loading = Foundation.Loading
local useTokens = Foundation.Hooks.useTokens
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NavigateBack = require(Parent.NavigationRodux).Thunks.NavigateBack
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local useCloseWithBackButton = require(Parent.AppBlox).useCloseWithBackButton
local SignalsReact = require(Parent.SignalsReact)
local getSduiComponentWrapper = (require(Parent.SduiCoreSystem)).getSduiComponentWrapper
local CompositionTags = require(Parent.AppComposition).CompositionTags
local getSduiApiStore = require(SduiSharedUtilities.getSduiApiStore)

require(SduiSharedUtilities.SduiLoadTimer)

local SduiPageNavigationHeader = require(SduiSharedUtilities.SduiPageNavigationHeader)
local useCreateClientBindingSduiContext = require(SduiSharedUtilities.useCreateClientBindingSduiContext)
local NavButtonType = (require(SduiSharedUtilities.SduiIntegrationTypes)).NavButtonType
local SduiPageErrorState = require(SduiSharedUtilities.SduiPageErrorState)
local usePageEntrySnackbar = require(SduiSharedUtilities.usePageEntrySnackbar)
local useComponentLifecycleTiming = require(SduiSharedUtilities.hooks.useComponentLifecycleTiming)
local useLocalAnalyticsData = require(SduiSharedUtilities.hooks.useLocalAnalyticsData)
local useStatefulRef = require(SduiSharedUtilities.hooks.useStatefulRef)
local useComponentConfig = require(SduiSharedUtilities.hooks.useComponentConfig)
local useUiStatus = require(SduiSharedUtilities.hooks.useUiStatus)
local useDataUpdatedTimestamp = require(SduiSharedUtilities.hooks.useDataUpdatedTimestamp)
local UiStatus = require(SduiSharedUtilities.SduiIntegrationTypes).UiStatus
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local FFlagLuaAppSduiPageEntryPointSnackbar = require(Parent.SharedFlags).FFlagLuaAppSduiPageEntryPointSnackbar
local FFlagSduiPageEntrySnackbarStyleLink = require(Parent.SharedFlags).FFlagSduiPageEntrySnackbarStyleLink
local FFlagSduiPageEntryUseSharedHooks = require(Parent.SharedFlags).FFlagSduiPageEntryUseSharedHooks
local FFlagLuaAppMediaGalleryGamepadSupport = require(Parent.SharedFlags).FFlagLuaAppMediaGalleryGamepadSupport
local FFlagSduiVerticalFeedScrollTelemetry = require(Parent.SharedFlags).FFlagSduiVerticalFeedScrollTelemetry
local FFlagSduiImageShare = require(Parent.SharedFlags).FFlagSduiImageShare
local PageEntryImageShare = require(SduiSharedUtilities.ImageShare.PageEntryImageShare)

local function SduiPageEntryPoint(a1, a2)
    -- Line: 150
    -- upvalues: useTokens (val), useDispatch (val), FFlagSduiPageEntryUseSharedHooks (val), useComponentConfig (val)
    -- upvalues: React (val), getSduiApiStore (val), SignalsReact (val), useUiStatus (val), UiStatus (val)
    -- upvalues: useComponentLifecycleTiming (val), useLocalAnalyticsData (val), useStatefulRef (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateBack (val)
    -- upvalues: ReactFocusNavigation (val), useCloseWithBackButton (val), FFlagLuaAppSduiPageEntryPointSnackbar (val)
    -- upvalues: usePageEntrySnackbar (val), FFlagSduiPageEntrySnackbarStyleLink (val), Foundation (val)
    -- upvalues: useDataUpdatedTimestamp (val), useCreateClientBindingSduiContext (val), getSduiComponentWrapper (val)
    -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (val), FFlagSduiVerticalFeedScrollTelemetry (val)
    -- upvalues: SduiPageNavigationHeader (val), CompositionTags (val), NavButtonType (val), Loading (val)
    -- upvalues: SduiPageErrorState (val), FFlagSduiImageShare (val), PageEntryImageShare (val), ReactRoblox (val)
    -- upvalues: Snackbar_DEPRECATED (val), CoreGui (val)
    -- types: a1: table
    local loadingSlot, u134, u33, v1, v2, v3, v4, v5, v6
    local appPage = a1.appPage
    local u4 = a1.configKey or appPage
    local u9 = ("SduiPageEntryPoint-%*"):format(u4)
    local pageTimer = a1.pageTimer
    local v7 = useTokens()
    local u14 = useDispatch()

    if not FFlagSduiPageEntryUseSharedHooks then
        local useCallback = React.useCallback
        v1 = {u4, a1.identifier}
        u33 = SignalsReact.useSignalState(
            (useCallback(
                function(a1_2) -- Line: 164; upvalues: getSduiApiStore (upval), u4 (val), a1 (val)
                    return getSduiApiStore().getRootConfig(u4, a1_2, a1.identifier)
                end,
                v1
            ))
        )
    else
        u33 = useComponentConfig(u4, a1.identifier)
    end

    v1 = {u4}
    local pageTitle = SignalsReact.useSignalState(
        (React.useCallback(
            function(a1) -- Line: 171; upvalues: getSduiApiStore (upval), u4 (val)
                return getSduiApiStore().getTitle(u4, a1)
            end,
            v1
        ))
    )
        or a1.pageTitle
    v1 = useUiStatus(u4)
    local v8 = v1 == UiStatus.Loading
    local v9 = v1 == UiStatus.Error
    local u69 = false

    if a1.resolvedSlot ~= nil then
        u69 = not v8

        if u69 then
            u69 = not v9
        end
    end

    if not FFlagSduiPageEntryUseSharedHooks then
        v3 = {pageTimer}
        React.useEffect(
            function() -- Line: 185; upvalues: pageTimer (val)
                if pageTimer then
                    pageTimer.logComponentMounted()
                end
            end,
            v3
        )

        v3 = {pageTimer, u33, u69}
        React.useEffect(
            function() -- Line: 192; upvalues: pageTimer (val), u33 (ref), u69 (val)
                if pageTimer then
                    if u33 or u69 then
                        pageTimer.logComponentReady()
                    end
                end
            end,
            v3
        )
    else
        v3 = true
        v5 = u33

        if typeof(v5) ~= "table" then
            v3 = u69
        end

        useComponentLifecycleTiming(pageTimer, v3)
    end

    if not FFlagSduiPageEntryUseSharedHooks then
        v3 = {u4, appPage}
        u134 = React.useMemo(
            function() -- Line: 207; upvalues: u4 (val), appPage (val)
                return {configKey = u4, appPage = appPage}
            end,
            v3
        )
    else
        u134 = useLocalAnalyticsData(u4, appPage, a1.additionalAnalyticsData)
    end

    if not FFlagSduiPageEntryUseSharedHooks then
        v4, v5 = React.useState(nil)
        v2 = v4
        v3 = v5
        React.useRef(v2).current = v2
    else
        v4, v5 = useStatefulRef(a2)
        v2 = v4
        v3 = v5
    end

    local useCallback_3 = React.useCallback
    local v10 = {u14, a1.onCloseActivated}
    v4 = useCallback_3(
        function()
            -- Line: 224
            -- upvalues: a1 (val), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u14 (val)
            -- upvalues: NavigateBack (upval)
            if a1.onCloseActivated then
                a1.onCloseActivated()
                return
            end

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.back()
                return
            end

            u14(NavigateBack())
        end,
        v10
    )
    _, v10 = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior(v3)
    local v11 = useCloseWithBackButton(v10, v4)
    local v12 = if not FFlagLuaAppSduiPageEntryPointSnackbar then nil else usePageEntrySnackbar(u4)
    local v13 = if not FFlagSduiPageEntrySnackbarStyleLink then
        nil
    else
        Foundation.Hooks.useStyleSheet()
    local v14 = useDataUpdatedTimestamp(u4, a1.identifier)
    local v15, v16 = React.useState(nil)
    local u231 = useCreateClientBindingSduiContext(appPage, v15, nil, v14, u4, nil, a1.routeName, a1.scrollAway, a1.videoPlaybackContext)
    local v17 = v2 == nil
    local useMemo_2 = React.useMemo
    local v18 = {}
    local v19 = u33
    local contentTag = a1.contentTag
    local stickyContentTag = a1.stickyContentTag
    local pageBottomPadding = a1.pageBottomPadding
    local feedTopMargin = a1.feedTopMargin
    local scrollingFrameRef = a1.scrollingFrameRef
    local scrollToSelectionRevealOnly = if not FFlagLuaAppMediaGalleryGamepadSupport then
        nil
    else
        a1.scrollToSelectionRevealOnly
    local onScrollDirectionChanged = a1.onScrollDirectionChanged
    local scrollPerformanceIntervalName = if not FFlagSduiVerticalFeedScrollTelemetry then
        nil
    else
        a1.scrollPerformanceIntervalName
    v18[1] = v19
    v18[2] = u9
    v18[3] = u231
    v18[4] = u134
    v18[5] = contentTag
    v18[6] = stickyContentTag
    v18[7] = pageBottomPadding
    v18[8] = feedTopMargin
    v18[9] = scrollingFrameRef
    v18[10] = scrollToSelectionRevealOnly
    v18[11] = onScrollDirectionChanged
    v18[12] = scrollPerformanceIntervalName
    v18[13] = a1.feedBackgroundStyle
    local v20 = useMemo_2(
        function()
            -- Line: 261
            -- upvalues: u33 (ref), getSduiComponentWrapper (upval), React (upval), u9 (val), u231 (val), u134 (val)
            -- upvalues: a1 (val), FFlagLuaAppMediaGalleryGamepadSupport (upval)
            -- upvalues: FFlagSduiVerticalFeedScrollTelemetry (upval)
            if u33 == nil then
                return nil
            end

            return React.createElement(
                getSduiComponentWrapper(u33),
                {
                    debugName = u9,
                    componentConfig = u33,
                    sduiContext = u231,
                    localAnalyticsData = u134,
                    extraLocalProps = {
                        pageBottomPadding = a1.pageBottomPadding,
                        feedTopMargin = a1.feedTopMargin,
                        scrollingFrameRef = a1.scrollingFrameRef,
                        scrollToSelectionRevealOnly = if not FFlagLuaAppMediaGalleryGamepadSupport then
                            nil
                        else
                            a1.scrollToSelectionRevealOnly,
                        onScrollDirectionChanged = a1.onScrollDirectionChanged,
                        defaultContentTag = a1.contentTag,
                        defaultStickyContentTag = a1.stickyContentTag,
                        scrollPerformanceIntervalName = if not FFlagSduiVerticalFeedScrollTelemetry then
                            nil
                        else
                            a1.scrollPerformanceIntervalName,
                        backgroundStyle = a1.feedBackgroundStyle,
                    },
                }
            )
        end,
        v18
    )
    local v21 = a1.scrollingFrameRef ~= nil
    local createElement = React.createElement
    local v22 = {}
    v22[React.Tag] = a1.layoutTag
    v22.Size = UDim2.new(1, 0, if not v21 then 1 else 0, 0)
    v22.AutomaticSize = if not v21 then nil else Enum.AutomaticSize.Y
    v22.BorderSizePixel = 0
    v22.BackgroundTransparency = if not a1.backgroundStyle then
        0
    else
        a1.backgroundStyle.Transparency
    local Color3 = if not a1.backgroundStyle then
        v7.Color.Surface.Surface_0.Color3
    else
        a1.backgroundStyle.Color3
    v22.BackgroundColor3 = Color3
    v22.ref = v11
    v22.ClipsDescendants = if a1.clipsDescendantsOverride == nil then
        true
    else
        a1.clipsDescendantsOverride
    local v23 = {}
    local createElement_2 = React.createElement
    local v24 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
    }
    v23.UIListLayout = createElement_2("UIListLayout", v24)
    v23.PageTopPadding = if not a1.pageTopPadding or not (0 < a1.pageTopPadding) then
        nil
    else
        React.createElement(
            "UIPadding",
            {PaddingTop = UDim.new(0, a1.pageTopPadding)}
        )

    if v17 or not a1.includeNavigationHeaderBar then
        v6 = nil
    else
        local createElement_4 = React.createElement
        v24 = {layoutOrder = 1, title = pageTitle}
        local headerContentTag = a1.headerContentTag or CompositionTags.ContentRegion.Header
        v24.contentTag = headerContentTag
        v24.renderUtilities = a1.renderUtilities
        local navButtonType = a1.navButtonType or NavButtonType.back
        v24.navButtonType = navButtonType
        v24.closeCallback = v4
        v24.scrollAwayHeader = a1.scrollAway ~= nil
        v6 = createElement_4(SduiPageNavigationHeader, v24)
    end

    v23.PageHeader = v6

    if not v8 then
        if not v9 then
            loadingSlot = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, if not v21 then 1 else 0, 0),
                    AutomaticSize = if not v21 then nil else Enum.AutomaticSize.Y,
                    ref = v16,
                },
                {
                    UIFlexItem = if not v21 then
                        React.createElement(
                            "UIFlexItem",
                            {FlexMode = Enum.UIFlexMode.Fill}
                        )
                    else
                        nil,
                    Content = if not v17 then
                        if not a1.resolvedSlot then v20 else a1.resolvedSlot
                    else
                        nil,
                }
            )
        else
            loadingSlot = if not a1.errorSlot then
                React.createElement(
                    SduiPageErrorState,
                    {refresh = a1.refresh}
                )
            else
                a1.errorSlot
        end
    else
        loadingSlot = if not a1.loadingSlot then
            React.createElement(
                Foundation.View,
                {Size = UDim2.new(1, 0, 1, 0)},
                React.createElement(
                    Loading,
                    {
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                    }
                )
            )
        else
            a1.loadingSlot
    end

    v23.PageBody = loadingSlot
    v23.PageEntryImageShare = if not FFlagSduiImageShare then
        nil
    else
        React.createElement(
            PageEntryImageShare,
            {configKey = u4, appPage = appPage}
        )

    if not v12 or not v12.snackbarConfig then
        v6 = nil
    else
        v6 = ReactRoblox.createPortal(
            {
                SduiSnackbarScreenGui = React.createElement(
                    "ScreenGui",
                    {
                        IgnoreGuiInset = true,
                        DisplayOrder = a1.snackbarPortalLayoutOrder,
                        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                    },
                    {
                        StyleLink = if not FFlagSduiPageEntrySnackbarStyleLink then
                            nil
                        else
                            React.createElement(
                                "StyleLink",
                                {StyleSheet = v13}
                            ),
                        Snackbar = React.createElement(
                            Snackbar_DEPRECATED,
                            {
                                title = v12.snackbarConfig.title,
                                icon = v12.snackbarConfig.icon,
                                Position = UDim2.new(0.5, 0, 1, -v7.Padding.XLarge),
                                AnchorPoint = Vector2.new(0.5, 1),
                                AutomaticSize = Enum.AutomaticSize.XY,
                                onClose = v12.onDismiss,
                            }
                        ),
                    }
                ),
            },
            CoreGui
        )
    end

    v23.SnackbarPortal = v6

    return (createElement("Frame", v22, v23))
end

if FFlagSduiPageEntryUseSharedHooks then
    return React.memo(React.forwardRef(SduiPageEntryPoint))
end

return React.memo(SduiPageEntryPoint)