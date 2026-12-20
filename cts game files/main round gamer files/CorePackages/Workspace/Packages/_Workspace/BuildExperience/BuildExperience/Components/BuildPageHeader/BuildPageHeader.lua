-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildPageHeader.BuildPageHeader
-- Decompile time: 15.04 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Display = require(Parent.Display)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local UIBlox = require(Parent.UIBlox)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local useThemeBackground = require(Parent.ThemeBackground).useThemeBackground
local HeaderBar = UIBlox.App.Bar.HeaderBar
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP
local FlyoutLeftHeader = require(Parent.FlyoutSidePanel).Components.FlyoutLeftHeader
local SearchBarContainer = require(BuildExperience.Components.SearchBar.SearchBarContainer)
local useBuildPageHeaderSearch = require(script.Parent.useBuildPageHeaderSearch)
local GetSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore)

require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)

local u86 = game:DefineFastInt("BuildSearchBarWidth", 400)

local function renderFlyoutLeftHeader(a1)
    -- Line: 44
    -- upvalues: React (val), FlyoutLeftHeader (val), FlyoutSidePanelIXP (val)
    -- types: a1: string?
    return React.createElement(
        FlyoutLeftHeader,
        {
            isRobloxLogoEnabled = false,
            titleText = a1,
            isFlyoutEntrypointEnabled = FlyoutSidePanelIXP.isFlyoutSidePanelEnabled(),
            isAlternateEntryPointEnabled = FlyoutSidePanelIXP.isAlternateEntryPointEnabled(),
        }
    )
end

local function renderEmptyRight() -- Line: 56
    return nil
end

local function HeaderSearch(a1)
    -- Line: 64
    -- upvalues: useScaledValue (val), u86 (val), useTokens (val), SignalsReact (val), useLocalization (val)
    -- upvalues: FFlagBuildUpdatedSearchUXForGA (val), React (val), View (val), SearchBarContainer (val), Button (val)
    -- upvalues: ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local v1 = useScaledValue(u86)
    local Size_2200 = useTokens().Size.Size_2200
    local searchQueryStore = a1.searchQueryStore
    local v2 = searchQueryStore.useIsSearchActive()
    local v3 = SignalsReact.useSignalBinding(searchQueryStore.getDraftQuery)
    local v4 = useLocalization({
        searchbarPlaceholder = "Feature.Build.Label.SearchGames",
        cancelText = "Feature.Build.Action.Cancel",
    })

    if not FFlagBuildUpdatedSearchUXForGA then
        local v5 = {searchQueryStore}
        React.useEffect(
            function() -- Line: 78; upvalues: searchQueryStore (val)
                return function() -- Line: 79; upvalues: searchQueryStore (upval)
                    searchQueryStore.setIsSearchActive(false)
                end
            end,
            v5
        )
    end

    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-small size-full",
            testId = "BuildPageHeader.CenterSearchContainer",
        },
        {
            LeftSpacer = React.createElement(
                View,
                {LayoutOrder = 1, tag = "fill size-0-full"}
            ),
            SearchBarContainer = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "row align-y-center shrink",
                    Size = UDim2.new(0, v1, 1, 0),
                },
                {
                    SearchBar = React.createElement(
                        SearchBarContainer,
                        {
                            clear = searchQueryStore.clear,
                            onDismiss = searchQueryStore.endSearch,
                            onFocusGained = searchQueryStore.beginSearch,
                            onFocusLost = searchQueryStore.endSearchIfEmpty,
                            placeholder = v4.searchbarPlaceholder,
                            query = v3,
                            setQuery = searchQueryStore.setQuery,
                        }
                    ),
                }
            ),
            RightContainer = React.createElement(
                View,
                {LayoutOrder = 3, tag = "row align-y-center fill size-0-full"},
                {
                    Cancel = if not v2 then
                        nil
                    else
                        React.createElement(
                            Button,
                            {
                                testId = "BuildPageHeader.SearchCancelButton",
                                width = UDim.new(0, Size_2200),
                                text = v4.cancelText,
                                variant = ButtonVariant.Utility,
                                size = InputSize.Medium,
                                onActivated = searchQueryStore.endSearch,
                            }
                        ),
                }
            ),
        }
    )
