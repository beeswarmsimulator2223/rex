-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Components.SocialTabsPage
-- Decompile time: 12.88 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local FullscreenPageWithSafeArea = require(Parent.AppBlox).FullscreenPageWithSafeArea
local useNavigation = require(Parent.Navigation).useNavigation
local Display = require(Parent.Display)
local useSignalState = require(Parent.SignalsReact).useSignalState
local FFlagSocialTabsPageDockedPanelSafeArea = require(Parent.SharedFlags).FFlagSocialTabsPageDockedPanelSafeArea
local FFlagSocialTabsPageSplitPaneLayout = require(Parent.SharedFlags).FFlagSocialTabsPageSplitPaneLayout
local SocialTabsHeader = require(SocialTabsPage.Components.SocialTabsHeader)
local SocialTabBar = require(SocialTabsPage.Components.SocialTabBar)
local SocialTabsContext = require(SocialTabsPage.Contexts.SocialTabsContext)
local useLocalizedTabs = require(SocialTabsPage.Hooks.useLocalizedTabs)

require(SocialTabsPage.Common.Types)

return function(a1)
    -- Line: 25
    -- upvalues: FFlagSocialTabsPageSplitPaneLayout (val), React (val), useLocalizedTabs (val), useTokens (val)
    -- upvalues: useNavigation (val), FFlagSocialTabsPageDockedPanelSafeArea (val), useSignalState (val), Display (val)
    -- upvalues: View (val), SocialTabsHeader (val), SocialTabBar (val), StateLayerAffordance (val)
    -- upvalues: SocialTabsContext (val), FullscreenPageWithSafeArea (val)
    local Color3, Transparency
    local renderNavigator = a1.renderNavigator
    local renderHeader = a1.renderHeader
    local tabConfig = a1.tabConfig
    local profileId = a1.profileId
    local title = a1.title
    local initialTabId = a1.initialTabId
    local pageWidth = a1.pageWidth
    local fillContainer = if not FFlagSocialTabsPageSplitPaneLayout then nil else a1.fillContainer
    local topInset = if not FFlagSocialTabsPageSplitPaneLayout then nil else a1.topInset
    local hideBackButton = if not FFlagSocialTabsPageSplitPaneLayout then nil else a1.hideBackButton
    local v1 = {profileId, title}
    local v2 = React.useMemo(
        function() -- Line: 37; upvalues: profileId (val), title (val)
            return {profileId = profileId, title = title}
        end,
        v1
    )
    local v3 = useLocalizedTabs(tabConfig)
    v1 = useTokens()
    local u41 = useNavigation()
    local v4 = if not FFlagSocialTabsPageDockedPanelSafeArea then
        nil
    else
        useSignalState(Display.GetDisplayStore().getDeviceSafePadding)
    local u53 = React.useRef(false)
    local v5 = {u41}
    local v6 = React.useCallback(
        function() -- Line: 52; upvalues: u41 (val)
            u41.goBack()
        end,
        v5
    )
    local v7 = {initialTabId, tabConfig, u41}

    React.useEffect(
        function() -- Line: 56; upvalues: u53 (val), initialTabId (val), tabConfig (val), u41 (val)
            if u53.current then
                return
            end

            if initialTabId and #tabConfig ~= 0 then
                local v1 = false

                for i, j in tabConfig do
                    if j.id == initialTabId then
                        v1 = true
                        break
                    end
                end

                local id = if not v1 then tabConfig[1].id else initialTabId

                if u41.state.routes[u41.state.index].routeName ~= id then
                    u41.navigate(id)
                end

                u53.current = true
            end
        end,
        v7
    )

    local createElement = React.createElement
    v7 = {
        tag = "col size-full",
        padding = if not topInset then nil else {top = UDim.new(0, topInset)},
    }
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {}
    local v10 = if not renderHeader then
        React.createElement(
            SocialTabsHeader,
            {layoutOrder = 1, hideBackButton = hideBackButton}
        )
    else
        renderHeader()
    v9.Header = v10
    v9.TabBar = React.createElement(
        SocialTabBar,
        {layoutOrder = 2, tabs = v3}
    )
    v8.HeaderSection = createElement_2(
        View,
        {tag = "col size-full-0 auto-y bg-surface-0", LayoutOrder = 1},
        v9
    )
    v8.TabContent = React.createElement(
        View,
        {tag = "fill size-full-0", LayoutOrder = 2},
        {Navigator = renderNavigator()}
    )
    local v11 = createElement(View, v7, v8)

    if pageWidth == nil then
        Color3 = v1.Color.Surface.Surface_0.Color3
        Transparency = v1.Color.Surface.Surface_0.Transparency
        v8 = {SocialTabsPageContent = v11}
    else
        local v12 = {affordance = StateLayerAffordance.None}
        Color3 = v1.Color.Surface.Surface_0.Color3
        Transparency = 1
        local v13 = {}
        local createElement_6 = React.createElement
        local v14 = {}
        local createElement_7 = React.createElement
        local v15 = {
            tag = {
                ["col anchor-top-right bg-surface-0"] = true,
                ["position-top-right padding-top-xxlarge"] = not FFlagSocialTabsPageDockedPanelSafeArea,
            },
            Position = if not FFlagSocialTabsPageDockedPanelSafeArea then
                nil
            else
                UDim2.new(1, v4.right, 0, -v4.top),
        }
        local v16 = if not FFlagSocialTabsPageDockedPanelSafeArea then
            UDim2.new(0, pageWidth, 1, 0)
        else
            UDim2.new(0, pageWidth, 1, v4.top + v4.bottom)
        v15.Size = v16
        v15.padding = if not FFlagSocialTabsPageDockedPanelSafeArea then
            nil
        else
            {
                top = UDim.new(0, v4.top + v1.Padding.XXLarge),
                right = UDim.new(0, v4.right),
                bottom = UDim.new(0, v4.bottom),
            }
        v15.stateLayer = v12

        function v15.onActivated() -- Line: 144
        end

        v14.Panel = createElement_7(
            View,
            v15,
            {Content = v11}
        )
        v13.ScrimClickHandler = createElement_6(
            View,
            {tag = "size-full", stateLayer = v12, onActivated = v6},
            v14
        )
        v8 = v13
    end

    return React.createElement(
        SocialTabsContext.Provider,
        {value = v2},
        {
            Page = React.createElement(
                FullscreenPageWithSafeArea,
                {
                    includeStatusBar = true,
                    useFullScalePage = fillContainer,
                    BackgroundColor3 = Color3,
                    BackgroundTransparency = Transparency,
                },
                v8
            ),
        }
    )
end