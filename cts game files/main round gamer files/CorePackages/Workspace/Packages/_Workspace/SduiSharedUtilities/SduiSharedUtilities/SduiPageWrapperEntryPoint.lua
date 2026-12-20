-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiPageWrapperEntryPoint
-- Decompile time: 27.78 ms

local CoreGui = game:GetService("CoreGui")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Foundation = require(Parent.Foundation)
local Loading = Foundation.Loading
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local useTokens = Foundation.Hooks.useTokens
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NavigateBack = require(Parent.NavigationRodux).Thunks.NavigateBack
local VisibilityControl = require(Parent.AppNavBar).VisibilityControl
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local useCloseWithBackButton = require(Parent.AppBlox).useCloseWithBackButton
local getSduiComponentWrapper = (require(Parent.SduiCoreSystem)).getSduiComponentWrapper
local Page = (require(Parent.AppPageShell)).Page
local Signal = require(Parent.AppCommonLib).Signal
local useCreateClientBindingSduiContext = require(SduiSharedUtilities.useCreateClientBindingSduiContext)
local UiStatus = (require(SduiSharedUtilities.SduiIntegrationTypes)).UiStatus
local SduiPageErrorState = require(SduiSharedUtilities.SduiPageErrorState)

require(SduiSharedUtilities.SduiLoadTimer)

