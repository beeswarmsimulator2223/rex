-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MyCreationsFilter.useMyCreationsFilterViewModel
-- Decompile time: 15.41 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorGroups = require(Parent.DataHydration.CreatorGroups)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceFiltersSaveLabel = require(BuildExperience.Flags.FFlagBuildExperienceFiltersSaveLabel)
local FFlagBuildExperiencePreviewsTab = require(BuildExperience.Flags.FFlagBuildExperiencePreviewsTab)
local GamesFilter = require(BuildExperience.Stores.GetMyCreationsFilterStore.GamesFilter)
local GetMyCreationsFilterStore = require(BuildExperience.Stores.GetMyCreationsFilterStore)
local matchesSearchQuery = require(BuildExperience.utils.matchesSearchQuery)
local useClosableFocusRoot = require(BuildExperience.utils.useClosableFocusRoot)

require(script.Parent.MyCreationsFilterView)

local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local u59 = {games = "MyGames"}
local u60 = {"All", "MyGames", "GroupGames", "SharedGames"}

local function getGroupIcon(a1) -- Line: 44; types: a1: number
    return string.format("rbxthumb://type=GroupIcon&id=%d&w=150&h=150", a1)
end

return function(a1)
    -- Line: 48
    -- upvalues: GetMyCreationsFilterStore (val), CreatorGroups (val), React (val), useSignalState (val), u59 (val)
    -- upvalues: u60 (val), FFlagBuildExperiencePreviewsTab (val), LocalizationStrings (val)
    -- upvalues: FFlagBuildExperienceFiltersSaveLabel (val), useLocalization (val), useClosableFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), GamesFilter (val), matchesSearchQuery (val)
    -- types: a1: table
    local filterStore = a1.filterStore

    if not filterStore then
        filterStore = GetMyCreationsFilterStore()
    end

    local v1 = filterStore.useFilter()
    local creatorGroupsStore = a1.creatorGroupsStore

    if not creatorGroupsStore then
        creatorGroupsStore = CreatorGroups.getCreatorGroupsStore()
    end

    local v2 = {creatorGroupsStore}
    local v3 = useSignalState(
        (React.useMemo(
            function() -- Line: 52; upvalues: creatorGroupsStore (val)
                return (creatorGroupsStore.getAndFetchGroups("Build"))
            end,
            v2
        )).data
    )
    local groups = if v3 == nil then nil else v3.groups
    local u33 = u59
    local u35 = u60

    if FFlagBuildExperiencePreviewsTab then
        groups = a1.groups or groups
        u33 = a1.defaultFilter or u33
        u35 = a1.options or u35
    end

    local v4 = {
        all = LocalizationStrings.MY_CREATIONS_FILTER_ALL,
        allGames = LocalizationStrings.MY_CREATIONS_FILTER_ALL_GAMES,
    }
    local MY_CREATIONS_FILTER_SAVE = if not FFlagBuildExperienceFiltersSaveLabel then
        LocalizationStrings.MY_CREATIONS_FILTER_APPLY
    else
        LocalizationStrings.MY_CREATIONS_FILTER_SAVE
    v4.apply = MY_CREATIONS_FILTER_SAVE
    v4.games = LocalizationStrings.MY_CREATIONS_FILTER_GAMES
    v4.groupGames = LocalizationStrings.MY_CREATIONS_FILTER_GROUP_GAMES
    v4.groups = LocalizationStrings.MY_CREATIONS_FILTER_GROUPS
    v4.myGames = LocalizationStrings.MY_CREATIONS_FILTER_MY_GAMES
    v4.reset = LocalizationStrings.MY_CREATIONS_FILTER_RESET
    v4.searchGroups = LocalizationStrings.MY_CREATIONS_FILTER_SEARCH_GROUPS
    v4.sharedGames = LocalizationStrings.MY_CREATIONS_FILTER_SHARED_GAMES
    v4.title = LocalizationStrings.MY_CREATIONS_FILTER_TITLE
    local v5 = useLocalization(v4)
    local all = v5.all
    local allGames = v5.allGames
    local groupGames = v5.groupGames
    local myGames = v5.myGames
    local sharedGames = v5.sharedGames
    local u79, u80 = React.useState(v1)
    local u84, u85 = React.useState("")
    local v6, u90 = React.useState(false)
    local v7 = {filterStore}
    local v8 = React.useCallback(
        function() -- Line: 90; upvalues: u80 (val), filterStore (val), u85 (val), u90 (val)
            u80(filterStore.getFilter())
            u85("")
            u90(true)
        end,
        v7
    )
    local v9 = React.useCallback(
        function() -- Line: 96; upvalues: u90 (val)
            u90(false)
        end,
        {}
    )
    v7 = useClosableFocusRoot({
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        isOpen = v6,
        onClose = v9,
    })
    local v10 = {u35}
    local v11 = React.useCallback(
        function(a1) -- Line: 106; upvalues: u35 (ref), u80 (val); types: a1: string
            if table.find(u35, a1) then
                u80(function(a1_2) -- Line: 109; upvalues: a1 (val)
                    return {
                        games = a1,
                        groupId = if a1 ~= "GroupGames" then nil else a1_2.groupId,
                    }
                end)
            end
        end,
        v10
    )
    local u123 = React.useCallback(
        function(a1) -- Line: 118; upvalues: u80 (val); types: a1: number
            u80(function(a1_2) -- Line: 119; upvalues: a1 (val)
                return {games = "GroupGames", groupId = if a1_2.groupId ~= a1 then a1 else nil}
            end)
        end,
        {}
    )
    local v12 = {u79, filterStore}
    v10 = React.useCallback(
        function() -- Line: 127; upvalues: filterStore (val), u79 (val), u90 (val)
            filterStore.setFilter(u79)
            u90(false)
        end,
        v12
    )
    local v13 = {u33}
    local v14 = React.useCallback(
        function() -- Line: 132; upvalues: u80 (val), u33 (ref), u85 (val)
            u80(u33)
            u85("")
        end,
        v13
    )
    local u144 = true

    if groups ~= nil then
        u144 = #groups == 0
    end

    local v15 = {all, groupGames, u144, myGames, sharedGames, u35}
    v13 = React.useMemo(
        function()
            -- Line: 140
            -- upvalues: FFlagBuildExperiencePreviewsTab (upval), GamesFilter (upval), all (val), myGames (val)
            -- upvalues: groupGames (val), sharedGames (val), u35 (ref), u144 (val)
            local v1

            if not FFlagBuildExperiencePreviewsTab then
                v1 = {{value = "All", label = all}, {value = "MyGames", label = myGames}}

                if not u144 then
                    table.insert(
                        v1,
                        {value = "GroupGames", label = groupGames}
                    )
                end

                table.insert(
                    v1,
                    {value = "SharedGames", label = sharedGames}
                )

                return v1
            end

            v1 = {
                [GamesFilter.All] = all,
                [GamesFilter.MyGames] = myGames,
                [GamesFilter.GroupGames] = groupGames,
                [GamesFilter.SharedGames] = sharedGames,
            }
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in u35, v3, v4 do
                if not u144 or j ~= GamesFilter.GroupGames then
                    table.insert(
                        v2,
                        {value = j, label = v1[j]}
                    )
                end
            end

            return v2
        end,
        v15
    )
    local groupId = u79.groupId
    local v16 = {u84, groups, u123, groupId}
    v15 = React.useMemo(
        function()
            -- Line: 170
            -- upvalues: groups (ref), matchesSearchQuery (upval), u84 (val), groupId (val), u123 (val)
            local v1 = {}

            if groups == nil then
                return v1
            end

            local v2 = nil
            local v3 = nil

            for i, j in groups, v2, v3 do
                if matchesSearchQuery(j.name, u84) then
                    table.insert(
                        v1,
                        {
                            id = j.id,
                            name = j.name,
                            icon = string.format("rbxthumb://type=GroupIcon&id=%d&w=150&h=150", j.id),
                            isSelected = j.id == groupId,
                            onActivated = function() -- Line: 182; upvalues: u123 (upval), j (val)
                                u123(j.id)
                            end,
                        }
                    )
                end
            end

            return v1
        end,
        v16
    )
    local name = nil

    if v1.games == "GroupGames" and v1.groupId ~= nil and groups ~= nil then
        for i, j in groups do
            if j.id == v1.groupId then
                name = j.name
                break
            end
        end
    end

    local v17 = {
        LayoutOrder = a1.LayoutOrder,
        label = if name == nil then
            if v1.games ~= "MyGames" then
                if v1.games ~= "GroupGames" then
                    if v1.games ~= "SharedGames" then allGames else sharedGames
                else
                    groupGames
            else
                myGames
        else
            name,
        onOpenSheet = v8,
        isSheetOpen = v6,
        onSheetClosed = v9,
        focusRootRef = v7,
        titleText = v5.title,
        gamesLegend = v5.games,
        gamesOptions = v13,
        selectedGames = u79.games,
        onGamesChanged = v11,
    }
    local v18 = false

    if u79.games == "GroupGames" then
        v18 = false

        if groups ~= nil then
            v18 = #groups > 0
        end
    end

    v17.isGroupsVisible = v18
    v17.groupsLegend = v5.groups
    v17.groupSearchText = u84
    v17.groupSearchPlaceholder = v5.searchGroups
    v17.onGroupSearchTextChanged = u85
    v17.groups = v15
    v17.applyText = v5.apply
    v17.resetText = v5.reset
    v17.onApply = v10
    v17.onReset = v14
    v17.testId = a1.testId

    return v17
end