end

local function HeaderCenter(a1)
    -- Line: 133
    -- upvalues: Display (val), SignalsReact (val), React (val), HeaderSearch (val), GetSearchQueryStore (val)
    -- types: a1: table
    if (SignalsReact.useSignalState((Display.GetDisplayStore(false)).getDisplaySize))
        == Enum.DisplaySize.Small then
        return nil
    end

    local createElement = React.createElement
    local v1 = {}
    local searchQueryStore = a1.searchQueryStore or GetSearchQueryStore()
    v1.searchQueryStore = searchQueryStore

    return createElement(HeaderSearch, v1)
end

local function CompactHeaderSearch(a1)
    -- Line: 151
    -- upvalues: SignalsReact (val), useLocalization (val), LocalizationStrings (val), React (val), IconButton (val)
    -- upvalues: IconName (val), InputSize (val), ButtonVariant (val), View (val), SearchBarContainer (val)
    -- types: a1: table
    local searchQueryStore = a1.searchQueryStore
    return React.createElement(
        React.Fragment,
        nil,
        {
            Back = React.createElement(
                IconButton,
                {
                    LayoutOrder = 1,
                    isCircular = true,
                    testId = "BuildPageHeader.SearchBackButton",
                    icon = IconName.ChevronLargeLeft,
                    onActivated = searchQueryStore.endSearch,
                    size = InputSize.Medium,
                    variant = ButtonVariant.Utility,
                }
            ),
            SearchBarContainer = React.createElement(
                View,
                {LayoutOrder = 2, tag = "fill auto-y"},
                {
                    SearchBar = React.createElement(
                        SearchBarContainer,
                        {
                            clear = searchQueryStore.clear,
                            onFocusGained = searchQueryStore.beginSearch,
                            placeholder = (useLocalization({searchbarPlaceholder = LocalizationStrings.BUILD_SEARCH_PLACEHOLDER})).searchbarPlaceholder,
                            query = SignalsReact.useSignalBinding(searchQueryStore.getDraftQuery),
                            setQuery = searchQueryStore.setQuery,
                            shouldFocus = a1.shouldFocus,
                        }
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 184
    -- upvalues: useLocalization (val), LocalizationStrings (val), useThemeBackground (val), FlyoutSidePanelIXP (val)
    -- upvalues: GetSearchQueryStore (val), Display (val), SignalsReact (val), FFlagBuildUpdatedSearchUXForGA (val)
    -- upvalues: useBuildPageHeaderSearch (val), React (val), HeaderCenter (val), View (val), IconButton (val)
    -- upvalues: IconName (val), InputSize (val), ButtonVariant (val), renderEmptyRight (val), HeaderBar (val)
    -- upvalues: renderFlyoutLeftHeader (val), CompactHeaderSearch (val)
    -- types: a1: table
    local v1, v2
    local title = useLocalization({title = LocalizationStrings.BUILD_HEADER_TITLE}).title
    local v3 = useThemeBackground() ~= nil
    local v4 = FlyoutSidePanelIXP.isFlyoutSidePanelEnabled()
    local searchQueryStore = a1.searchQueryStore

    if not searchQueryStore then
        searchQueryStore = GetSearchQueryStore()
    end

    local u36 = SignalsReact.useSignalState((Display.GetDisplayStore(false)).getDisplaySize)
        == Enum.DisplaySize.Small

    if u36 then
        u36 = a1.onOpenSearch ~= nil
    end

    local v5 = FFlagBuildUpdatedSearchUXForGA and v2
    local v6 = if not FFlagBuildUpdatedSearchUXForGA then
        nil
    else
        useBuildPageHeaderSearch({searchQueryStore = searchQueryStore, isCompact = v2})
    local v7 = if v2 then
        nil
    else
        function() -- Line: 204; upvalues: React (upval), HeaderCenter (upval), searchQueryStore (val)
            return React.createElement(
                HeaderCenter,
                {searchQueryStore = searchQueryStore}
            )
        end
    local v8 = if not u36 then
        renderEmptyRight
    else
        function()
            -- Line: 212
            -- upvalues: React (upval), View (upval), u36 (val), IconButton (upval), IconName (upval), a1 (val)
            -- upvalues: InputSize (upval), ButtonVariant (upval)
            return React.createElement(
                View,
                {tag = "row align-y-center gap-medium auto-xy", testId = "BuildPageHeader.RightActions"},
                {
                    Search = if not u36 then
                        nil
                    else
                        React.createElement(
                            IconButton,
                            {
                                LayoutOrder = 1,
                                isCircular = true,
                                testId = "BuildPageHeader.SearchButton",
                                icon = IconName.MagnifyingGlass,
                                onActivated = a1.onOpenSearch,
                                size = InputSize.Medium,
                                variant = ButtonVariant.Utility,
                            }
                        ),
                }
            )
        end
    local createElement = React.createElement
    local v9 = {
        isTitleCentered = false,
        barHeight = a1.height,
        paddingLeft = UDim.new(0, 0),
        paddingRight = UDim.new(0, 0),
    }
    v9.renderLeft = if not v4 then
        nil
    else
        function() -- Line: 238; upvalues: renderFlyoutLeftHeader (upval), title (val)
            return renderFlyoutLeftHeader(title)
        end
    v9.title = if not v4 then title else nil
    v9.renderCenter = v7
    v9.renderRight = v8
    v9.backgroundTransparency = if v5 then 1 else if not v3 then nil else 1
    local v10 = createElement(HeaderBar, v9)
    local createElement_2 = React.createElement
    v9 = View
    local v11 = {ZIndex = 3, testId = "BuildPageHeader", LayoutOrder = a1.LayoutOrder}
    v11.ref = if not FFlagBuildUpdatedSearchUXForGA then nil else v6.headerRef

    if not FFlagBuildUpdatedSearchUXForGA then
        v1 = "composition-content-header size-full-0 auto-y"
    else
        v1 = {["size-full-0 auto-y"] = true, ["composition-content-header"] = not v5}
        v1["bg-surface-0"] = v5 and not v3
    end

    v11.tag = v1
    v11.Size = UDim2.new(1, 0, 0, a1.height)

    if not v5 then
        v1 = {HeaderBar = v10}
    else
        v1 = {
            DefaultBar = React.createElement(
                View,
                {
                    tag = "composition-content-header size-full",
                    testId = "BuildPageHeader.DefaultBar",
                    GroupTransparency = v6.fadeProgress,
                    Visible = v6.fadeProgress:map(function(a1) -- Line: 273; types: a1: number
                        return a1 < 1
                    end),
                },
                {HeaderBar = v10}
            ),
        }
        local createElement_4 = React.createElement
        local v12 = {
            ZIndex = 2,
            tag = "composition-content-header row align-y-center gap-small size-full",
            testId = "BuildPageHeader.CompactSearchContainer",
            GroupTransparency = v6.fadeProgress:map(function(a1) -- Line: 283; types: a1: number
                return 1 - a1
            end),
            Visible = if not v6.isCompactSearchOpen then
                v6.fadeProgress:map(function(a1) -- Line: 289; types: a1: number
                    return a1 > 0
                end)
            else
                true,
        }
        local v13 = {}
        local createElement_5 = React.createElement
        local v14 = {searchQueryStore = searchQueryStore}
        local isCompactSearchOpen = v6.isCompactSearchOpen and a1.isFocused
        v14.shouldFocus = isCompactSearchOpen
        v13.Content = createElement_5(CompactHeaderSearch, v14)
        v1.CompactSearch = createElement_4(View, v12, v13)
    end

    return createElement_2(v9, v11, v1)
end