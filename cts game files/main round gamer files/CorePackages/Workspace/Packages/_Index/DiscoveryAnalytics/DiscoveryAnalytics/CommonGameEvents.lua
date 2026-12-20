-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.CommonGameEvents
-- Decompile time: 11.17 ms

local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local Players = game:GetService("Players")
local LocalizationService = game:GetService("LocalizationService")
local Context = require(DiscoveryAnalytics.Constants).Context
local buttonClick = require(Parent.Analytics.buttonClick)
local gameDetailReferral = require(DiscoveryAnalytics.Events.gameDetailReferral)
local gamePlayIntent = require(DiscoveryAnalytics.Events.gamePlayIntent)
local joinGameInPlacesList = require(DiscoveryAnalytics.Events.joinGameInPlacesList)
local openModalFromGameTile = require(DiscoveryAnalytics.Events.openModalFromGameTile)
local peopleListInteractionV2 = require(DiscoveryAnalytics.Events.peopleListInteractionV2)
local peopleListViewGameDetail = require(DiscoveryAnalytics.Events.peopleListViewGameDetail)
local touchSwipe = require(DiscoveryAnalytics.Events.touchSwipe)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RobloxAppSessionization = require(Parent.RobloxAppSessionization)
local SessionType = RobloxAppSessionization.SessionType
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local SharedFlags = require(Parent.SharedFlags)
local FFlagProfilePlatformFavoritesEnableGameDetailAnalytics = SharedFlags.FFlagProfilePlatformFavoritesEnableGameDetailAnalytics
local FFlagProfilePlatformImproveGameDetailsAnalytics = SharedFlags.FFlagProfilePlatformImproveGameDetailsAnalytics
local FFlagEnableTopSongsSort = SharedFlags.FFlagEnableTopSongsSort
local FFlagLuaAppSduiHomePageSupport = SharedFlags.FFlagLuaAppSduiHomePageSupport

