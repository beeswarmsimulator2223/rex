-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MyCreationsTab.useMyCreationsResults
-- Decompile time: 118.01 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local Players = game:GetService("Players")
local FIntMyCreationsSessionListPollingIntervalSeconds = require(BuildExperience.Flags.FIntMyCreationsSessionListPollingIntervalSeconds)
local FFlagBuildExperienceMyCreationsFindSessionsByUniverse = require(BuildExperience.Flags.FFlagBuildExperienceMyCreationsFindSessionsByUniverse)
local FFlagBuildWithGroups = require(BuildExperience.Flags.FFlagBuildWithGroups)
local FFlagBuildExperienceCursorSearchPages = require(BuildExperience.Flags.FFlagBuildExperienceCursorSearchPages)
local FFlagBuildExperienceSuggestedContentRating = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local FFlagBuildExperienceUnreadDotPolish = require(BuildExperience.Flags.FFlagBuildExperienceUnreadDotPolish)
local FFlagBuildExperienceUnreadService = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local FFlagBuildExperienceUnreadMetrics = require(BuildExperience.Flags.FFlagBuildExperienceUnreadMetrics)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local unreadDotTelemetry = if not FFlagBuildExperienceUnreadMetrics then
    nil
else
    require(BuildExperience.Telemetry.unreadDotTelemetry)
local FFlagBuildExperienceStepList = require(BuildExperience.Flags.FFlagBuildExperienceStepList)
local Localization = require(Parent.Localization)
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = Localization.Hooks.useLocalization
local LocalizationRoactContext = Localization.LocalizationRoactContext
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local CreatorGroups = require(Parent.DataHydration.CreatorGroups)
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local UniverseSearch = require(Parent.DataHydration.UniverseSearch)
local u101 = CreatorAgentChat.FFlagBuildExperienceGameListLiveHeader and FFlagBuildExperienceStepList
local useLiveHeaderLabels = if not u101 then nil else require(script.Parent.useLiveHeaderLabels)
local FFlagBuildExperienceGameListSaveTitle = u101

if FFlagBuildExperienceGameListSaveTitle then
    FFlagBuildExperienceGameListSaveTitle = CreatorAgentChat.FFlagBuildExperienceGameListSaveTitle
end

local PrivacyType = UniverseConfiguration.PrivacyType
local escapeRichText = require(BuildExperience.utils.escapeRichText)
local thumbForUniverseId = require(BuildExperience.utils.thumbForUniverseId)
local useActiveTabQuery = require(BuildExperience.utils.useActiveTabQuery)
local useCursorSearchPages = require(BuildExperience.utils.useCursorSearchPages)
local GetBuildExperienceRefreshStore = require(BuildExperience.Stores.GetBuildExperienceRefreshStore)
local GetCreatorAgentResumeStore = require(BuildExperience.Stores.GetCreatorAgentResumeStore)

require(BuildExperience.Stores.GetMyCreationsFilterStore)

local GetSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore)
require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)

local useSignalState = SignalsReact.useSignalState
local u161 = if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then 50 else 15
local u162 = {}
local u163 = {games = "All"}

local function privacyLabelForSearchItem(a1, a2)
    -- Line: 179
    -- upvalues: UniverseConfiguration (val), PrivacyType (val)
    -- types: a2: table
    if UniverseConfiguration.getPrivacyTypeForAudiences(a1.audiences) == PrivacyType.Public then
        return a2.live
    end

    return nil
end

local function universeSearchParamsForPage(a1, a2, a3)
    -- Line: 185
    -- upvalues: u161 (val)
    -- types: a1: number, a2: string, a3: number
    return {
        creatorType = "User",
        surface = "CreatorHubCreations",
        isArchived = false,
        isTeamCreateEnabled = true,
        sortParam = "LastUpdated",
        sortOrder = "Desc",
        needsAssetOptions = true,
        creatorTargetId = a1,
        pageIndex = a3,
        pageSize = u161,
        search = if a2 == "" then nil else a2,
    }
end

local function multiCreatorSearchParamsForPage(a1, a2, a3)
    -- Line: 205
    -- upvalues: u161 (val)
    -- types: a1: table, a2: string, a3: string?
    return {
        surface = "Build",
        isArchived = false,
        isTeamCreateEnabled = true,
        sortParam = "LastUpdated",
        sortOrder = "Desc",
        needsAssetOptions = true,
        creators = a1,
        pageSize = u161,
        cursor = a3,
        search = if a2 == "" then nil else a2,
    }
end