local useLocalAnalyticsData = require(SduiSharedUtilities.hooks.useLocalAnalyticsData)
local useStatefulRef = require(SduiSharedUtilities.hooks.useStatefulRef)
local useComponentConfig = require(SduiSharedUtilities.hooks.useComponentConfig)
local useUiStatus = require(SduiSharedUtilities.hooks.useUiStatus)
local useDataUpdatedTimestamp = require(SduiSharedUtilities.hooks.useDataUpdatedTimestamp)
local useSduiPageContent = require(SduiSharedUtilities.hooks.useSduiPageContent)
local SduiListPage = require(SduiSharedUtilities.SduiListPage)
local useEntrySurfacing = require(SduiSharedUtilities.hooks.useEntrySurfacing)
local usePageEntrySnackbar = require(SduiSharedUtilities.usePageEntrySnackbar)
local FFlagAppPageShellScrollToTopFocus = require(Parent.SharedFlags).FFlagAppPageShellScrollToTopFocus
local FFlagAppPageShellScrollTelemetry = require(Parent.SharedFlags).FFlagAppPageShellScrollTelemetry
local FFlagSduiPageListContent = require(Parent.SharedFlags).FFlagSduiPageListContent
local FFlagSduiImageShare = require(Parent.SharedFlags).FFlagSduiImageShare
local PageEntryImageShare = require(SduiSharedUtilities.ImageShare.PageEntryImageShare)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 137
        -- upvalues: useTokens (val), useDispatch (val), useComponentConfig (val), useUiStatus (val), UiStatus (val)
        -- upvalues: useLocalAnalyticsData (val), React (val), Signal (val), useStatefulRef (val)
        -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateBack (val)
        -- upvalues: ReactFocusNavigation (val), useCloseWithBackButton (val), FFlagAppPageShellScrollToTopFocus (val)
        -- upvalues: usePageEntrySnackbar (val), useDataUpdatedTimestamp (val), useCreateClientBindingSduiContext (val)
        -- upvalues: FFlagSduiPageListContent (val), useEntrySurfacing (val), useSduiPageContent (val)
        -- upvalues: getSduiComponentWrapper (val), Foundation (val), Loading (val), SduiPageErrorState (val)
        -- upvalues: VisibilityControl (val), FFlagAppPageShellScrollTelemetry (val), SduiListPage (val), Page (val)
        -- upvalues: FFlagSduiImageShare (val), PageEntryImageShare (val), ReactRoblox (val), Snackbar_DEPRECATED (val)
        -- upvalues: CoreGui (val)
        -- types: a1: table
        local v1
        local appPage = a1.appPage
        local v2 = a1.configKey or appPage
        local u9 = ("SduiPageWrapperEntryPoint-%*"):format(v2)
        local v3 = useTokens()
        local u13 = useDispatch()
        local u17 = useComponentConfig(v2, a1.stickyIdentifier)
        local v4 = useUiStatus(v2)
        local v5 = v4 == UiStatus.Loading
        local v6 = v4 == UiStatus.Error
        local u40 = useLocalAnalyticsData(v2, appPage, a1.additionalAnalyticsData)
        local u45 = React.useMemo(
            function() -- Line: 151; upvalues: Signal (upval)
                return Signal.new()
            end,
            {}
        )
        local refresh = a1.refresh
        local v7 = {u45, refresh}
        local v8 = React.useCallback(
            function() -- Line: 155; upvalues: u45 (val), refresh (val)
                u45:fire()

                if refresh then
                    return refresh()
                end

                return nil
            end,
            v7
        )
        _, v7 = useStatefulRef(a2)
        local useCallback_2 = React.useCallback
        local v9 = {u13, a1.onCloseActivated}
        local v10 = useCallback_2(
            function()
                -- Line: 165
                -- upvalues: a1 (val), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u13 (val)
                -- upvalues: NavigateBack (upval)
                if a1.onCloseActivated then
                    a1.onCloseActivated()
                    return
                end

                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.back()
                    return
                end

                u13(NavigateBack())
            end,
            v9
        )
        _, v9 = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior(v7)
        local v11 = useCloseWithBackButton(v9, if not FFlagAppPageShellScrollToTopFocus then v10 else if a1.handleBackButton ~= false then v10 else nil)
        local v12 = usePageEntrySnackbar(v2)
        local v13, v14 = React.useState(nil)
        local u115 = useCreateClientBindingSduiContext(appPage, v13, nil, useDataUpdatedTimestamp(v2, a1.contentIdentifier), v2, nil, a1.routeName, a1.scrollAway, a1.videoPlaybackContext)
        local v15 = nil

        if FFlagSduiPageListContent then
            v1 = useEntrySurfacing(v2, a1.contentIdentifier, "fullPage")
            v15 = v1 and v1.listContent
        end

        v1 = useSduiPageContent({
            configKey = v2,
            contentIdentifier = a1.contentIdentifier,
            contentMode = a1.contentMode,
            sduiContext = u115,
            localAnalyticsData = u40,
            debugName = u9,
            pageTimer = a1.pageTimer,
            refreshSignal = u45,
            defaultFocusRef = if not FFlagAppPageShellScrollToTopFocus then nil else a1.defaultFocusRef,
        })
        local localStickyHeaderSlot = a1.localStickyHeaderSlot
        local useMemo_2 = React.useMemo
        local v16 = {a1.stickyIdentifier, u17, u115, u40, u9, localStickyHeaderSlot}
        local v17 = useMemo_2(
            function()
                -- Line: 217
                -- upvalues: a1 (val), u17 (val), getSduiComponentWrapper (upval), React (upval), u9 (val), u115 (val)
                -- upvalues: u40 (val), localStickyHeaderSlot (val)
                local v1
                local v2 = nil

                if a1.stickyIdentifier ~= nil and u17 ~= nil then
                    v1 = getSduiComponentWrapper(u17)
                    v2 = React.createElement(
                        v1,
                        {
                            debugName = ("%*-sticky"):format(u9),
                            componentConfig = u17,
                            sduiContext = u115,
                            localAnalyticsData = u40,
                        }
                    )
                end

                if localStickyHeaderSlot == nil and v2 == nil then
                    return nil
                end

                v1 = {}

                if localStickyHeaderSlot ~= nil then
                    for i, j in localStickyHeaderSlot do
                        table.insert(v1, j)
                    end
                end

                if v2 ~= nil then
                    table.insert(v1, v2)
                end

                return v1
            end,
            v16
        )
        local v18 = nil

        if v5 then
            v18 = a1.loadingSlot
                or React.createElement(
                    Foundation.View,
                    {tag = "size-full", ZIndex = 2},
                    React.createElement(
                        Loading,
                        {
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                        }
                    )
                )
        elseif v6 then
            v18 = a1.errorSlot
                or React.createElement(
                    SduiPageErrorState,
                    {refresh = a1.refresh}
                )
        end

        v16 = false

        if v17 ~= nil then
            v16 = next(v17) ~= nil
        end

        local feedTopMargin = a1.feedTopMargin
        local v19 = if not v16 then nil else a1.stickyTopPadding or feedTopMargin
        local stickyBottomPadding = if not v16 then feedTopMargin else a1.stickyBottomPadding
        local scrollAway = a1.scrollAway
        local pageTopPadding = a1.pageTopPadding
        local v20 = {pageTopPadding, scrollAway}
        local v21 = {
            contentConfig = v1,
            stickyHeaderSlot = v17,
            composition = a1.composition,
            chrome = React.useMemo(
                function() -- Line: 277; upvalues: pageTopPadding (val), scrollAway (val), VisibilityControl (upval)
                    local v1 = pageTopPadding or 0

                    if v1 <= 0 then
                        return nil
                    end

                    local headerHeightBinding = if not scrollAway then
                        nil
                    else
                        scrollAway.headerHeightBinding

                    if headerHeightBinding == nil and scrollAway and scrollAway.scrollAwayHeight then
                        local scrollAwayHeight = scrollAway.scrollAwayHeight
                        headerHeightBinding = (VisibilityControl.getHeaderBinding()):map(function(a1)
                            -- Line: 285
                            -- upvalues: scrollAwayHeight (val)
                            -- types: a1: number
                            return a1 * scrollAwayHeight
                        end)
                    end

                    return {
                        height = v1,
                        scrollAwayHeight = if not scrollAway then nil else scrollAway.scrollAwayHeight,
                        liveHeightBinding = headerHeightBinding,
                    }
                end,
                v20
            ),
        }
        local stickyBackgroundStyle = a1.stickyBackgroundStyle or a1.backgroundStyle
        v21.stickyBackgroundStyle = stickyBackgroundStyle
        v21.onScrollToEnd = a1.onScrollToEnd
        v21.onScrollToEndThreshold = a1.onScrollToEndThreshold
        v21.onRefresh = if not refresh then nil else v8
        v21.appEventName = appPage
        v21.contentTopPadding = stickyBottomPadding
        v21.stickyTopPadding = v19
        v21.scrollPerformanceIntervalName = if not FFlagAppPageShellScrollTelemetry then
            nil
        else
            a1.scrollPerformanceIntervalName
        v20 = if not FFlagSduiPageListContent then
            React.createElement(Page, v21)
        else
            React.createElement(
                SduiListPage,
                {
                    pageProps = v21,
                    listContent = v15,
                    configKey = v2,
                    contentIdentifier = a1.contentIdentifier,
                    sduiContext = u115,
                    localAnalyticsData = u40,
                    refreshSignal = u45,
                    defaultFocusRef = if not FFlagAppPageShellScrollToTopFocus then nil else a1.defaultFocusRef,
                }
            )
        local v22 = React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                ref = v14,
            },
            {
                UIFlexItem = React.createElement(
                    "UIFlexItem",
                    {FlexMode = Enum.UIFlexMode.Fill}
                ),
                Content = v20,
                StateOverlay = v18,
            }
        )
        local createElement_7 = React.createElement
        local v23 = {BorderSizePixel = 0, ClipsDescendants = true, Size = UDim2.new(1, 0, 1, 0)}
        v23.BackgroundTransparency = if not a1.backgroundStyle then
            0
        else
            a1.backgroundStyle.Transparency
        local Color3 = if not a1.backgroundStyle then
            v3.Color.Surface.Surface_0.Color3
        else
            a1.backgroundStyle.Color3
        v23.BackgroundColor3 = Color3
        v23.ref = v11
        local v24 = {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            ),
            PageBody = v22,
        }
        v24.PageEntryImageShare = if not FFlagSduiImageShare then
            nil
        else
            React.createElement(
                PageEntryImageShare,
                {configKey = v2, appPage = appPage}
            )
        v24.SnackbarPortal = if not v12 or not v12.snackbarConfig then
            nil
        else
            ReactRoblox.createPortal(
                {
                    SduiSnackbarScreenGui = React.createElement(
                        "ScreenGui",
                        {
                            IgnoreGuiInset = true,
                            DisplayOrder = a1.snackbarPortalLayoutOrder,
                            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                        },
                        {
                            Snackbar = React.createElement(
                                Snackbar_DEPRECATED,
                                {
                                    title = v12.snackbarConfig.title,
                                    icon = v12.snackbarConfig.icon,
                                    Position = UDim2.new(0.5, 0, 1, -v3.Padding.XLarge),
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

        return createElement_7("Frame", v23, v24)
    end)
)