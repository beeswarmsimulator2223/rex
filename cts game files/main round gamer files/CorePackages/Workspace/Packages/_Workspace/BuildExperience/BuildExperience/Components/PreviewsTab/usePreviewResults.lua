-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PreviewsTab.usePreviewResults
-- Decompile time: 12.42 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Players = game:GetService("Players")
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local CreatorGroups = require(Parent.DataHydration.CreatorGroups)
local UniverseSearch = require(Parent.DataHydration.UniverseSearch)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local GamesFilter = require(BuildExperience.Stores.GetMyCreationsFilterStore.GamesFilter)

require(BuildExperience.Stores.GetMyCreationsFilterStore)

local GetSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore)
require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)

local thumbForUniverseId = require(BuildExperience.utils.thumbForUniverseId)
local useActiveTabQuery = require(BuildExperience.utils.useActiveTabQuery)
local useCursorSearchPages = require(BuildExperience.utils.useCursorSearchPages)
local DataStatus = DataHydration.DataStatus
local useSignalState = SignalsReact.useSignalState
local u64 = {games = GamesFilter.All}
local u66 = {}
local u67 = {}

local function toPreviewItem(a1) -- Line: 76; upvalues: thumbForUniverseId (val)
    local v1 = {universeId = a1.id, experienceName = a1.name or ""}
    v1.creatorName = if typeof(a1.creatorName) ~= "string" then
        nil
    else
        if a1.creatorName == "" then nil else a1.creatorName
    v1.gameIcon = thumbForUniverseId(a1.id)
    v1.isGroupGame = a1.creatorType == "Group"

    return v1
end

