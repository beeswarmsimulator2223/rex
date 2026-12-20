-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteFriendsList.useGameInviteFriendsListViewModel
-- Decompile time: 11.76 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local FriendsMenu = require(Parent.FriendsMenu)
local UserList = require(Parent.UserList)
local DataHydration = require(Parent.DataHydration)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local GameInviteConstants = require(GameInvite.GameInviteConstants)

require(GameInvite.gameInviteModalType)

local GameDetailsContext = require(GameInvite.Context.GameDetailsContext)
local GameInviteFriendRow = require(script.Parent.GameInviteFriendRow)

require(script.Parent.GameInviteFriendsListView)

local canShareGameInviteLink = require(script.Parent.canShareGameInviteLink)
local useGameInviteJoinCard = require(script.Parent.useGameInviteJoinCard)
local isJoinExpected = require(GameInvite.utils.isJoinExpected)
local isInThisServer = require(GameInvite.utils.isInThisServer)
local isJoinVisible = require(GameInvite.utils.isJoinVisible)
local shouldShowJoinCta = require(GameInvite.utils.shouldShowJoinCta)
local FFlagGameInviteHidePresenceInOtherExperience = require(GameInvite.Flags.FFlagGameInviteHidePresenceInOtherExperience)
local FFlagGameInviteInExpJoinCta = require(GameInvite.Flags.FFlagGameInviteInExpJoinCta)
local FFlagGameInviteInExpLivePresence = require(GameInvite.Flags.FFlagGameInviteInExpLivePresence)
local FFlagGameInviteInExpRefetchOnPresenceEvent = require(GameInvite.Flags.FFlagGameInviteInExpRefetchOnPresenceEvent)
local FFlagGameInviteEnableJoinForPioneer = (require(Parent.SharedFlags)).FFlagGameInviteEnableJoinForPioneer
local FFlagInviteFriendsListAddEmptyState = require(Parent.SharedFlags).FFlagInviteFriendsListAddEmptyState
local NotificationsCommon = require(Parent.NotificationsCommon)
local useRefetchOnlineFriendsOnPresenceEvent = if FFlagGameInviteInExpRefetchOnPresenceEvent then
    require(script.Parent.useRefetchOnlineFriendsOnPresenceEvent)
else
    if not FFlagGameInviteEnableJoinForPioneer then
        nil
    else
        require(script.Parent.useRefetchOnlineFriendsOnPresenceEvent)
local FFlagUserListHideNotJoinableJoin = require(Parent.SharedFlags).FFlagUserListHideNotJoinableJoin
local isPioneerLaunch = if not FFlagUserListHideNotJoinableJoin then
    nil
else
    require(Parent.PioneerUtils).isPioneerLaunch
local User = UserList.Enums.EntityType.User

local function ignoreRowSelection() -- Line: 58
end

local function getEmptyState(a1, a2, a3, a4) -- Line: 62; types: a1: boolean?, a2: boolean?, a3: boolean?, a4: number
    if a1 then
        return "LoadFailed"
    end

    if a2 then
        return nil
    end

    if not a3 then
        return "NoFriends"
    end

    if a4 == 0 then
        return "NoSearchResults"
    end

    return nil
end

local function createJoinCtaConfig(a1, a2)
    -- Line: 80
    -- upvalues: NotificationsCommon (val), GameInviteConstants (val), FFlagUserListHideNotJoinableJoin (val)
    -- upvalues: isPioneerLaunch (val), FFlagGameInviteHidePresenceInOtherExperience (val), isJoinVisible (val)
    -- upvalues: isInThisServer (val), isJoinExpected (val)
    -- types: a1: table, a2: function
    local isGameInviteJoinForPioneerEnabled = NotificationsCommon.isGameInviteJoinForPioneerEnabled
    local v1 = {
        supportedActions = {"JoinExperience"},
        primaryCtaMinWidth = GameInviteConstants.Layout.JoinCtaMinWidth,
        primaryCtaMaxWidth = GameInviteConstants.Layout.JoinCtaMaxWidth,
    }
    v1.enableJoinabilityCheck = if not FFlagUserListHideNotJoinableJoin then
        nil
    else
        if not isPioneerLaunch() then nil else true
    v1.join = {
        onActivated = a2,
        isVisible = function(a1)
            -- Line: 92
            -- upvalues: FFlagGameInviteHidePresenceInOtherExperience (upval), isGameInviteJoinForPioneerEnabled (val)
            -- upvalues: isJoinVisible (upval), isInThisServer (upval)
            if FFlagGameInviteHidePresenceInOtherExperience and isGameInviteJoinForPioneerEnabled then
                return isJoinVisible(a1, game.JobId)
            end

            return not isInThisServer(a1, game.JobId)
        end,
        isJoinExpected = function(a1_2, a2)
            -- Line: 100
            -- upvalues: FFlagGameInviteHidePresenceInOtherExperience (upval), isGameInviteJoinForPioneerEnabled (val)
            -- upvalues: isJoinVisible (upval), isJoinExpected (upval), a1 (val)
            -- types: a1_2: string
            if FFlagGameInviteHidePresenceInOtherExperience and isGameInviteJoinForPioneerEnabled then
                return (isJoinVisible(a2, game.JobId))
            end

            return (isJoinExpected(a2, a1[a1_2], game.JobId))
        end,
    }

    return v1
end

