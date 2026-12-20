-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Features.SearchLandingPage.useSearchLandingPageProps
-- Decompile time: 13.83 ms

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local DeviceOrientationMode = require(Parent.RobloxAppEnums).DeviceOrientationMode
local IxpUtils = require(Parent.IxpUtils)
local AXCommon = require(Parent.AXCommon)
local debounce = require(AvatarExperienceSearch.Utils.debounce)
local normalizeKeyword = require(AvatarExperienceSearch.Utils.normalizeKeyword)
local RecentSearchTermsAppStorage = require(AvatarExperienceSearch.Utils.RecentSearchTermsAppStorage)
local Counter = require(AvatarExperienceSearch.Enums.Counter)
local Stat = require(AvatarExperienceSearch.Enums.Stat)
local SuggestedItemTypeEnum = require(AvatarExperienceSearch.Enums.SuggestedItemTypeEnum)

require(AvatarExperienceSearch.Components.SuggestedItemList)
require(AvatarExperienceSearch.Components.SuggestedItem)
require(script.Parent.SearchLandingPage)
require(AvatarExperienceSearch.Store.Types)

local useRecentlyViewedSearchItemsWidgetProps = require(AvatarExperienceSearch.Features.RecentlyViewedSearchItemsWidget.useRecentlyViewedSearchItemsWidgetProps)
local useDesignTokens = require(Parent.Style).useDesignTokens
local GetFIntAXMaxAutocompleteSearchTextLen = require(AvatarExperienceSearch.Flags.GetFIntAXMaxAutocompleteSearchTextLen)
local FFlagAXHideSearchTrendingChipsInAutocomplete = require(AvatarExperienceSearch.Flags.FFlagAXHideSearchTrendingChipsInAutocomplete)
local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest
local FFlagAXSearchAndCancelLogging = require(Parent.AvatarExperienceFlags).FFlagAXSearchAndCancelLogging
local FFlagAXUnifiedAutocompleteEndpoint = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedAutocompleteEndpoint
local getAutocompleteQueryKey = require(AvatarExperienceSearch.Utils.getAutocompleteQueryKey)
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local sendUnifiedEventLog = AvatarExperienceAnalytics.sendUnifiedEventLog
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedLoggingElementNameEnums = AvatarExperienceAnalytics.Enums.UnifiedLoggingElementNameEnums
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface

local function getRecentSearchTerms(a1)
    -- Line: 42
    -- upvalues: RecentSearchTermsAppStorage (val), SuggestedItemTypeEnum (val)
    -- types: a1: string
    local v1 = {}

    for i, j in (RecentSearchTermsAppStorage.findTermsForQuery(a1)) do
        table.insert(
            v1,
            {text = j, type = SuggestedItemTypeEnum.Recent}
        )
    end

    return v1
end

local function getAutocompleteTermsForQueryFromState(a1, a2)
    -- Line: 57
    -- upvalues: FFlagAXUnifiedAutocompleteEndpoint (val), getAutocompleteQueryKey (val), normalizeKeyword (val)
    -- types: a1: string
    local v1 = a2[if not FFlagAXUnifiedAutocompleteEndpoint then normalizeKeyword(a1) else getAutocompleteQueryKey(a1) or ""]
    local v2 = {}

    if v1 and v1.entries then
        for i, j in v1.entries do
            table.insert(v2, j.searchQuery)
        end
    end

    return v2
end

local function getAutocompleteTerms(a1, a2)
    -- Line: 74
    -- upvalues: RecentSearchTermsAppStorage (val), getAutocompleteTermsForQueryFromState (val)
    -- upvalues: SuggestedItemTypeEnum (val)
    -- types: a1: string
    local v1 = {}

    for i, j in (RecentSearchTermsAppStorage.findTermsForQuery(a1)) do
        v1[(j:lower())] = true
    end

    local v2 = {}

    for k, n in (getAutocompleteTermsForQueryFromState(a1, a2)) do
        if not v1[n:lower()] then
            table.insert(
                v2,
                {text = n, type = SuggestedItemTypeEnum.Autocomplete}
            )
        end
    end

    return v2
