-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.useGameSortData
-- Decompile time: 5.10 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local tutils = require(Parent.tutils)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local memoize = (require(Parent.AppCommonLib)).memoize
local TopicInfosRodux = require(Parent.TopicInfosRodux)
local TopicInfosReducer = TopicInfosRodux.TopicInfosReducer
local TopicInfoModel = TopicInfosRodux.TopicInfoModel
local GameSortGroups = (require(Parent.DiscoveryTypes)).GameSortGroups
local FetchStatusRodux = require(Parent.FetchStatusRodux)
local FetchStatusReducer = FetchStatusRodux.FetchStatusReducer
local FetchStatusNamespace = FetchStatusRodux.FetchStatusNamespace
local TopicContentsReducer = (require(Parent.TopicContentsRodux)).TopicContentsReducer
local LoggingProtocol = require(Parent.LoggingProtocol)
local reportWarning = require(Parent.DiscoveryAnalytics).Points.reportWarning
local getTopSearchResultsFetchName = require(Parent.DiscoveryUtils).getTopSearchResultsFetchName
local u60 = memoize(function(a1) -- Line: 37
    local v1 = {}

    if a1 and a1.sorts then
        local topicId

        for i, v in ipairs(a1.sorts) do
            if v.topicId then
                topicId = v.topicId
                v1[tostring(topicId)] = i
            end
        end
    end

    return v1
end)

return function(a1, a2, a3)
    -- Line: 52
    -- upvalues: useSelector (val), TopicInfosReducer (val), AppPage (val), u60 (val), GameSortGroups (val)
    -- upvalues: TopicContentsReducer (val), TopicInfoModel (val), RetrievalStatus (val)
    -- upvalues: getTopSearchResultsFetchName (val), reportWarning (val), LoggingProtocol (val)
    -- upvalues: FetchStatusNamespace (val), FetchStatusReducer (val), tutils (val)
    -- types: a1: string, a2: string, a3: string?
    return useSelector(
        function(a1_2)
            -- Line: 53
            -- upvalues: TopicInfosReducer (upval), a1 (val), a2 (val), AppPage (upval), u60 (upval)
            -- upvalues: GameSortGroups (upval), a3 (val), TopicContentsReducer (upval), TopicInfoModel (upval)
            -- upvalues: RetrievalStatus (upval), getTopSearchResultsFetchName (upval), reportWarning (upval)
            -- upvalues: LoggingProtocol (upval), FetchStatusNamespace (upval), FetchStatusReducer (upval)
            local v1, v2
            local v3 = false
            local v4 = false
            local v5 = nil
            local pageId = nil
            local v6 = a1_2.Personalization[TopicInfosReducer.key][a1]

            if v6 ~= nil then
                if not v6:isOmni() then
                    v3 = true
                    local Games = nil

                    if a2 == AppPage.Games then
                        Games = GameSortGroups.Games
                    elseif a2 == AppPage.Home then
                        Games = GameSortGroups.HomeGames
                    end

                    pageId = if not Games then nil else a1_2.GameSortGroups[Games].pageId
                elseif a2 == AppPage.Home then
                    v1 = a1_2.OmniRecommendations[a2]
                    v2 = u60(v1)[a1]

                    if v2 then
                        v3 = true
                        v4 = true
                        v5 = v2
                    end
                end
            end

            v1 = nil
            local v7 = nil
            v2 = nil

            if a2 ~= AppPage.SearchPage then
                local OmniRecommendations, v8
                v1 = a1_2.Personalization[TopicContentsReducer.key][a1]
                v7 = a1_2.Personalization[TopicInfosReducer.key][a1]

                if not v4 then
                    OmniRecommendations = FetchStatusNamespace.GameSorts
                    v8 = a1
                else
                    OmniRecommendations = FetchStatusNamespace.OmniRecommendations
                    v8 = a2
                end

                v2 = a1_2.Personalization[FetchStatusReducer.key][OmniRecommendations][v8]
            elseif not a3 then
                reportWarning(LoggingProtocol.default, "useGameSortData_MissingSearchUuid", "searchUuid is nil when pageContext is SearchPage")

                v3 = false
            else
                v1 = a1_2.Personalization[TopicContentsReducer.key][a3]
                local v9 = TopicInfoModel.makeSearchTopicKey(a3, a1)
                v7 = a1_2.Personalization[TopicInfosReducer.key][v9]
                v3 = true
                local NotStarted = a1_2.RequestsStatus.SearchesInGamesStatus[a3]

                if NotStarted == "Removed" then
                    NotStarted = RetrievalStatus.NotStarted
                end

                local v10 = a1_2.FetchingStatus[(getTopSearchResultsFetchName("blended", a3))]
                v2 = NotStarted or v10
            end

            return {
                sortIndex = v5,
                isOmni = v4,
                gameSortDataFound = v3,
                gamesApiSortPageId = pageId,
                sort = v7,
                gameSortContents = v1,
                gameSortFetchingStatus = v2 or RetrievalStatus.NotStarted,
            }
        end,
        tutils.shallowEqual
    )
end