local function useJoinCtaConfig(a1, a2, a3)
    -- Line: 109
    -- upvalues: shouldShowJoinCta (val), React (val), createJoinCtaConfig (val)
    -- types: a1: table, a3: function
    local u5 = shouldShowJoinCta(a2)
    return React.useMemo(
        function() -- Line: 115; upvalues: u5 (val), createJoinCtaConfig (upval), a1 (val), a3 (val)
            if u5 then
                return (createJoinCtaConfig(a1, a3))
            end

            return nil
        end,
        {u5, a1, a3}
    )
end

return function(a1)
    -- Line: 120
    -- upvalues: NotificationsCommon (val), React (val), FriendsMenu (val), GameDetailsContext (val), useAppPolicy (val)
    -- upvalues: FFlagGameInviteInExpLivePresence (val), DataHydration (val), User (val)
    -- upvalues: FFlagGameInviteInExpRefetchOnPresenceEvent (val), useRefetchOnlineFriendsOnPresenceEvent (val)
    -- upvalues: FFlagGameInviteInExpJoinCta (val), useGameInviteJoinCard (val), useJoinCtaConfig (val)
    -- upvalues: GameInviteFriendRow (val), ignoreRowSelection (val), canShareGameInviteLink (val)
    -- upvalues: FFlagInviteFriendsListAddEmptyState (val)
    -- types: a1: table
    local isGameInviteJoinForPioneerEnabled = NotificationsCommon.isGameInviteJoinForPioneerEnabled
    local v1 = React.useContext(FriendsMenu.FriendsListContext)
    local friends = v1.friends
    local v2 = React.useContext(GameDetailsContext)
    local v3 = useAppPolicy(function(a1) -- Line: 126
        return a1.getExperienceInviteShareLinkEnabled()
    end)

    if FFlagGameInviteInExpLivePresence or isGameInviteJoinForPioneerEnabled then
        React.useEffect(
            function() -- Line: 130; upvalues: DataHydration (upval)
                DataHydration.Friends.FriendsStore.get().RefetchOnlineFriends()
            end,
            {}
        )
    end

    local v4 = {friends}
    local v5 = React.useMemo(
        function() -- Line: 136; upvalues: friends (val), User (upval)
            local v1 = {}
            local v2 = {}

            for i, j in friends do
                if not j.isLoadingPlaceholder and v2[j.id] == nil then
                    table.insert(
                        v1,
                        {id = j.id, type = User}
                    )

                    v2[j.id] = j
                end
            end

            return {entities = v1, friendsById = v2}
        end,
        v4
    )
    local friendsById = v5.friendsById

    if FFlagGameInviteInExpRefetchOnPresenceEvent or isGameInviteJoinForPioneerEnabled then
        useRefetchOnlineFriendsOnPresenceEvent(friendsById)
    end

    v4 = if FFlagGameInviteInExpJoinCta then
        useGameInviteJoinCard(tostring(game.GameId), game.JobId)
    else
        if not isGameInviteJoinForPioneerEnabled then
            nil
        else
            useGameInviteJoinCard(tostring(game.GameId), game.JobId)
    local v6 = if FFlagGameInviteInExpJoinCta then
        useJoinCtaConfig(friendsById, v2, v4.open)
    else
        if not isGameInviteJoinForPioneerEnabled then
            nil
        else
            useJoinCtaConfig(friendsById, v2, v4.open)
    local v7 = {friendsById}
    local v8 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 161
            -- upvalues: friendsById (val), React (upval), GameInviteFriendRow (upval)
            -- types: a3: number
            local v1 = friendsById[a2.id]

            if v1 == nil then
                return nil
            end

            return React.createElement(
                GameInviteFriendRow,
                {createRow = a1, friend = v1, rowNumber = a3}
            )
        end,
        v7
    )
    local fetchMoreFriends = v1.fetchMoreFriends
    local v9 = {fetchMoreFriends}
    v7 = React.useCallback(
        function() -- Line: 176; upvalues: fetchMoreFriends (val)
            fetchMoreFriends()
        end,
        v9
    )
    local v10 = {
        layoutOrder = a1.layoutOrder,
        size = a1.size,
        entities = v5.entities,
        renderRow = v8,
        onRowSelected = ignoreRowSelection,
    }
    v10.onEndReached = if not fetchMoreFriends then
        nil
    else
        if v1.searchFriendsString ~= "" then nil else v7
    v10.showShareGameInviteLink = canShareGameInviteLink(game.GameId, v2, v3)
    v10.ctaConfig = if FFlagGameInviteInExpJoinCta then
        v6
    else
        if not isGameInviteJoinForPioneerEnabled then nil else v6
    v10.joinCard = if FFlagGameInviteInExpJoinCta then
        if v6 == nil then nil else v4
    else
        if not isGameInviteJoinForPioneerEnabled then nil else if v6 == nil then nil else v4

    if not FFlagInviteFriendsListAddEmptyState then
        v9 = nil
    else
        local isFriendsListFetchFailed = v1.isFriendsListFetchFailed
        local isFetchingFriends = v1.isFetchingFriends
        local hasFriends = v1.hasFriends
        local v11 = #friends
        v9 = if not isFriendsListFetchFailed then
            if not isFetchingFriends then
                if hasFriends then if v11 ~= 0 then nil else "NoSearchResults" else "NoFriends"
            else
                nil
        else
            "LoadFailed"
    end

    v10.emptyState = v9

    return v10
end