end

local u112 = debounce(
    function(a1, a2) -- Line: 104; types: a1: string, a2: function
        if a2 then
            a2(a1)
        end
    end,
    0.1
)

return function(a1)
    -- Line: 139
    -- upvalues: useDesignTokens (val), React (val), RecentSearchTermsAppStorage (val)
    -- upvalues: AXRecentlyViewedSearchItemsIXPTest (val), IxpUtils (val), FFlagAXUnifiedAutocompleteEndpoint (val)
    -- upvalues: DeviceOrientationMode (val), Counter (val), getAutocompleteQueryKey (val), normalizeKeyword (val)
    -- upvalues: GetFIntAXMaxAutocompleteSearchTextLen (val), u112 (val), Dash (val), Stat (val)
    -- upvalues: FFlagAXSearchAndCancelLogging (val), sendUnifiedEventLog (val), UnifiedEventLogEnums (val)
    -- upvalues: UnifiedLoggingElementNameEnums (val), UnifiedLoggingSurface (val), SuggestedItemTypeEnum (val)
    -- upvalues: getRecentSearchTerms (val), getAutocompleteTerms (val), useRecentlyViewedSearchItemsWidgetProps (val)
    -- upvalues: FFlagAXHideSearchTrendingChipsInAutocomplete (val)
    local v1 = useDesignTokens()
    local v2, u9 = React.useState(RecentSearchTermsAppStorage.getTerms())
    local u13, u14 = React.useState("")
    local u19 = React.useRef(os.clock())
    local u29 = nil

    if AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
        u29 = IxpUtils.readTestVariable(AXRecentlyViewedSearchItemsIXPTest.EnabledForUser)
    end

    local useCallback = React.useCallback
    local v3 = {a1.autocompleteState}
    local u36 = useCallback(
        function(a1_2)
            -- Line: 157
            -- upvalues: FFlagAXUnifiedAutocompleteEndpoint (upval), a1 (val)
            -- types: a1_2: string
            local v1 = if not FFlagAXUnifiedAutocompleteEndpoint then a1_2:lower() else a1_2
            local autocompleteState = a1.autocompleteState and a1.autocompleteState[v1]

            if autocompleteState and autocompleteState.expirationTime then
                return tick() < autocompleteState.expirationTime
            end

            return false
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v4 = {
        a1.createSearchUuid,
        a1.setSearchType,
        a1.setSearchParameters,
        a1.setFullView,
        a1.deviceOrientation,
        a1.navigateToSearch,
    }
    local u47 = useCallback_2(
        function(a1_2) -- Line: 168; upvalues: a1 (val), DeviceOrientationMode (upval); types: a1_2: string
            local v1 = a1.createSearchUuid()
            local v2 = {isKeywordSuggestionEnabled = true, searchKeyword = a1_2}

            a1.setSearchType(v1)
            a1.setSearchParameters(v1, v2)

            if a1.deviceOrientation == DeviceOrientationMode.Portrait then
                a1.setFullView()
            end

            a1.navigateToSearch(v1, v2)
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    local v5 = {a1.searchBarRef, a1.sendCounter}
    local u55 = useCallback_3(
        function(a1_2, a2)
            -- Line: 194
            -- upvalues: a1 (val), Counter (upval), u9 (val), RecentSearchTermsAppStorage (upval)
            -- types: a1_2: string, a2: number?
            if a1.sendCounter then
                a1.sendCounter(Counter.SearchRecentTermRemoved)

                if a2 then
                    a1.sendCounter(Counter.SearchRecentTermRemovedPosPrefix .. a2)
                end
            end

            u9(RecentSearchTermsAppStorage.removeTerm(a1_2))
        end,
        v5
    )
    local useCallback_4 = React.useCallback
    local v6 = {
        a1.autocompleteState,
        a1.fetchAutocompleteSuggestions,
        u36,
        a1.searchTelemetry,
    }
    v4 = useCallback_4(
        function(a1_2)
            -- Line: 213
            -- upvalues: u14 (val), a1 (val), FFlagAXUnifiedAutocompleteEndpoint (upval)
            -- upvalues: getAutocompleteQueryKey (upval), normalizeKeyword (upval)
            -- upvalues: GetFIntAXMaxAutocompleteSearchTextLen (upval), u36 (val), u112 (upval)
            -- types: a1_2: string
            u14(a1_2)

            if a1.searchTelemetry then
                a1.searchTelemetry.updateQuery(a1_2)
            end

            local v1 = if not FFlagAXUnifiedAutocompleteEndpoint then
                normalizeKeyword(a1_2, true)
            else
                getAutocompleteQueryKey(a1_2)

            if v1 and v1 ~= "" then
                local v2 = #v1

                if not (GetFIntAXMaxAutocompleteSearchTextLen() < v2) and not u36(v1) then
                    u112(v1, a1.fetchAutocompleteSuggestions)
                end
            end
        end,
        v6
    )
    local useCallback_5 = React.useCallback
    local v7 = {u47, a1.sendCounter}
    local u73 = useCallback_5(
        function(a1_2)
            -- Line: 245
            -- upvalues: Dash (upval), a1 (val), Counter (upval), u19 (val), Stat (upval)
            -- upvalues: RecentSearchTermsAppStorage (upval), u47 (val)
            -- types: a1_2: string
            if a1_2 and Dash.trim(a1_2) ~= "" then
                if a1.sendCounter then
                    a1.sendCounter(Counter.SearchSubmit)

                    local v1 = (os.clock() - u19.current) * 1000

                    if a1.sendStats then
                        a1.sendStats(Stat.SearchTimeToSearchMs, v1)
                    end
                end

                RecentSearchTermsAppStorage.addTerm(a1_2)
                u47(a1_2)

                return
            end

            if a1.sendCounter then
                a1.sendCounter(Counter.SearchSubmitNoQuery)
            end
        end,
        v7
    )
    local useCallback_6 = React.useCallback
    local v8 = {a1.navigation, a1.sendCounter}
    v6 = useCallback_6(
        function()
            -- Line: 267
            -- upvalues: FFlagAXSearchAndCancelLogging (upval), sendUnifiedEventLog (upval)
            -- upvalues: UnifiedEventLogEnums (upval), UnifiedLoggingElementNameEnums (upval)
            -- upvalues: UnifiedLoggingSurface (upval), a1 (val), Counter (upval)
            if not FFlagAXSearchAndCancelLogging then
                if a1.sendCounter then
                    a1.sendCounter(Counter.SearchCancel)
                end

                if a1.navigation then
                    a1.navigation.goBack()
                end

                return
            end

            sendUnifiedEventLog({
                action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
                elementName = UnifiedLoggingElementNameEnums.SEARCH_LANDING_CANCEL_BUTTON,
                surface = UnifiedLoggingSurface.SEARCH_LANDING_PAGE,
            })

            if a1.sendCounter then
                a1.sendCounter(Counter.SearchCancel)
            end

            if not a1.navigation then
                return
            end

            a1.navigation.goBack()
        end,
        v8
    )
    local useCallback_7 = React.useCallback
    local v9 = {a1.sendCounter, a1.searchTelemetry}
    v7 = useCallback_7(
        function(a1_2) -- Line: 293; upvalues: u14 (val), a1 (val), Counter (upval); types: a1_2: string
            u14("")

            if a1.searchTelemetry then
                a1.searchTelemetry.sendClearEvent(a1_2)
            end

            if a1.sendCounter then
                a1.sendCounter(Counter.SearchClear)
            end
        end,
        v9
    )
    local useCallback_8 = React.useCallback
    local v10 = {u73, a1.sendCounter, u13, a1.searchTelemetry}
    local u97 = useCallback_8(
        function(a1_2, a2, a3)
            -- Line: 309
            -- upvalues: a1 (val), SuggestedItemTypeEnum (upval), Counter (upval), u13 (val), u73 (val)
            -- types: a1_2: string, a3: number
            if a1.sendCounter then
                a1.sendCounter(if a2 ~= SuggestedItemTypeEnum.Recent then Counter.SearchAutocompleteTermSelected else Counter.SearchRecentTermSelected)

                if a2 ~= SuggestedItemTypeEnum.Recent then
                    if u13 == nil then
                        a1.sendCounter(Counter.SearchRecentTermSelectedNoQuery)
                    end
                elseif u13 == "" or u13 == nil then
                    a1.sendCounter(Counter.SearchRecentTermSelectedNoQuery)
                end

                a1.sendCounter(Counter.SearchSuggestedTermSelectedPosPrefix .. a3)
            end

            if a1.searchTelemetry and a2 == SuggestedItemTypeEnum.Autocomplete then
                a1.searchTelemetry.sendAutocompleteTermClickedEvent(u13, a1_2)
            end

            u73(a1_2)
        end,
        v10
    )
    local useMemo = React.useMemo
    local v11 = {u13, v2, a1.autocompleteState, u97, u55}
    v9 = useMemo(
        function()
            -- Line: 339
            -- upvalues: getRecentSearchTerms (upval), u13 (val), a1 (val), getAutocompleteTerms (upval), u97 (val)
            -- upvalues: SuggestedItemTypeEnum (upval), u55 (val), AXRecentlyViewedSearchItemsIXPTest (upval), u29 (ref)
            -- upvalues: Dash (upval)
            local v1 = getRecentSearchTerms(u13)
            local v2 = if not a1.autocompleteState then
                {}
            else
                getAutocompleteTerms(u13, a1.autocompleteState)
            local v3 = {}

            for i, j in v1 do
                table.insert(v3, j)
            end

            for k, n in v2 do
                table.insert(v3, n)
            end

            for m, i5 in v3 do
                function i5.onActivate() -- Line: 357; upvalues: u97 (upval), i5 (val), m (val)
                    u97(i5.text, i5.type, m)
                end

                if i5.type == SuggestedItemTypeEnum.Recent then
                    function i5.onRemove() -- Line: 362; upvalues: u55 (upval), i5 (val), m (val)
                        u55(i5.text, m)
                    end
                end
            end

            if AXRecentlyViewedSearchItemsIXPTest.isEnabled() and u29 and u13 == "" then
                return Dash.slice(v3, 1, 5)
            end

            return v3
        end,
        v11
    )
    v10 = false

    if #v9 == 0 then
        v10 = u13 == ""
    end

    v11 = nil

    if AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
        IxpUtils.logExperimentExposure(AXRecentlyViewedSearchItemsIXPTest)

        if u29 then
            v11 = useRecentlyViewedSearchItemsWidgetProps({
                fetchSearchRecentlyViewed = a1.fetchSearchRecentlyViewed,
                toggleTryOn = a1.toggleTryOn,
                catalogAnalytics = a1.catalogAnalytics,
            })
            v10 = v10 and #v11.items == 0
        end
    end

    local v12 = if not AXRecentlyViewedSearchItemsIXPTest.isEnabled() then nil else u13 ~= ""

    if FFlagAXHideSearchTrendingChipsInAutocomplete then
        v12 = u13 ~= ""
    end

    local v13 = {
        padding = {
            top = a1.statusBarHeight or 0,
            left = if not AXRecentlyViewedSearchItemsIXPTest.isEnabled() then v1.Size.Size_300 else nil,
            right = if not AXRecentlyViewedSearchItemsIXPTest.isEnabled() then v1.Size.Size_300 else nil,
        },
        onCancelSearch = v6,
        onChangeSearchQuery = v4,
        onSubmitSearch = u73,
        onClearSearch = v7,
        shouldShowEmptyState = v10,
        hasQuery = v12,
        searchBarRef = a1.searchBarRef,
        firstSuggestedItemRef = a1.firstSuggestedItemRef,
        suggestedSearchTerms = v9,
    }
    v13.recentlyViewedItems = if not AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
        nil
    else
        if not v11 then nil else v11.items

    return v13
end