local function keyForCreators(a1) -- Line: 224; types: a1: table?
    if a1 == nil then
        return nil
    end

    local v1 = table.create(#a1)

    for i, j in a1 do
        v1[i] = (("%*:%*"):format(j.creatorType, j.creatorTargetId))
    end

    return table.concat(v1, ",")
end

local function isCursorRequested(a1, a2) -- Line: 235; types: a1: table?, a2: string
    if a1 == nil then
        return false
    end

    for i, j in a1 do
        if j == a2 then
            return true
        end
    end

    return false
end

local function descriptionForSessionStatus(a1, a2) -- Line: 247; types: a2: table
    local sessionStatus
    local _meta = a1._meta and a1._meta._roblox

    if (if not _meta then nil else _meta.sessionStatus) == nil then
        return nil
    end

    return a2[sessionStatus]
end

local function requestHandleToPromise(a1) -- Line: 256; upvalues: Promise (val)
    return Promise.new(function(a1_2, a2) -- Line: 257; upvalues: a1 (val)
        task.spawn(function() -- Line: 258; upvalues: a1 (upval), a1_2 (val), a2 (val)
            while a1.state(false).status == "pending" do
                task.wait()
            end

            local v1 = a1.state(false)

            if v1.status == "succeeded" then
                a1_2(v1.result)
                return
            end

            a2(v1.error)
        end)
    end)
end

local function ignorePromiseRejection() -- Line: 273
end

local function getSessionUniverseId(a1) -- Line: 275
    local _meta = a1._meta and a1._meta._roblox

    if _meta == nil then
        return nil
    end

    local universeId = _meta.universeId

    if typeof(universeId) == "number" and universeId ~= 0 then
        return universeId
    end

    return nil
end

local function buildLatestSessionByUniverseId(a1) -- Line: 287; types: a1: table
    local _meta, universeId, v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        _meta = j._meta and j._meta._roblox

        if _meta ~= nil then
            universeId = _meta.universeId
            v1 = if typeof(universeId) ~= "number" then
                nil
            else
                if universeId ~= 0 then universeId else nil
        else
            v1 = nil
        end

        if v1 ~= nil and v2[v1] == nil then
            v2[v1] = j
        end
    end

    return v2
end

local function useUniverseSessions(a1, a2)
    -- Line: 298
    -- upvalues: React (val), Promise (val), ignorePromiseRejection (val), Signals (val), useSignalState (val)
    -- types: a2: table
    local u5, u6 = React.useState({})
    local u10 = React.useRef(u5)
    u10.current = u5
    local u14 = React.useRef({})
    local u18 = React.useRef(a2)
    u18.current = a2
    local u22 = React.useRef(true)

    React.useEffect(
        function() -- Line: 317; upvalues: u22 (val)
            u22.current = true
            return function() -- Line: 319; upvalues: u22 (upval)
                u22.current = false
            end
        end,
        {}
    )

    local v1 = {a1}
    local u33 = React.useCallback(
        function(a1_2)
            -- Line: 324
            -- upvalues: u18 (val), u14 (val), u10 (val), a1 (val), Promise (upval), u22 (val), u6 (val)
            -- types: a1_2: boolean
            local v1, v2, v3
            local v4 = {}
            local v5 = nil
            local v6 = nil

            for i, j in u18.current, v5, v6 do
                if not j.isArchived then
                    local id = j.id
                    v3 = u14.current[id]

                    if v3 ~= nil then
                        table.insert(v4, v3.promise)
                    elseif a1_2 or u10.current[id] == nil then
                        local u35 = a1.sessionFindByUniverse({
                            sort = "desc",
                            application = "build",
                            filterByPinForBuild = true,
                            universeId = id,
                        })
                        v1 = {handle = u35}
                        u14.current[id] = v1
                        v2 = (Promise.new(function(a1, a2) -- Line: 257; upvalues: u35 (val)
                            task.spawn(function() -- Line: 258; upvalues: u35 (upval), a1 (val), a2 (val)
                                while u35.state(false).status == "pending" do
                                    task.wait()
                                end

                                local v1 = u35.state(false)

                                if v1.status == "succeeded" then
                                    a1(v1.result)
                                    return
                                end

                                a2(v1.error)
                            end)
                        end)):andThen(
                            function()
                                -- Line: 347
                                -- upvalues: u14 (upval), id (val), u35 (val), u22 (upval), u10 (upval), u6 (upval)
                                local v1 = u14.current[id]

                                if v1 ~= nil and v1.handle == u35 then
                                    u14.current[id] = nil

                                    if u22.current then
                                        local v2 = table.clone(u10.current)
                                        v2[id] = u35
                                        u10.current = v2

                                        u6(v2)
                                    end
                                end
                            end,
                            function(a1) -- Line: 359; upvalues: u14 (upval), id (val), u35 (val), Promise (upval)
                                local v1 = u14.current[id]

                                if v1 ~= nil and v1.handle == u35 then
                                    u14.current[id] = nil
                                end

                                return Promise.reject(a1)
                            end
                        )
                        v1.promise = v2

                        table.insert(v4, v2)
                    end
                end
            end

            return Promise.all(v4)
        end,
        v1
    )
    local v2 = {a2, u33}

    React.useEffect(
        function() -- Line: 373; upvalues: u33 (val), ignorePromiseRejection (upval)
            (u33(false)):catch(ignorePromiseRejection)
        end,
        v2
    )

    v2 = {a2, u5}
    local v3 = {u33}

    return {
        entries = useSignalState(
            (React.useMemo(
                function() -- Line: 377; upvalues: Signals (upval), a2 (val), u5 (val)
                    return Signals.createComputed(function(a1) -- Line: 378; upvalues: a2 (upval), u5 (upval)
                        local sessions, v1, v2, v3
                        local v4 = {}
                        local v5 = nil
                        local v6 = nil

                        for i, j in a2, v5, v6 do
                            v2 = u5[j.id]
                            v3 = if v2 == nil then nil else v2.state(a1)

                            if v3 ~= nil and v3.status == "succeeded" and v3.result ~= nil then
                                sessions = v3.result.sessions
                                v1 = if typeof(sessions) ~= "table" then nil else sessions[1]

                                if v1 ~= nil then
                                    table.insert(v4, v1)
                                end
                            end
                        end

                        return v4
                    end)
                end,
                v2
            ))
        ),
        refresh = React.useCallback(
            function() -- Line: 395; upvalues: u33 (val)
                return u33(true)
            end,
            v3
        ),
    }
end

local function markUnreadRows(a1, a2, a3)
    -- Line: 407
    -- upvalues: CreatorAgentChat (val), FFlagBuildExperienceSuggestedContentRating (val)
    -- types: a1: table, a2: table, a3: number?
    local v1, v2, v3
    local v4 = {}

    for i, j in a2 do
        v4[j.universeId] = j
    end

    local v5 = table.create(#a1)
    local v6 = nil
    local v7 = nil

    for k, n in a1, v6, v7 do
        v1 = v4[tostring(n.universeId)]
        v2 = table.clone(n)
        v3 = false

        if v1 ~= nil then
            v3 = CreatorAgentChat.unreadGameDots.showsDot(v1, n.universeId == a3, FFlagBuildExperienceSuggestedContentRating)
        end

        v2.hasUnseenAttention = v3

        if FFlagBuildExperienceSuggestedContentRating then
            v3 = false

            if v1 ~= nil then
                v3 = CreatorAgentChat.unreadGameDots.hasRating(v1)
            end

            v2.hasPublishAttention = v3
        end

        v5[k] = v2
    end

    return v5
end

local function buildUniverseItems(a1, a2, a3, a4, a5)
    -- Line: 434
    -- upvalues: buildLatestSessionByUniverseId (val), u101 (val), FFlagBuildExperienceGameListSaveTitle (val)
    -- upvalues: UniverseConfiguration (val), PrivacyType (val), thumbForUniverseId (val), FFlagBuildWithGroups (val)
    -- types: a1: table, a2: table, a3: table, a4: table, a5: function?
    local _meta, _roblox, id, name, sessionStatus, v1, v2, v3, v4
    local v5 = buildLatestSessionByUniverseId(a2)
    local v6 = {}
    local v7 = nil
    local v8 = nil
    local v9, v10, v11 = a5, a3, a4

    for i, j in a1, v7, v8 do
        if not j.isArchived then
            id = j.id
            v1 = v5[id]
            _roblox = if not u101 then
                nil
            else
                if not v1 then nil else if not v1._meta then nil else v1._meta._roblox
            name = j.name
            v2 = if typeof(name) ~= "string" then
                v9(id)
            else
                if name == "" then v9(id) else name
            v3 = {
                sessionId = if not v1 then nil else v1.sessionId,
                universeId = id,
                placeId = j.rootPlaceId,
                experienceName = v2,
            }
            v3.creatorName = if typeof(j.creatorName) ~= "string" then
                nil
            else
                if j.creatorName == "" then nil else j.creatorName

            if not v1 then
                v4 = nil
            else
                _meta = v1._meta and v1._meta._roblox
                sessionStatus = if not _meta then nil else _meta.sessionStatus
                v4 = if sessionStatus ~= nil then v10[sessionStatus] else nil
            end

            v3.description = v4
            v3.sessionStatus = if not _roblox then nil else _roblox.sessionStatus
            v3.sessionStatusUpdatedAt = if not _roblox then nil else _roblox.sessionStatusUpdatedAt
            v3.lastSaveTitle = if not FFlagBuildExperienceGameListSaveTitle or not _roblox then
                nil
            else
                if typeof(_roblox.lastSaveTitle) ~= "string" then
                    nil
                else
                    if _roblox.lastSaveTitle == "" then nil else _roblox.lastSaveTitle
            v3.visibilityLabel = if (UniverseConfiguration.getPrivacyTypeForAudiences(j.audiences))
                ~= PrivacyType.Public then
                nil
            else
                v11.live
            v3.gameIcon = thumbForUniverseId(id)
            v3.isGroupGame = if not FFlagBuildWithGroups then nil else j.creatorType == "Group"

            table.insert(v6, v3)
        end
    end

    return v6
end

local function useUniverseSearchList(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 487
    -- upvalues: React (val), FFlagBuildWithGroups (val), keyForCreators (val), u161 (val), Signals (val), u162 (val)
    -- upvalues: useSignalState (val), FFlagBuildExperienceMyCreationsFindSessionsByUniverse (val)
    -- upvalues: useUniverseSessions (val), Promise (val), ignorePromiseRejection (val), buildUniverseItems (val)
    -- types: a2: number, a3: string, a4: boolean, a5: table, a6: table, a7: table, a8: function?, a10: table?
    local u13 = React.useRef({})
    local u17 = React.useRef(a3)
    u17.current = a3
    local creators = if not FFlagBuildWithGroups then nil else a10.creators
    local u26 = if not FFlagBuildWithGroups then nil else keyForCreators(creators)
    local u33 = if not FFlagBuildWithGroups then nil else React.useRef(creators)

    if FFlagBuildWithGroups then
        u33.current = creators
    end

    local u53, u54 = React.useState({
        query = a3,
        pageIndexes = {0},
        creators = creators,
        cursors = if not FFlagBuildWithGroups then nil else {},
    })
    local v1 = {u53, a1, a2}
    local u72 = React.useMemo(
        function() -- Line: 515; upvalues: FFlagBuildWithGroups (upval), u53 (val), u161 (upval), a1 (val), a2 (val)
            local query, v1
            local v2 = {}

            if not FFlagBuildWithGroups then
                local getSearch_2, query_2
                local v3 = nil
                local v4 = nil

                for i, j in u53.pageIndexes, v3, v4 do
                    getSearch_2 = a1.getSearch
                    query_2 = u53.query

                    table.insert(
                        v2,
                        (getSearch_2({
                            creatorType = "User",
                            surface = "CreatorHubCreations",
                            isArchived = false,
                            isTeamCreateEnabled = true,
                            sortParam = "LastUpdated",
                            sortOrder = "Desc",
                            needsAssetOptions = true,
                            creatorTargetId = a2,
                            pageIndex = j,
                            pageSize = u161,
                            search = if query_2 == "" then nil else query_2,
                        }))
                    )
                end

                return v2
            end

            local creators = u53.creators

            if creators == nil then
                return v2
            end

            local cursors = u53.cursors or {}
            local v5 = nil
            local v6 = nil

            for k, n in u53.pageIndexes, v5, v6 do
                query = u53.query
                v1 = cursors[n]

                table.insert(
                    v2,
                    (a1.getSearch({
                        surface = "Build",
                        isArchived = false,
                        isTeamCreateEnabled = true,
                        sortParam = "LastUpdated",
                        sortOrder = "Desc",
                        needsAssetOptions = true,
                        creators = creators,
                        pageSize = u161,
                        cursor = v1,
                        search = if query == "" then nil else query,
                    }))
                )
            end

            return v2
        end,
        v1
    )
    local useMemo_2 = React.useMemo
    local v2 = {u53.pageIndexes, u53.cursors, u72}
    local u83 = useSignalState(
        (useMemo_2(
            function()
                -- Line: 537
                -- upvalues: Signals (upval), u72 (val), u162 (upval), FFlagBuildWithGroups (upval), u53 (val)
                -- upvalues: u161 (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 538
                    -- upvalues: u72 (upval), u162 (upval), FFlagBuildWithGroups (upval), u53 (upval), u161 (upval)
                    local data, v1, v2, v3
                    local v4 = {}
                    local v5 = {}
                    local v6 = nil
                    local v7 = nil
                    local v8 = 0
                    local v9 = 0
                    local v10 = "NotReady"
                    local v11 = "NotReady"
                    local v12 = nil
                    local v13 = nil
                    local v14 = a1

                    for i, j in u72, v12, v13 do
                        v3 = j.data(v14)
                        v10 = j.status(v14)

                        if i == 1 then
                            v11 = v10
                        end

                        if v3 ~= nil then
                            v6 = v3
                            v7 = v3.totalResults or v3.totalHits or v7
                            data = v3.data or u162
                            v8 = v8 + #data
                            v9 = 0

                            for k, n in data do
                                if not v5[n.id] then
                                    v5[n.id] = true
                                    v9 = v9 + 1

                                    table.insert(v4, n)
                                end
                            end
                        end
                    end

                    local v15 = nil
                    v12 = nil
                    v13 = nil

                    if not FFlagBuildWithGroups then
                        if v10 ~= "Ready" then
                            if v10 == "Failed" and #u72 > 1 then
                                v13 = u53.pageIndexes[#u53.pageIndexes]
                            end
                        elseif v6 ~= nil then
                            local nextResultIndex = v6.nextResultIndex

                            if nextResultIndex ~= nil then
                                v15 = nextResultIndex / u161
                            elseif v7 ~= nil and v8 < v7 then
                                v15 = u53.pageIndexes[#u53.pageIndexes] + 1
                            end

                            if v15 ~= nil then
                                if v15 < 0 or table.find(u53.pageIndexes, v15) then
                                    v15 = nil
                                end
                            end
                        elseif v10 == "Failed" and #u72 > 1 then
                            v13 = u53.pageIndexes[#u53.pageIndexes]
                        end
                    elseif v10 ~= "Ready" then
                        if v10 == "Failed" and #u72 > 1 then
                            v13 = u53.pageIndexes[#u53.pageIndexes]
                        end
                    elseif v6 ~= nil then
                        local nextCursor = v6.nextCursor

                        if nextCursor ~= nil and nextCursor ~= "" and v9 > 0 then
                            local cursors = u53.cursors

                            if cursors ~= nil then
                                for m, i5 in cursors do
                                    if i5 == nextCursor then
                                        if false then
                                            v15 = #u53.pageIndexes
                                            v12 = nextCursor
                                        end

                                        v1 = {
                                            items = v4,
                                            status = v11,
                                            nextPageIndex = v15,
                                            nextCursor = v12,
                                            failedPageIndex = v13,
                                        }
                                        v2 = false

                                        if #u72 > 1 then
                                            v2 = v10 == "NotReady"
                                        end

                                        v1.isLoadingMore = v2

                                        return v1
                                    end
                                end
                            end

                            if true then
                                v15 = #u53.pageIndexes
                                v12 = nextCursor
                            end
                        end
                    elseif v10 == "Failed" and #u72 > 1 then
                        v13 = u53.pageIndexes[#u53.pageIndexes]
                    end

                    v1 = {
                        items = v4,
                        status = v11,
                        nextPageIndex = v15,
                        nextCursor = v12,
                        failedPageIndex = v13,
                    }
                    v2 = false

                    if #u72 > 1 then
                        v2 = v10 == "NotReady"
                    end

                    v1.isLoadingMore = v2

                    return v1
                end)
            end,
            v2
        ))
    )
    local u94 = if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then
        nil
    else
        useUniverseSessions(a9, u83.items)
    local v3 = {a1, a2}
    local u109 = React.useCallback(
        function(a1_2, a2_2, a3, a4, a5)
            -- Line: 629
            -- upvalues: FFlagBuildWithGroups (upval), keyForCreators (upval), u13 (val), u161 (upval), a2 (val)
            -- upvalues: a1 (val)
            -- types: a1_2: string, a2_2: number, a3: boolean?, a4: string?, a5: table?
            local u22 = if not FFlagBuildWithGroups then
                ("%*\000%*"):format(a2_2, a1_2)
            else
                ("%*\000%*\000%*\000%*"):format(a2_2, a1_2, a4 or "", (keyForCreators(a5)) or "")

            if a3 then
                u13.current[u22] = nil
            end

            local v1 = u13.current[u22]

            if v1 ~= nil then
                return v1
            end

            local v2 = if not FFlagBuildWithGroups then
                {
                    creatorType = "User",
                    surface = "CreatorHubCreations",
                    isArchived = false,
                    isTeamCreateEnabled = true,
                    sortParam = "LastUpdated",
                    sortOrder = "Desc",
                    needsAssetOptions = true,
                    creatorTargetId = a2,
                    pageIndex = a2_2,
                    pageSize = u161,
                }
            else
                {
                    surface = "Build",
                    isArchived = false,
                    isTeamCreateEnabled = true,
                    sortParam = "LastUpdated",
                    sortOrder = "Desc",
                    needsAssetOptions = true,
                    creators = a5,
                    pageSize = u161,
                    cursor = a4,
                }
            v2.search = if a1_2 == "" then nil else a1_2
            local u54 = nil
            u54 = (a1.refreshSearch(v2)):finally(function() -- Line: 651; upvalues: u13 (upval), u22 (val), u54 (ref)
                if u13.current[u22] == u54 then
                    u13.current[u22] = nil
                end
            end)
            u13.current[u22] = u54

            return u54
        end,
        v3
    )
    local v4 = {u109}
    local u125 = React.useCallback(
        function(a1)
            -- Line: 662
            -- upvalues: u17 (val), FFlagBuildWithGroups (upval), u33 (val), u54 (val), Promise (upval), u109 (val)
            -- types: a1: string?
            local current = a1 or u17.current

            if not FFlagBuildWithGroups then
                u54({query = current, pageIndexes = {0}})
                return u109(current, 0)
            end

            local current_2 = u33.current
            u54({query = current, pageIndexes = {0}, creators = current_2, cursors = {}})

            if current_2 == nil then
                return Promise.resolve()
            end

            return u109(current, 0, nil, nil, current_2)
        end,
        v4
    )
    local useEffect = React.useEffect
    local v5 = {u26, a3, a4, u125, u53.creators, u53.query}

    useEffect(
        function()
            -- Line: 685
            -- upvalues: a4 (val), FFlagBuildWithGroups (upval), keyForCreators (upval), u53 (val), u26 (val), a3 (val)
            -- upvalues: u125 (val), ignorePromiseRejection (upval)
            if not a4 then
                return
            end

            local v1 = FFlagBuildWithGroups and (keyForCreators(u53.creators)) ~= u26

            if u53.query ~= a3 or v1 then
                (u125(a3)):catch(ignorePromiseRejection)
            end
        end,
        v5
    )

    local useCallback_3 = React.useCallback
    v5 = {u83, u109, u53.creators, u53.cursors, u53.query}
    v3 = useCallback_3(
        function()
            -- Line: 695
            -- upvalues: u83 (val), u53 (val), u17 (val), FFlagBuildWithGroups (upval), keyForCreators (upval)
            -- upvalues: u33 (val), u54 (val), u109 (val), ignorePromiseRejection (upval)
            local failedPageIndex = u83.failedPageIndex

            if not failedPageIndex then
                failedPageIndex = u83.nextPageIndex
            end

            local query = u53.query

            if not u83.isLoadingMore and failedPageIndex ~= nil and u17.current == query then
                if not FFlagBuildWithGroups then
                    if u83.failedPageIndex == nil then
                        u54(function(a1) -- Line: 735; upvalues: query (val), failedPageIndex (val)
                            if a1.query == query
                                and not table.find(a1.pageIndexes, failedPageIndex) then
                                local v1 = table.clone(a1.pageIndexes)
                                table.insert(v1, failedPageIndex)

                                return {query = a1.query, pageIndexes = v1}
                            end

                            return a1
                        end)
                    end

                    ;(u109(query, failedPageIndex, u83.failedPageIndex ~= nil)):catch(ignorePromiseRejection)

                    return
                end

                local creators = u53.creators

                if creators ~= nil then
                    local v1 = keyForCreators(creators)

                    if v1 == keyForCreators(u33.current) then
                        local nextCursor

                        if not (u83.failedPageIndex ~= nil) then
                            nextCursor = u83.nextCursor
                        else
                            local cursors = u53.cursors or {}
                            nextCursor = cursors[failedPageIndex]
                        end

                        if not v1 then
                            u54(function(a1)
                                -- Line: 712
                                -- upvalues: query (val), creators (val), failedPageIndex (val), nextCursor (val)
                                if a1.query == query
                                    and a1.creators == creators
                                    and not table.find(a1.pageIndexes, failedPageIndex) then
                                    local v1 = table.clone(a1.pageIndexes)
                                    table.insert(v1, failedPageIndex)

                                    local v2 = table.clone(
                                        a1.cursors or {}
                                    )
                                    v2[failedPageIndex] = nextCursor

                                    return {
                                        query = a1.query,
                                        pageIndexes = v1,
                                        creators = a1.creators,
                                        cursors = v2,
                                    }
                                end

                                return a1
                            end)
                        end

                        ;(u109(query, failedPageIndex, v1, nextCursor, creators)):catch(ignorePromiseRejection)
                    end
                end
            end
        end,
        v5
    )
    local useMemo_3 = React.useMemo
    local v6 = {}
    local items = u83.items
    local entries = if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then a5 else u94.entries
    v6[1] = a6
    v6[2] = items
    v6[3] = entries
    v6[4] = a7
    v6[5] = a8
    v5 = {
        items = useMemo_3(
            function()
                -- Line: 752
                -- upvalues: buildUniverseItems (upval), u83 (val)
                -- upvalues: FFlagBuildExperienceMyCreationsFindSessionsByUniverse (upval), u94 (val), a5 (val)
                -- upvalues: a6 (val), a7 (val), a8 (val)
                return (buildUniverseItems(u83.items, if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then a5 else u94.entries, a6, a7, a8))
            end,
            v6
        ),
    }
    local status = if not FFlagBuildWithGroups then
        u83.status
    else
        if a10.creators ~= nil then u83.status else a10.status
    v5.status = status
    v5.sourceItemCount = #u83.items
    v5.failedLoadMore = u83.failedPageIndex ~= nil
    v5.isLoadingMore = u83.isLoadingMore
    v5.query = u53.query
    v5.refresh = u125
    v5.refreshSessions = if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then
        nil
    else
        u94.refresh
    v5.loadMore = v3

    return v5
end

local function useUniverseListItems(a1, a2, a3, a4, a5, a6)
    -- Line: 791
    -- upvalues: FFlagBuildExperienceMyCreationsFindSessionsByUniverse (val), useUniverseSessions (val), React (val)
    -- upvalues: buildUniverseItems (val)
    -- types: a1: table, a2: table, a3: table, a4: table, a5: function?
    local v1 = if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then
        nil
    else
        useUniverseSessions(a6, a1)
    local entries = if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then a2 else v1.entries
    local v2 = {a3, entries, a1, a4, a5}

    return {
        items = React.useMemo(
            function()
                -- Line: 806
                -- upvalues: buildUniverseItems (upval), a1 (val), entries (val), a3 (val), a4 (val), a5 (val)
                return (buildUniverseItems(a1, entries, a3, a4, a5))
            end,
            v2
        ),
        refreshSessions = if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then nil else v1.refresh,
    }
end

local function useCreatorSearchList(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 818
    -- upvalues: keyForCreators (val), React (val), u161 (val), useCursorSearchPages (val), useUniverseListItems (val)
    -- types: a2: string, a3: boolean, a4: table, a5: table, a6: table, a7: function?, a9: table
    local creators = a9.creators
    local u12 = keyForCreators(creators)
    local v1 = React.useRef(a2)

    if a3 then
        v1.current = a2
    end

    local current = v1.current
    local v2 = {current, creators, u12}
    local v3 = useCursorSearchPages({
        searchStore = a1,
        sources = React.useMemo(
            function() -- Line: 838; upvalues: creators (val), current (val), u12 (val), u161 (upval)
                if creators == nil then
                    return nil
                end

                return {
                    {
                        key = ("%*\000%*"):format(current, u12),
                        params = {
                            surface = "Build",
                            isArchived = false,
                            isTeamCreateEnabled = true,
                            sortParam = "LastUpdated",
                            sortOrder = "Desc",
                            needsAssetOptions = true,
                            creators = creators,
                            pageSize = u161,
                            search = if current == "" then nil else current,
                        },
                    },
                }
            end,
            v2
        ),
    })
    v2 = useUniverseListItems(v3.items, a4, a5, a6, a7, a8)
    local v4 = {items = v2.items}
    local status = if creators ~= nil then v3.status else a9.status
    v4.status = status
    v4.sourceItemCount = #v3.items
    v4.failedLoadMore = v3.failedLoadMore
    v4.isLoadingMore = v3.isLoadingMore
    v4.query = current
    v4.refresh = v3.refresh
    v4.refreshSessions = v2.refreshSessions
    v4.loadMore = v3.loadMore

    return v4
end

local function useBuildCreators(a1, a2, a3)
    -- Line: 877
    -- upvalues: React (val), useSignalState (val)
    -- types: a2: number
    local v1 = {a1}
    local v2 = React.useMemo(
        function() -- Line: 882; upvalues: a1 (val)
            return (a1.getAndFetchGroups("Build"))
        end,
        v1
    )
    local u11 = useSignalState(v2.data)
    local u14 = useSignalState(v2.status)
    local games = a3.games
    local groupId = a3.groupId

    return React.useMemo(
        function() -- Line: 890; upvalues: a2 (val), games (val), u11 (val), u14 (val), groupId (val)
            local v1 = {creatorType = "User", creatorTargetId = a2}

            if games == "MyGames" then
                return {status = "Ready", creators = {v1}}
            end

            if games == "SharedGames" then
                return {status = "Ready", creators = {{creatorType = "Team", creatorTargetId = a2}}}
            end

            if u11 == nil then
                return {status = if u14 ~= "Failed" then "NotReady" else "Failed"}
            end

            if games == "GroupGames" and groupId ~= nil then
                for i, j in u11.groups do
                    if j.id == groupId then
                        return {
                            status = "Ready",
                            creators = {{creatorType = "Group", creatorTargetId = j.id}},
                        }
                    end
                end
            end

            if games == "GroupGames" and #u11.groups == 0 then
                return {status = "Ready"}
            end

            local v2 = if games ~= "GroupGames" then {v1} else {}

            for k, n in u11.groups do
                table.insert(
                    v2,
                    {creatorType = "Group", creatorTargetId = n.id}
                )
            end

            return {status = "Ready", creators = v2}
        end,
        {games, groupId, u11, u14, a2}
    )
end

return function(a1)
    -- Line: 941
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), LocalizationRoactContext (val)
    -- upvalues: Localization (val), CreatorAgentChat (val), FFlagBuildExperienceUnreadService (val)
    -- upvalues: UniverseSearch (val), GetSearchQueryStore (val), GetBuildExperienceRefreshStore (val)
    -- upvalues: AppLifecycleObserverService (val), FFlagBuildUpdatedSearchUXForGA (val), useActiveTabQuery (val)
    -- upvalues: useSignalState (val), FFlagBuildExperienceMyCreationsFindSessionsByUniverse (val), Players (val)
    -- upvalues: FFlagBuildWithGroups (val), CreatorGroups (val), useBuildCreators (val), u163 (val)
    -- upvalues: FFlagBuildExperienceCursorSearchPages (val), useCreatorSearchList (val), useUniverseSearchList (val)
    -- upvalues: Promise (val), ignorePromiseRejection (val), Signals (val)
    -- upvalues: FIntMyCreationsSessionListPollingIntervalSeconds (val)
    -- upvalues: FFlagBuildExperienceSuggestedContentRating (val), GetCreatorAgentResumeStore (val)
    -- upvalues: markUnreadRows (val), FFlagBuildExperienceUnreadMetrics (val), unreadDotTelemetry (val)
    -- upvalues: FFlagBuildExperienceUnreadDotPolish (val), u101 (val), useLiveHeaderLabels (val), escapeRichText (val)
    -- upvalues: FFlagBuildExperienceGameListSaveTitle (val), requestHandleToPromise (val)
    -- types: a1: table
    local creatorGroupsStore, unreadStore, v1, v2
    local u21 = useLocalization({
        building = LocalizationStrings.MY_CREATIONS_BUILDING,
        inputNeeded = LocalizationStrings.MY_CREATIONS_INPUT_NEEDED,
        loadError = LocalizationStrings.MY_CREATIONS_LOAD_ERROR,
        live = LocalizationStrings.MY_CREATIONS_LIVE,
        private = LocalizationStrings.MY_CREATIONS_PRIVATE,
        public = LocalizationStrings.MY_CREATIONS_PUBLIC,
        publiclyUnavailable = LocalizationStrings.MY_CREATIONS_PUBLICLY_UNAVAILABLE,
        ready = LocalizationStrings.MY_CREATIONS_READY,
        restricted = LocalizationStrings.MY_CREATIONS_RESTRICTED,
    })
    local u25 = React.useContext(LocalizationRoactContext)
    local v3 = {u25, u21[Localization.RobloxLocaleIdKey]}
    local v4 = React.useCallback(
        function(a1) -- Line: 955; upvalues: u25 (val), LocalizationStrings (upval); types: a1: number
            return u25:Format(
                LocalizationStrings.MY_CREATIONS_UNIVERSE_NAME,
                {UNIVERSE_ID = a1}
            )
        end,
        v3
    )
    local loadError = u21.loadError
    local useMemo = React.useMemo
    local v5 = {u21.inputNeeded, u21.ready, u21.building}
    v3 = useMemo(
        function() -- Line: 962; upvalues: u21 (val)
            return {
                waiting_on_client = u21.inputNeeded,
                idle = u21.ready,
                working = u21.building,
            }
        end,
        v5
    )
    local useMemo_2 = React.useMemo
    local v6 = {
        u21.live,
        u21.private,
        u21.public,
        u21.publiclyUnavailable,
        u21.restricted,
    }
    local v7 = useMemo_2(
        function() -- Line: 977; upvalues: u21 (val)
            return {
                live = u21.live,
                private = u21.private,
                public = u21.public,
                publiclyUnavailable = u21.publiclyUnavailable,
                restricted = u21.restricted,
            }
        end,
        v6
    )
    local creatorAgentChatStore = a1.creatorAgentChatStore
        or CreatorAgentChat.getCreatorAgentChatStore()

    if not FFlagBuildExperienceUnreadService then
        unreadStore = nil
    else
        unreadStore = a1.unreadStore

        if not unreadStore then
            unreadStore = CreatorAgentChat.getUnreadStore(false)
        end
    end

    local searchStore = a1.searchStore

    if searchStore == nil then
        searchStore = UniverseSearch.getUniverseSearchStore()
    end

    local searchQueryStore = a1.searchQueryStore or GetSearchQueryStore()
    local v8 = GetBuildExperienceRefreshStore()
    local appLifecycleObserverService = a1.appLifecycleObserverService

    if not appLifecycleObserverService then
        appLifecycleObserverService = AppLifecycleObserverService
    end

    local u85 = a1.isFocused ~= false
    local v9, u90 = React.useState(false)
    local v10 = if not FFlagBuildUpdatedSearchUXForGA then
        searchQueryStore.useDebouncedQuery()
    else
        useActiveTabQuery(searchQueryStore, a1.isActiveTab ~= false)
    local u113 = useSignalState(v8.getRefreshTick)
    local u119 = if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then
        nil
    else
        React.useRef(u113)
    local u129 = if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then
        nil
    else
        React.useRef(u85)
    local u141 = creatorAgentChatStore.getSessionListStore()
    local v11 = useSignalState(u141.getSessions)
    local u147 = useSignalState(u141.getNextPageToken)
    local v12 = useSignalState(u141.getStatus)
    local v13 = useSignalState(u141.getLoadMoreStatus)
    local u156 = if v12 ~= "pending" then if v12 ~= "succeeded" then "Failed" else "Ready" else "NotReady"
    local userId = a1.userId
        or (if not Players.LocalPlayer then 0 else Players.LocalPlayer.UserId)

    if not FFlagBuildWithGroups then
        creatorGroupsStore = nil
    else
        creatorGroupsStore = a1.creatorGroupsStore

        if not creatorGroupsStore then
            creatorGroupsStore = CreatorGroups.getCreatorGroupsStore()
        end
    end

    local v14 = if not FFlagBuildWithGroups then
        nil
    else
        useBuildCreators(creatorGroupsStore, userId, a1.filter or u163)
    local u325 = if not FFlagBuildExperienceCursorSearchPages then
        useUniverseSearchList(searchStore, userId, v10, u85, v11, v3, v7, v4, if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then nil else creatorAgentChatStore, v14)
    else
        useCreatorSearchList(searchStore, v10, u85, v11, v3, v7, v4, if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then nil else creatorAgentChatStore, v14)
    local refresh = u325.refresh
    local refreshSessions = if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then
        nil
    else
        u325.refreshSessions
    local u337 = if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then
        nil
    else
        React.useRef(refreshSessions)

    if FFlagBuildExperienceMyCreationsFindSessionsByUniverse then
        u337.current = refreshSessions
    end

    local v15 = {creatorGroupsStore, refresh, u141, unreadStore or false}
    local v16 = React.useCallback(
        function()
            -- Line: 1075
            -- upvalues: u141 (val), Promise (upval), FFlagBuildWithGroups (upval), creatorGroupsStore (val)
            -- upvalues: FFlagBuildExperienceUnreadService (upval), unreadStore (val)
            -- upvalues: FFlagBuildExperienceMyCreationsFindSessionsByUniverse (upval), refresh (val), u337 (val)
            -- upvalues: ignorePromiseRejection (upval)
            local u2 = u141.refresh()
            local v1 = Promise.new(function(a1, a2) -- Line: 257; upvalues: u2 (val)
                task.spawn(function() -- Line: 258; upvalues: u2 (upval), a1 (val), a2 (val)
                    while u2.state(false).status == "pending" do
                        task.wait()
                    end

                    local v1 = u2.state(false)

                    if v1.status == "succeeded" then
                        a1(v1.result)
                        return
                    end

                    a2(v1.error)
                end)
            end)

            if FFlagBuildWithGroups then
                creatorGroupsStore.fetchGroups("Build")
            end

            if FFlagBuildExperienceUnreadService then
                unreadStore.refreshCategory("game", "PullToRefresh")
                unreadStore.refreshSummary("PullToRefresh")
            end

            if not FFlagBuildExperienceMyCreationsFindSessionsByUniverse then
                return Promise.all({refresh(), v1})
            end

            local all = Promise.all
            local v2 = {}
            local v3 = refresh()
            local v4 = u337.current()
            local v5 = ignorePromiseRejection
            v2[1] = v3
            v2[2] = v1
            v2[3] = v4:catch(v5)

            return all(v2)
        end,
        v15
    )
    local v17 = {appLifecycleObserverService, u85, refresh, u141, unreadStore or false}

    React.useEffect(
        function()
            -- Line: 1098
            -- upvalues: appLifecycleObserverService (val), u85 (val), refresh (val), ignorePromiseRejection (upval)
            -- upvalues: FFlagBuildExperienceMyCreationsFindSessionsByUniverse (upval), u337 (val), u141 (val)
            -- upvalues: FFlagBuildExperienceUnreadService (upval), unreadStore (val)
            local u5 = appLifecycleObserverService.OnUnhide:Connect(function()
                -- Line: 1099
                -- upvalues: u85 (upval), refresh (upval), ignorePromiseRejection (upval)
                -- upvalues: FFlagBuildExperienceMyCreationsFindSessionsByUniverse (upval), u337 (upval), u141 (upval)
                -- upvalues: FFlagBuildExperienceUnreadService (upval), unreadStore (upval)
                if u85 then
                    (refresh()):catch(ignorePromiseRejection)

                    if FFlagBuildExperienceMyCreationsFindSessionsByUniverse then
                        (u337.current()):catch(ignorePromiseRejection)
                    end

                    u141.refresh()

                    if FFlagBuildExperienceUnreadService then
                        unreadStore.refreshCategory("game", "Foreground")
                        unreadStore.refreshSummary("Foreground")
                    end
                end
            end)
            return function() -- Line: 1113; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v17
    )

    v17 = {u85, u113, refresh, u141}
    React.useEffect(
        function()
            -- Line: 1126
            -- upvalues: FFlagBuildExperienceMyCreationsFindSessionsByUniverse (upval), u119 (val), u113 (val)
            -- upvalues: u85 (val), u129 (val), u90 (val), refresh (val), ignorePromiseRejection (upval), u337 (val)
            -- upvalues: u141 (val), Signals (upval)
            local v1 = false

            if FFlagBuildExperienceMyCreationsFindSessionsByUniverse then
                local v2 = true

                if u119.current == u113 then
                    v2 = u85 and not u129.current
                end

                v1 = v2
                u119.current = u113
                u129.current = u85
            end

            if not u85 then
                u90(false)
                return
            end

            u90(false)
            ;(refresh()):catch(ignorePromiseRejection)

            if FFlagBuildExperienceMyCreationsFindSessionsByUniverse and v1 then
                (u337.current()):catch(ignorePromiseRejection)
            end

            local u40 = u141.refresh()

            return Signals.createEffect(function(a1) -- Line: 1145; upvalues: u40 (val), u90 (upval)
                if u40.state(a1).status == "succeeded" then
                    u90(true)
                end
            end)
        end,
        v17
    )

    local u502 = math.max(0, a1.pollingIntervalSeconds or FIntMyCreationsSessionListPollingIntervalSeconds)
    local v18 = {u85, u502, u141, unreadStore or false}

    React.useEffect(
        function()
            -- Line: 1154
            -- upvalues: u85 (val), u502 (val), FFlagBuildExperienceMyCreationsFindSessionsByUniverse (upval)
            -- upvalues: u337 (val), ignorePromiseRejection (upval), u141 (val)
            -- upvalues: FFlagBuildExperienceUnreadService (upval), FFlagBuildExperienceSuggestedContentRating (upval)
            -- upvalues: unreadStore (val), CreatorAgentChat (upval)
            if u85 and u502 ~= 0 then
                local scheduleNextPoll
                local u2 = false

                function scheduleNextPoll()
                    -- Line: 1160
                    -- upvalues: u502 (upval), u2 (ref), FFlagBuildExperienceMyCreationsFindSessionsByUniverse (upval)
                    -- upvalues: u337 (upval), ignorePromiseRejection (upval), u141 (upval)
                    -- upvalues: FFlagBuildExperienceUnreadService (upval)
                    -- upvalues: FFlagBuildExperienceSuggestedContentRating (upval), unreadStore (upval)
                    -- upvalues: CreatorAgentChat (upval), scheduleNextPoll (val)
                    task.delay(
                        u502,
                        function()
                            -- Line: 1161
                            -- upvalues: u2 (upval), FFlagBuildExperienceMyCreationsFindSessionsByUniverse (upval)
                            -- upvalues: u337 (upval), ignorePromiseRejection (upval), u141 (upval)
                            -- upvalues: FFlagBuildExperienceUnreadService (upval)
                            -- upvalues: FFlagBuildExperienceSuggestedContentRating (upval), unreadStore (upval)
                            -- upvalues: CreatorAgentChat (upval), scheduleNextPoll (upval)
                            if u2 then
                                return
                            end

                            if FFlagBuildExperienceMyCreationsFindSessionsByUniverse then
                                (u337.current()):catch(ignorePromiseRejection)
                            end

                            u141.refresh()

                            if FFlagBuildExperienceUnreadService and FFlagBuildExperienceSuggestedContentRating then
                                local v1 = unreadStore.getSummary().data(false)

                                if CreatorAgentChat.unreadGameDots.hasReasons(v1) then
                                    unreadStore.refreshCategory("game", "Poll")
                                    unreadStore.refreshSummary("Poll")
                                end
                            end

                            scheduleNextPoll()
                        end
                    )
                end

                task.delay(
                    u502,
                    function()
                        -- Line: 1161
                        -- upvalues: u2 (ref), FFlagBuildExperienceMyCreationsFindSessionsByUniverse (upval)
                        -- upvalues: u337 (upval), ignorePromiseRejection (upval), u141 (upval)
                        -- upvalues: FFlagBuildExperienceUnreadService (upval)
                        -- upvalues: FFlagBuildExperienceSuggestedContentRating (upval), unreadStore (upval)
                        -- upvalues: CreatorAgentChat (upval), scheduleNextPoll (val)
                        if u2 then
                            return
                        end

                        if FFlagBuildExperienceMyCreationsFindSessionsByUniverse then
                            (u337.current()):catch(ignorePromiseRejection)
                        end

                        u141.refresh()

                        if FFlagBuildExperienceUnreadService and FFlagBuildExperienceSuggestedContentRating then
                            local v1 = unreadStore.getSummary().data(false)

                            if CreatorAgentChat.unreadGameDots.hasReasons(v1) then
                                unreadStore.refreshCategory("game", "Poll")
                                unreadStore.refreshSummary("Poll")
                            end
                        end

                        scheduleNextPoll()
                    end
                )

                return function() -- Line: 1182; upvalues: u2 (ref)
                    u2 = true
                end
            end
        end,
        v18
    )

    local items = u325.items
    local items_2 = u325.items
    v18 = nil

    if FFlagBuildExperienceUnreadService then
        local v19 = GetCreatorAgentResumeStore().useActiveTarget()
        local game_2 = unreadStore.getCategory("game")
        local u533 = useSignalState(game_2.data)
        local u536 = useSignalState(game_2.status)
        v1 = {unreadStore, u85}

        React.useEffect(
            function() -- Line: 1195; upvalues: u85 (val), unreadStore (val)
                if u85 then
                    unreadStore.refreshCategory("game", "Focus")
                    unreadStore.refreshSummary("Focus")
                end
            end,
            v1
        )

        local universeId = if v19 == nil then nil else v19.universeId
        local useMemo_3 = React.useMemo
        local v20 = {u325.items, u533, u536, universeId or false}
        local u558 = useMemo_3(
            function()
                -- Line: 1202
                -- upvalues: u536 (val), u533 (val), markUnreadRows (upval), u325 (val), universeId (val)
                return (markUnreadRows(
                    u325.items,
                    if u536 ~= "Ready" then {} else if u533 == nil then {} else u533.entries,
                    universeId
                ))
            end,
            v20
        )
        items = u558
        items_2 = u558

        if FFlagBuildExperienceUnreadMetrics then
            local u568 = u85

            if u568 then
                u568 = a1.isActiveTab ~= false
            end

            local v21 = {u558, u568}
            React.useEffect(
                function()
                    -- Line: 1211
                    -- upvalues: u568 (val), unreadDotTelemetry (upval), u533 (val), u558 (val)
                    -- upvalues: FFlagBuildExperienceUnreadDotPolish (upval)
                    local v1

                    if not u568 then
                        return
                    end

                    local v2 = unreadDotTelemetry.reasonsByUniverseId(if u533 == nil then nil else u533.entries)
                    local v3 = nil
                    local v4 = nil

                    for i, j in u558, v3, v4 do
                        v1 = tostring(j.universeId)

                        if j.hasUnseenAttention ~= true then
                            unreadDotTelemetry.forgetDot("GameRow", v1)
                        else
                            unreadDotTelemetry.reportUnreadDotShown(
                                "GameRow",
                                "Game",
                                v1,
                                v2[v1],
                                if not FFlagBuildExperienceUnreadDotPolish then
                                    nil
                                else
                                    {placeId = j.placeId, conversationId = j.sessionId}
                            )
                        end
                    end
                end,
                v21
            )
        end

        v2 = {unreadStore}
        v18 = React.useCallback(
            function(a1) -- Line: 1235; upvalues: unreadStore (val); types: a1: number
                unreadStore.acknowledge({kind = "game", event = "openGame", universeId = tostring(a1)})
            end,
            v2
        )
    end

    if u101 then
        local u593 = items_2
        local v22 = {u593}
        local u628 = useLiveHeaderLabels(
            creatorAgentChatStore,
            React.useMemo(
                function() -- Line: 1242; upvalues: u593 (val)
                    local v1 = {}

                    for i, j in u593 do
                        if j.sessionId ~= nil then
                            table.insert(
                                v1,
                                {
                                    sessionId = j.sessionId,
                                    sessionStatus = j.sessionStatus,
                                    sessionStatusUpdatedAt = j.sessionStatusUpdatedAt,
                                }
                            )
                        end
                    end

                    return v1
                end,
                v22
            ),
            u85 and a1.isActiveTab ~= false
        )
        local v23 = {u593, u628}
        local u636 = React.useMemo(
            function() -- Line: 1259; upvalues: u593 (val), u628 (val), escapeRichText (upval)
                local v1, v2
                local v3 = {}
                local v4 = nil
                local v5 = nil

                for i, j in u593, v4, v5 do
                    v1 = if j.sessionId == nil then nil else u628[j.sessionId]

                    if v1 == nil then
                        v3[i] = j
                    else
                        v2 = table.clone(j)
                        v2.description = escapeRichText(v1)
                        v3[i] = v2
                    end
                end

                return v3
            end,
            v23
        )
        items = u636
        items_2 = u636

        if FFlagBuildExperienceGameListSaveTitle then
            v1 = {u636, u628}
            local v24 = React.useMemo(
                function() -- Line: 1279; upvalues: u636 (val), u628 (val), escapeRichText (upval)
                    local lastSaveTitle, v1
                    local v2 = {}
                    local v3 = nil
                    local v4 = nil

                    for i, j in u636, v3, v4 do
                        lastSaveTitle = nil

                        if j.sessionId ~= nil
                            and u628[j.sessionId] == nil
                            and j.sessionStatus == "idle" then
                            lastSaveTitle = j.lastSaveTitle
                        end

                        if lastSaveTitle == nil then
                            v2[i] = j
                        else
                            v1 = table.clone(j)
                            v1.description = escapeRichText(lastSaveTitle)
                            v2[i] = v1
                        end
                    end

                    return v2
                end,
                v1
            )
            items = v24
            items_2 = v24
        end
    end

    local status = u325.status
    local sourceItemCount = u325.sourceItemCount
    local v25 = true

    if status ~= "Ready" then
        v25 = sourceItemCount > 0
    end

    local u680 = v13 == "pending"
    local failedLoadMore = u325.failedLoadMore
    local isLoadingMore = u325.isLoadingMore
    v2 = {u680, u147, u156, u141}
    local u742 = React.useCallback(
        function() -- Line: 1310; upvalues: u141 (val), Promise (upval), requestHandleToPromise (upval)
            local v1 = u141.loadMore()

            if v1 == nil then
                return Promise.resolve()
            end

            return requestHandleToPromise(v1)
        end,
        v2
    )
    local loadMore = u325.loadMore
    local v26 = {u680, u742, loadMore, u147, u156}
    v2 = React.useCallback(
        function(a1)
            -- Line: 1321
            -- upvalues: loadMore (val), u147 (val), u680 (val), u156 (val), u742 (val)
            -- types: a1: userdata
            local Y = a1.AbsoluteCanvasSize.Y

            if not (a1.CanvasPosition.Y <= 0)
                and not (Y <= 0)
                and not (a1.AbsoluteWindowSize.Y <= 0) then
                if (math.max(0, Y - a1.AbsoluteWindowSize.Y - 250))
                    < a1.CanvasPosition.Y then
                    loadMore()

                    if u147 ~= nil and not u680 and u156 == "Ready" then
                        u742()
                    end
                end
            end
        end,
        v26
    )
    local query = u325.query

    return {
        hasPendingSummary = false,
        displayedItems = items,
        items = items_2,
        listStatus = status,
        hasDisplayedResult = v25,
        isSettledNoResults = query == v10 and v25 and #items_2 == 0,
        query = query,
        sourceItemCount = sourceItemCount,
        sessionCount = #v11,
        sessionListStatus = u156,
        hasCompletedFocusedRefresh = v9,
        loadError = loadError,
        refresh = v16,
        loadMoreIfNeeded = v2,
        failedLoadMore = failedLoadMore,
        retryLoadMore = loadMore,
        isLoadingMore = isLoadingMore,
        acknowledgeGame = v18,
    }
end