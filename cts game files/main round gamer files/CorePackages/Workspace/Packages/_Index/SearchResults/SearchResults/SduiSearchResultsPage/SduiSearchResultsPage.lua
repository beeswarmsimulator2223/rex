-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchResultsPage.SduiSearchResultsPage
-- Decompile time: 6.15 ms

local Parent = script:FindFirstAncestor("SearchResults").Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UIBlox = require(Parent.UIBlox)
local EmptyState = UIBlox.App.Indicator.EmptyState
local Images = UIBlox.App.ImageSet.Images
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local CompositionTags = (require(Parent.AppComposition)).CompositionTags

require(Parent.VideoUtils)

local FFlagSduiSearchGuidedPills = require(Parent.SharedFlags).FFlagSduiSearchGuidedPills
local FFlagSduiReleaseSearchResultsPageState = require(Parent.SharedFlags).FFlagSduiReleaseSearchResultsPageState
local FFlagLuaAppSduiSearchResultsVideoPreview = require(Parent.SharedFlags).FFlagLuaAppSduiSearchResultsVideoPreview
local fetchSearchResultsPageIfNeeded = require(script.Parent.fetchSearchResultsPageIfNeeded)
local getSearchResultsPageConfigKey = require(script.Parent.getSearchResultsPageConfigKey)
local useIsSearchResultsPageEmpty = require(script.Parent.useIsSearchResultsPageEmpty)
local SduiSearchGuidedPillScope = require(script.Parent.GuidedPill.SduiSearchGuidedPillScope)
local searchGuidedPillRequest = require(script.Parent.GuidedPill.searchGuidedPillRequest)
local SearchPage = AppPage.SearchPage
local u81 = Images["icons/status/oof_xlarge"]

return React.memo(function(a1)
    -- Line: 42
    -- upvalues: getSearchResultsPageConfigKey (val), React (val), SduiLoadTimer (val), SearchPage (val)
    -- upvalues: fetchSearchResultsPageIfNeeded (val), FFlagSduiSearchGuidedPills (val), getSduiClientPageScope (val)
    -- upvalues: FFlagSduiReleaseSearchResultsPageState (val), SduiSearchGuidedPillScope (val), getSduiApiStore (val)
    -- upvalues: searchGuidedPillRequest (val), useIsSearchResultsPageEmpty (val), useLocalization (val)
    -- upvalues: SduiPageEntryPoint (val), CompositionTags (val), EmptyState (val), u81 (val)
    -- upvalues: FFlagLuaAppSduiSearchResultsVideoPreview (val)
    -- types: a1: table
    local searchKeyword = a1.searchKeyword
    local searchUuid = a1.searchUuid
    local globalSessionId = a1.globalSessionId
    local pageTopPadding = a1.pageTopPadding
    local u7 = getSearchResultsPageConfigKey(searchUuid)
    local v1 = {u7}
    local u13 = React.useMemo(
        function() -- Line: 49; upvalues: SduiLoadTimer (upval), SearchPage (upval)
            return SduiLoadTimer.createLoadTimer(SearchPage)
        end,
        v1
    )
    local v2 = {searchKeyword, searchUuid, globalSessionId, u13}

    React.useEffect(
        function()
            -- Line: 53
            -- upvalues: searchKeyword (val), fetchSearchResultsPageIfNeeded (upval), searchUuid (val)
            -- upvalues: globalSessionId (val), u13 (val)
            if searchKeyword and searchKeyword ~= "" then
                fetchSearchResultsPageIfNeeded(searchKeyword, searchUuid, globalSessionId, u13)
            end
        end,
        v2
    )

    if FFlagSduiSearchGuidedPills then
        v2 = {u7}
        React.useMemo(
            function() -- Line: 61; upvalues: getSduiClientPageScope (upval), u7 (val)
                return getSduiClientPageScope(u7)
            end,
            v2
        )
    end

    if FFlagSduiReleaseSearchResultsPageState then
        v2 = {u7}
        React.useEffect(
            function()
                -- Line: 66
                -- upvalues: FFlagSduiSearchGuidedPills (upval), SduiSearchGuidedPillScope (upval), u7 (val)
                -- upvalues: getSduiApiStore (upval)
                return function()
                    -- Line: 67
                    -- upvalues: FFlagSduiSearchGuidedPills (upval), SduiSearchGuidedPillScope (upval), u7 (upval)
                    -- upvalues: getSduiApiStore (upval)
                    if FFlagSduiSearchGuidedPills then
                        SduiSearchGuidedPillScope.clear(u7)
                    end

                    getSduiApiStore().releaseConfigKey(u7)
                end
            end,
            v2
        )
    end

    v2 = {
        searchKeyword,
        searchUuid,
        globalSessionId,
        if not FFlagSduiSearchGuidedPills then nil else u7,
    }
    local v3 = React.useCallback(
        function()
            -- Line: 77
            -- upvalues: searchKeyword (val), SduiLoadTimer (upval), SearchPage (upval)
            -- upvalues: FFlagSduiSearchGuidedPills (upval), searchGuidedPillRequest (upval), u7 (val)
            -- upvalues: fetchSearchResultsPageIfNeeded (upval), searchUuid (val), globalSessionId (val)
            if searchKeyword and searchKeyword ~= "" then
                local v1 = SduiLoadTimer.createLoadTimer(SearchPage)
                v1.start("refresh")

                if FFlagSduiSearchGuidedPills then
                    searchGuidedPillRequest.refreshFeed({configKey = u7, loadTimer = v1})
                    return
                end

                fetchSearchResultsPageIfNeeded(searchKeyword, searchUuid, globalSessionId, v1, true)
            end
        end,
        v2
    )
    v1 = useIsSearchResultsPageEmpty(u7)
    v2 = useLocalization({noResultsFound = "CommonUI.Controls.NoResultsFound"})

    if searchKeyword and searchKeyword ~= "" then
        return React.createElement(
            SduiPageEntryPoint,
            {
                includeNavigationHeaderBar = false,
                appPage = SearchPage,
                configKey = u7,
                pageTimer = u13,
                refresh = v3,
                contentTag = CompositionTags.ContentRegion.Body,
                pageTopPadding = if not v1 then pageTopPadding else nil,
                resolvedSlot = if not v1 then
                    nil
                else
                    React.createElement(
                        EmptyState,
                        {icon = u81, text = v2.noResultsFound}
                    ),
                onScrollDirectionChanged = a1.onScrollDirectionChanged,
                videoPlaybackContext = if not FFlagLuaAppSduiSearchResultsVideoPreview then nil else a1.videoPlaybackContext,
            }
        )
    end

    return nil
end)