return {
    get = function(a1, a2, a3)
        -- Line: 37
        -- upvalues: AppPage (val), FFlagEnableTopSongsSort (val), FFlagLuaAppSduiHomePageSupport (val)
        -- upvalues: SetGamePlaySession (val), SessionType (val), LocalizationService (val), gameDetailReferral (val)
        -- upvalues: FFlagProfilePlatformFavoritesEnableGameDetailAnalytics (val)
        -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (val), peopleListInteractionV2 (val)
        -- upvalues: peopleListViewGameDetail (val), Players (val), Context (val), gamePlayIntent (val)
        -- upvalues: joinGameInPlacesList (val), openModalFromGameTile (val), buttonClick (val), touchSwipe (val)
        local u3 = {}
        u3[AppPage.Home] = "home"
        u3[AppPage.Games] = "games"
        u3[AppPage.SearchPage] = "gameSearch"
        u3[AppPage.GameDetail] = "gameDetails"
        u3[AppPage.Chat] = "chat"
        local v1 = if not FFlagEnableTopSongsSort then nil else "songDetails"
        u3[AppPage.SongDetail] = v1
        u3.ChartsSortDetail = "games"
        u3.HomeSortDetail = if not FFlagLuaAppSduiHomePageSupport then nil else "home"

        local function getPageName(a1) -- Line: 49; upvalues: u3 (val)
            local v1 = u3[a1]

            if v1 then
                return v1
            end

            return a1
        end

        local function startGameDetailSourceSession()
            -- Line: 58
            -- upvalues: SetGamePlaySession (upval), a1 (val), SessionType (upval)
            SetGamePlaySession(a1, SessionType.StructuralIdentifier.GameDetailSource, false)
        end

        local function startGamePlayFromFriendsListSession()
            -- Line: 62
            -- upvalues: SetGamePlaySession (upval), a1 (val), SessionType (upval)
            SetGamePlaySession(a1, SessionType.StructuralIdentifier.GamePlayFromFriendsList, true)
        end

        local v2 = {
            reportSeeAllWithId = function(a1, a2, a3_2) -- Line: 68; upvalues: a3 (val)
                a3:setRBXEventStream(
                    "SeeAll",
                    "gamesPageInteraction",
                    {
                        aType = "touch",
                        aValue = tostring(a1),
                        gameSetTargetId = a2,
                        pos = tonumber(a3_2),
                    }
                )
            end,
            reportFilterChangeWithId = function(a1, a2, a3_2) -- Line: 81; upvalues: a3 (val)
                a3:setRBXEventStream(
                    "SFMenu",
                    "gamesPageInteraction",
                    {
                        aType = "touch",
                        aValue = tostring(a1),
                        gameSetTargetId = a2,
                        pos = tonumber(a3_2),
                    }
                )
            end,
        }

        local function reportGameDetailReferralWithId(a1_2, a2, a3_2, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23)
            -- Line: 94
            -- upvalues: LocalizationService (upval), SetGamePlaySession (upval), a1 (val), SessionType (upval)
            -- upvalues: gameDetailReferral (upval), a3 (val)
            local RobloxLocaleId = LocalizationService.RobloxLocaleId
            SetGamePlaySession(a1, SessionType.StructuralIdentifier.GameDetailSource, false)

            gameDetailReferral(
                a3,
                a1_2,
                {
                    pg = a1_2,
                    tis = a7,
                    sortPos = a5,
                    pid = a2,
                    ad = if not a8 then "no" else "yes",
                    isAd = a8,
                    nativeAdData = a9 or "",
                    universeId = a10,
                    navigationUniverseId = a11,
                    pos = a6,
                    gameSetTypeId = a3_2,
                    gameSetTargetId = a4,
                    locale = RobloxLocaleId,
                    appliedFilters = a12,
                    topicDataPosition = a13 or a6,
                    isSdui = a14,
                    positionInRow = a15,
                    rowNumber = a16,
                    rowOnPage = a17,
                    heroUnitId = a18,
                    loadSource = a19,
                    tileType = a20,
                    sortSubId = a21,
                    analyticsData = a22,
                    seeAllFlag = a23 or 0,
                }
            )
        end

        function v2.reportOpenGameDetailWithId(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23)
            -- Line: 154
            -- upvalues: reportGameDetailReferralWithId (val), u3 (val)
            local v1 = u3[a10]
            reportGameDetailReferralWithId(if not v1 then a10 else v1, a1, a2, a3, a4, a5, a6, a7, a8 or "", a9, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23)
        end

        function v2.reportOpenGameDetailFromGameDetail(a1, a2, a3_2, a4, a5, a6, a7, a8)
            -- Line: 206
            -- upvalues: u3 (val), gameDetailReferral (upval), a3 (val)
            local v1
            local v2 = u3[a7]

            gameDetailReferral(
                a3,
                v1,
                {
                    sortPos = 0,
                    src = "recommended",
                    pg = if not v2 then a7 else v2,
                    pos = a2,
                    tis = a3_2,
                    refId = a8,
                    pid = a1,
                    ad = if not a4 then "no" else "yes",
                    nativeAdData = a5 or "",
                    universeId = a6,
                }
            )
        end

        if FFlagProfilePlatformFavoritesEnableGameDetailAnalytics then
            function v2.reportOpenGameDetailFromProfile(a1_2, a2, a3_2, a4, a5, a6, a7, a8)
                -- Line: 237
                -- upvalues: u3 (val), SetGamePlaySession (upval), a1 (val), SessionType (upval)
                -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (upval), gameDetailReferral (upval)
                -- upvalues: a3 (val)
                local v1 = u3[a5]
                local v2 = if not v1 then a5 else v1

                SetGamePlaySession(a1, SessionType.StructuralIdentifier.GameDetailSource, false)

                gameDetailReferral(
                    a3,
                    v2,
                    {
                        ad = "no",
                        friendId = if not FFlagProfilePlatformImproveGameDetailsAnalytics then nil else a8,
                        pg = v2,
                        pid = a1_2,
                        pos = a2,
                        rowOnPage = a7,
                        sortPos = a6,
                        tis = a3_2,
                        universeId = a4,
                    }
                )
            end
        end

        if FFlagProfilePlatformImproveGameDetailsAnalytics then
            function v2.reportOpenGameDetailFromProfileContext(a1_2, a2, a3_2, a4, a5)
                -- Line: 267
                -- upvalues: SetGamePlaySession (upval), a1 (val), SessionType (upval), u3 (val)
                -- upvalues: gameDetailReferral (upval), a3 (val)
                SetGamePlaySession(a1, SessionType.StructuralIdentifier.GameDetailSource, false)

                local v1 = {ad = "no", friendId = a4}
                local v2 = u3[a3_2]
                v1.pg = if not v2 then a3_2 else v2
                v1.pid = a1_2
                v1.universeId = a2

                gameDetailReferral(a3, a5, v1)
            end
        end

        function v2.reportOpenGameDetailFromSearch(a1_2, a2, a3_2, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13)
            -- Line: 282
            -- upvalues: u3 (val), SetGamePlaySession (upval), a1 (val), SessionType (upval), gameDetailReferral (upval)
            -- upvalues: a3 (val)
            local v1 = u3[a7]
            SetGamePlaySession(a1, SessionType.StructuralIdentifier.GameDetailSource, false)

            local v2 = {}
            local v3 = u3[a7]
            v2.pg = if not v3 then a7 else v3
            v2.tis = a3_2
            v2.pid = a1_2
            v2.ad = if not a4 then "no" else "yes"
            v2.nativeAdData = a5 or ""
            v2.universeId = a6
            v2.pos = a2
            v2.sortPos = a8
            v2.gameSetTypeId = a9
            v2.rowOnPage = a10
            v2.topicDataPosition = a11 or a2
            v2.tileType = a12
            v2.seeAllFlag = a13 or 0

            gameDetailReferral(a3, if not v1 then a7 else v1, v2)
        end

        function v2.reportOpenGameDetailFromPeopleList(a1_2, a2, a3_2, a4, a5, a6, a7)
            -- Line: 320
            -- upvalues: AppPage (upval), u3 (val), SetGamePlaySession (upval), a1 (val), SessionType (upval)
            -- upvalues: gameDetailReferral (upval), a3 (val)
            local Home = AppPage.Home
            local v1 = u3[Home]

            SetGamePlaySession(a1, SessionType.StructuralIdentifier.GameDetailSource, false)

            gameDetailReferral(
                a3,
                a7,
                {
                    pg = if not v1 then Home else v1,
                    friendId = a1_2,
                    position = a2,
                    absolutePosition = a3_2,
                    pid = a4,
                    universeId = a5,
                    fromWhere = a6,
                }
            )
        end

        function v2.reportOpenGameDetailFromChat(a1_2, a2, a3_2, a4)
            -- Line: 345
            -- upvalues: AppPage (upval), u3 (val), SetGamePlaySession (upval), a1 (val), SessionType (upval)
            -- upvalues: gameDetailReferral (upval), a3 (val)
            local Chat = AppPage.Chat
            local v1 = u3[Chat]

            SetGamePlaySession(a1, SessionType.StructuralIdentifier.GameDetailSource, false)

            gameDetailReferral(
                a3,
                a4,
                {
                    pg = if not v1 then Chat else v1,
                    pid = a1_2,
                    universeId = a3_2,
                    conversationId = a2,
                }
            )
        end

        function v2.reportPeopleListInteraction(a1, a2_2, a3, a4, a5, a6)
            -- Line: 358
            -- upvalues: peopleListInteractionV2 (upval), a2 (val)
            peopleListInteractionV2(a2.EventStream, a1, a2_2, a3, a5, a4, a6)
        end

        function v2.reportViewProfileFromPeopleList(a1, a2_2, a3, a4, a5)
            -- Line: 370
            -- upvalues: peopleListViewGameDetail (upval), a2 (val)
            peopleListViewGameDetail(a2.EventStream, a1, a2_2, a3, a4, a5)
        end

        function v2.reportPeopleListJoinGame(a1_2, a2, a3_2, a4, a5, a6, a7, a8, a9)
            -- Line: 381
            -- upvalues: SetGamePlaySession (upval), a1 (val), SessionType (upval), Players (upval), a3 (val)
            -- upvalues: Context (upval), gamePlayIntent (upval)
            SetGamePlaySession(a1, SessionType.StructuralIdentifier.GamePlayFromFriendsList, true)

            a3:setRBXEventStream(
                "contactFriendFinder",
                "joinGameInPeopleList",
                {
                    uid = tostring(Players.LocalPlayer.UserId),
                    friendId = a1_2,
                    position = a2,
                    absolutePosition = a3_2,
                    rootPlaceId = a5,
                    gameInstanceId = a6,
                    inGameFriendCount = a7,
                    joinAttemptId = a8,
                    source = a9,
                }
            )

            local PeopleListInHomePage = Context.PeopleListInHomePage
            gamePlayIntent(
                a3,
                PeopleListInHomePage,
                {placeId = a4, rootPlaceId = a5, joinAttemptId = a8, friendId = a1_2}
            )
        end

        function v2.reportJoinGameInPlacesList(a1, a2_2, a3_2, a4, a5)
            -- Line: 416
            -- upvalues: joinGameInPlacesList (upval), a2 (val), Context (upval), gamePlayIntent (upval), a3 (val)
            joinGameInPlacesList(a2.EventStream, a1, a2_2, a3_2, a4, a5)

            local GamePlayIntentInPlacesList = Context.GamePlayIntentInPlacesList
            gamePlayIntent(
                a3,
                GamePlayIntentInPlacesList,
                {placeId = a2_2, rootPlaceId = a3_2, joinAttemptId = a5, friendId = a1}
            )
        end

        if FFlagEnableTopSongsSort then
            function v2.reportOpenGameDetailFromSongDetail(a1_2, a2, a3_2, a4, a5, a6, a7, a8)
                -- Line: 428
                -- upvalues: SetGamePlaySession (upval), a1 (val), SessionType (upval), u3 (val)
                -- upvalues: gameDetailReferral (upval), a3 (val)
                local v1
                SetGamePlaySession(a1, SessionType.StructuralIdentifier.GameDetailSource, false)

                local v2 = u3[a7]
                gameDetailReferral(
                    a3,
                    v1,
                    {
                        sortPos = 0,
                        src = "songDetails",
                        pg = if not v2 then a7 else v2,
                        pos = a2,
                        tis = a3_2,
                        refSongId = a8,
                        pid = a1_2,
                        ad = if not a4 then "no" else "yes",
                        nativeAdData = a5 or "",
                        universeId = a6,
                    }
                )
            end
        end

        function v2.reportOpenModalFromGameTileForPlacesList(a1)
            -- Line: 460
            -- upvalues: openModalFromGameTile (upval), a2 (val)
            openModalFromGameTile(a2.EventStream, a1)
        end

        function v2.reportButtonClicked(a1, a2_2) -- Line: 464; upvalues: buttonClick (upval), a2 (val)
            buttonClick(a2.EventStream, a1, a2_2)
        end

        function v2.reportTouchSearchInsteadForPlayerNamed(a1, a2_2)
            -- Line: 468
            -- upvalues: buttonClick (upval), a2 (val), u3 (val)
            local v1 = buttonClick
            local EventStream = a2.EventStream
            local v2 = u3[a2_2]

            v1(EventStream, if not v2 then a2_2 else v2, "searchInsteadForPlayerNamed", a1)
        end

        function v2.reportTouchSwipe(a1, a2_2, a3, a4) -- Line: 472; upvalues: touchSwipe (upval), a2 (val)
            touchSwipe(a2.EventStream, a1, a2_2, a3, a4)
        end

        return v2
    end,
}