local function createSource(a1, a2)
    -- Line: 86
    -- upvalues: FFlagBuildUpdatedSearchUXForGA (val)
    -- types: a1: table, a2: string
    local v1 = table.create(#a1)

    for i, j in a1 do
        v1[i] = (("%*:%*"):format(j.creatorType, j.creatorTargetId))
    end

    local v2 = table.concat(v1, ",")
    local v3 = {key = if not FFlagBuildUpdatedSearchUXForGA then v2 else ("%*\000%*"):format(a2, v2)}
    local v4 = {
        surface = "BuildPreview",
        isArchived = false,
        sortParam = "LastUpdated",
        sortOrder = "Desc",
        pageSize = 15,
        creators = a1,
    }
    v4.search = if not FFlagBuildUpdatedSearchUXForGA then nil else if a2 == "" then nil else a2
    v3.params = v4

    return v3
end

local function ignorePromiseRejection() -- Line: 107
end

local function usePreviewSources(a1, a2, a3, a4)
    -- Line: 109
    -- upvalues: React (val), useSignalState (val), GamesFilter (val), u66 (val), DataStatus (val), createSource (val)
    -- upvalues: FFlagBuildUpdatedSearchUXForGA (val)
    -- types: a2: number, a4: string
    local v1 = {a1}
    local v2 = React.useMemo(
        function() -- Line: 115; upvalues: a1 (val)
            return (a1.getAndFetchGroups("BuildPreview"))
        end,
        v1
    )
    local u12 = useSignalState(v2.data)
    local u15 = useSignalState(v2.status)
    local games = a3.games
    local groupId = a3.groupId

    return (React.useMemo(
        function()
            -- Line: 126
            -- upvalues: u12 (val), games (val), GamesFilter (upval), u66 (upval), u15 (val), DataStatus (upval)
            -- upvalues: groupId (val), createSource (upval), FFlagBuildUpdatedSearchUXForGA (upval), a4 (val), a2 (val)
            if u12 == nil and games ~= GamesFilter.SharedGames then
                local v1 = {previewGroups = u66}
                local Failed = if u15 ~= DataStatus.Failed then
                    DataStatus.NotReady
                else
                    DataStatus.Failed
                v1.status = Failed

                return v1
            end

            local groups = if u12 == nil then u66 else u12.groups
            local v2 = false
            local v3 = nil
            local v4 = nil

            for i, j in groups, v3, v4 do
                v2 = v2 or j.id == groupId
            end

            local v5 = {}

            if games ~= GamesFilter.SharedGames then
                v3 = {}
                local v6 = nil
                local v7 = nil

                for k, n in groups, v6, v7 do
                    if not v2 or games ~= GamesFilter.GroupGames or n.id == groupId then
                        table.insert(
                            v3,
                            {creatorType = "Group", creatorTargetId = n.id}
                        )
                    end
                end

                if #v3 > 0 then
                    table.insert(v5, (createSource(v3, if not FFlagBuildUpdatedSearchUXForGA then nil else a4)))
                end
            end

            if games ~= GamesFilter.GroupGames then
                table.insert(
                    v5,
                    (createSource(
                        {{creatorType = "Team", creatorTargetId = a2}},
                        if not FFlagBuildUpdatedSearchUXForGA then nil else a4
                    ))
                )
            end

            return {sources = v5, previewGroups = groups, status = DataStatus.Ready}
        end,
        {
            games,
            groupId,
            u12,
            u15,
            a2,
            if not FFlagBuildUpdatedSearchUXForGA then nil else a4,
        }
    ))
end

return function(a1)
    -- Line: 200
    -- upvalues: UniverseSearch (val), CreatorGroups (val), Players (val), FFlagBuildUpdatedSearchUXForGA (val)
    -- upvalues: useActiveTabQuery (val), GetSearchQueryStore (val), u64 (val), usePreviewSources (val)
    -- upvalues: useCursorSearchPages (val), React (val), GamesFilter (val), ignorePromiseRejection (val), u67 (val)
    -- upvalues: toPreviewItem (val)
    -- types: a1: table
    local searchStore = a1.searchStore or UniverseSearch.getUniverseSearchStore()
    local creatorGroupsStore = a1.creatorGroupsStore

    if not creatorGroupsStore then
        creatorGroupsStore = CreatorGroups.getCreatorGroupsStore()
    end

    local userId = a1.userId
        or (if not Players.LocalPlayer then 0 else Players.LocalPlayer.UserId)
    local u21 = a1.isFocused ~= false
    local v1 = if not FFlagBuildUpdatedSearchUXForGA then
        nil
    else
        useActiveTabQuery(a1.searchQueryStore or GetSearchQueryStore(), u21 and a1.isActiveTab ~= false)
    local filter = a1.filter or u64
    local v2 = usePreviewSources(creatorGroupsStore, userId, filter, if not FFlagBuildUpdatedSearchUXForGA then nil else v1)
    local u87 = useCursorSearchPages({searchStore = searchStore, sources = v2.sources})
    local refresh = u87.refresh
    local games = filter.games
    local v3 = {creatorGroupsStore, games, refresh}
    local u99 = React.useCallback(
        function() -- Line: 226; upvalues: games (val), GamesFilter (upval), creatorGroupsStore (val), refresh (val)
            if games ~= GamesFilter.SharedGames then
                creatorGroupsStore.fetchGroups("BuildPreview")
            end

            return refresh()
        end,
        v3
    )
    local u103 = React.useRef(false)
    local v4 = {u21, u99}

    React.useEffect(
        function() -- Line: 235; upvalues: u103 (val), u21 (val), u99 (val), ignorePromiseRejection (upval)
            local current = u103.current
            u103.current = u21

            if u21 and not current then
                (u99()):catch(ignorePromiseRejection)
            end
        end,
        v4
    )

    local useMemo = React.useMemo
    v4 = {u87.items}
    v3 = useMemo(
        function() -- Line: 243; upvalues: u87 (val), u67 (upval), toPreviewItem (upval)
            if #u87.items == 0 then
                return u67
            end

            local v1 = table.create(#u87.items)

            for i, j in u87.items do
                table.insert(v1, (toPreviewItem(j)))
            end

            return v1
        end,
        v4
    )
    local v5 = {items = v3}
    local status = if v2.sources ~= nil then u87.status else v2.status
    v5.status = status
    v5.query = if not FFlagBuildUpdatedSearchUXForGA then nil else v1
    v5.hasPreviews = #v3 > 0
    v5.previewGroups = v2.previewGroups
    v5.isLoadingMore = u87.isLoadingMore
    v5.failedLoadMore = u87.failedLoadMore
    v5.refresh = u99
    v5.loadMore = u87.loadMore

    return v5
end