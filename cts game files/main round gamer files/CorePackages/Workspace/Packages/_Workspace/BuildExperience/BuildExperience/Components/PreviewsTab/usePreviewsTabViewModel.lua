-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PreviewsTab.usePreviewsTabViewModel
-- Decompile time: 11.50 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local GameDetail = require(Parent.GameDetail)
local Localization = require(Parent.Localization)
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore

require(Parent.DataHydration.CreatorAgentChat)

local descriptionWithGroupIcon = require(BuildExperience.utils.descriptionWithGroupIcon)
local FFlagBuildExperienceSuggestedContentRating = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local FFlagBuildExperienceUnreadDotPolish = require(BuildExperience.Flags.FFlagBuildExperienceUnreadDotPolish)
local FFlagBuildExperienceUnreadService = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local getGameDetailsNavigation = require(BuildExperience.utils.getGameDetailsNavigation)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

require(script.Parent.PreviewsTabView)

local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
require(script.Parent.usePreviewResults)

local OpenGameDetails = GameDetail.OpenGameDetails
local getRootNavigation = Navigation.getRootNavigation
local useLocalization = Localization.Hooks.useLocalization
local useNavigation = Navigation.useNavigation

local function acknowledgePlaytestOpen(a1, a2)
    -- Line: 38
    -- upvalues: FFlagBuildExperienceSuggestedContentRating (val)
    -- types: a2: number
    a1.acknowledge({
        kind = "playtest",
        trigger = "RowTap",
        event = if not FFlagBuildExperienceSuggestedContentRating then nil else "launchPlaytest",
        universeId = tostring(a2),
    })
end

return function(a1)
    -- Line: 47
    -- upvalues: useNavigation (val), useStore (val), useLocalization (val), LocalizationStrings (val)
    -- upvalues: FFlagBuildUpdatedSearchUXForGA (val), React (val), sendBuildExperienceEvent (val)
    -- upvalues: OpenGameDetails (val), getGameDetailsNavigation (val), getRootNavigation (val)
    -- upvalues: FFlagBuildExperienceUnreadService (val), FFlagBuildExperienceUnreadDotPolish (val)
    -- upvalues: descriptionWithGroupIcon (val), FFlagBuildExperienceSuggestedContentRating (val)
    -- types: a1: table
    local u2 = useNavigation()
    local u4 = useStore()
    local v1 = useLocalization({
        loadError = LocalizationStrings.MY_CREATIONS_LOAD_ERROR,
        noGames = LocalizationStrings.MY_CREATIONS_NO_GAMES,
        noSearchResults = if not FFlagBuildUpdatedSearchUXForGA then nil else LocalizationStrings.LIBRARY_SEARCH_EMPTY,
    })
    local results = a1.results
    local loadMore = results.loadMore
    local v2 = {u2, u4}
    local u30 = React.useCallback(
        function(a1)
            -- Line: 59
            -- upvalues: sendBuildExperienceEvent (upval), OpenGameDetails (upval), getGameDetailsNavigation (upval)
            -- upvalues: getRootNavigation (upval), u2 (val), u4 (val)
            -- types: a1: number
            sendBuildExperienceEvent(
                "PREVIEW_CLICK",
                {universeId = a1},
                {context = "BuildPreviews"}
            )

            OpenGameDetails(
                tostring(a1),
                getGameDetailsNavigation(getRootNavigation(u2)),
                {source = "BuildPreviews"}
            )(u4)
        end,
        v2
    )
    local v3 = {}
    local items = results.items
    local v4 = if not FFlagBuildExperienceUnreadService then nil else a1.unreadEntries or false
    local unreadStore = if not FFlagBuildExperienceUnreadDotPolish then nil else a1.unreadStore
    v3[1] = u30
    v3[2] = items
    v3[3] = v4
    v3[4] = unreadStore
    v2 = React.useMemo(
        function()
            -- Line: 77
            -- upvalues: FFlagBuildExperienceUnreadService (upval), a1 (val), results (val)
            -- upvalues: descriptionWithGroupIcon (upval), FFlagBuildExperienceUnreadDotPolish (upval)
            -- upvalues: FFlagBuildExperienceSuggestedContentRating (upval), u30 (val)
            local creatorName, v1, v2
            local v3 = nil

            if FFlagBuildExperienceUnreadService and a1.unreadEntries ~= nil then
                v1 = {}

                for i, j in a1.unreadEntries do
                    v1[j.universeId] = true
                end

                v3 = v1
            end

            v1 = table.create(#results.items)
            local v4 = nil
            local v5 = nil

            for k, n in results.items, v4, v5 do
                if v3 == nil then
                    u43 = nil
                elseif v3[tostring(n.universeId)] == true then
                    u43 = true
                else
                    local u43 = false
                end

                v2 = {universeId = n.universeId, title = n.experienceName}
                creatorName = if not n.isGroupGame then
                    n.creatorName
                else
                    descriptionWithGroupIcon(nil, true, n.creatorName)
                v2.description = creatorName
                v2.gameIcon = n.gameIcon
                v2.hasUnseenAttention = u43

                function v2.onActivated()
                    -- Line: 97
                    -- upvalues: FFlagBuildExperienceUnreadDotPolish (upval), u43 (val), a1 (upval), n (val)
                    -- upvalues: FFlagBuildExperienceSuggestedContentRating (upval), u30 (upval)
                    if FFlagBuildExperienceUnreadDotPolish and u43 == true then
                        local unreadStore = a1.unreadStore
                        local universeId = n.universeId

                        unreadStore.acknowledge({
                            kind = "playtest",
                            trigger = "RowTap",
                            event = if not FFlagBuildExperienceSuggestedContentRating then nil else "launchPlaytest",
                            universeId = tostring(universeId),
                        })
                    end

                    u30(n.universeId)
                end

                table.insert(v1, v2)
            end

            return v1
        end,
        v3
    )
    local v5 = {loadMore}
    local v6 = React.useCallback(
        function(a1) -- Line: 108; upvalues: loadMore (val); types: a1: userdata
            local Y = a1.AbsoluteCanvasSize.Y

            if not (a1.CanvasPosition.Y <= 0)
                and not (Y <= 0)
                and not (a1.AbsoluteWindowSize.Y <= 0) then
                if (math.max(0, Y - a1.AbsoluteWindowSize.Y - 250))
                    < a1.CanvasPosition.Y then
                    loadMore()
                end
            end
        end,
        v5
    )
    local refresh = results.refresh

    if FFlagBuildExperienceUnreadService then
        local refreshUnread = a1.refreshUnread
        local useCallback_3 = React.useCallback
        local v7 = {results.refresh, refreshUnread or false}
        refresh = useCallback_3(
            function() -- Line: 123; upvalues: refreshUnread (val), results (val)
                if refreshUnread ~= nil then
                    refreshUnread()
                end

                return results.refresh()
            end,
            v7
        )
    end

    v5 = {
        rows = v2,
        listStatus = results.status,
        loadError = v1.loadError,
        isLoadingMore = results.isLoadingMore,
        failedLoadMore = results.failedLoadMore,
        refresh = refresh,
        loadMoreIfNeeded = v6,
        retryLoadMore = loadMore,
    }
    local noSearchResults = if not FFlagBuildUpdatedSearchUXForGA then
        v1.noGames
    else
        if results.query == "" then v1.noGames else v1.noSearchResults
    v5.emptyText = noSearchResults

    return v5
end