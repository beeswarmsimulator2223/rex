-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteFriendsList.GameInviteFriendsListView
-- Decompile time: 7.16 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Foundation = require(Parent.Foundation)
local FriendsMenu = require(Parent.FriendsMenu)
local UserList = require(Parent.UserList)
local FFlagGameInviteInExpJoinCta = require(GameInvite.Flags.FFlagGameInviteInExpJoinCta)
local isGameInviteJoinForPioneerEnabled = require(Parent.NotificationsCommon).isGameInviteJoinForPioneerEnabled
local FFlagUserListFixedRowHeightConfig = (require(Parent.SharedFlags)).FFlagUserListFixedRowHeightConfig
local FFlagInviteFriendsListAddEmptyState = require(Parent.SharedFlags).FFlagInviteFriendsListAddEmptyState

require(script.Parent.useGameInviteJoinCard)

local VerticalUserList = UserList.VerticalUserList.VerticalUserList
local FriendsMenuShareGameInviteLink = FriendsMenu.FriendsMenuShareGameInviteLink
local EmptyFriendsList = FriendsMenu.EmptyFriendsList
local FriendsListMsg = FriendsMenu.FriendsListMsg
local u47 = {
    disableRowActivation = true,
    showTrustedFriendIndicator = false,
    disableVirtualization = true,
    fixedRowHeight = if not FFlagUserListFixedRowHeightConfig then nil else true,
}

local function GameInviteJoinCardPortal(a1)
    -- Line: 51
    -- upvalues: Foundation (val), ReactRoblox (val), React (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useOverlay()
    local joinCard = a1.joinCard
    local cardComponent = joinCard.cardComponent

    if v1 ~= nil and cardComponent ~= nil then
        return ReactRoblox.createPortal(
            {
                GameInviteJoinCard = React.createElement(
                    cardComponent,
                    {
                        userId = joinCard.userId,
                        onJoin = joinCard.join,
                        onClose = joinCard.close,
                    }
                ),
            },
            v1
        )
    end

    return nil
end

local function renderEmptyState(a1)
    -- Line: 67
    -- upvalues: React (val), EmptyFriendsList (val), FriendsListMsg (val)
    -- types: a1: string
    if a1 == "NoFriends" then
        return React.createElement(EmptyFriendsList)
    end

    return React.createElement(
        FriendsListMsg,
        {msgType = if a1 ~= "LoadFailed" then "noResultFriendsList" else "errorFriendsList"}
    )
end

return function(a1)
    -- Line: 76
    -- upvalues: React (val), Foundation (val), FriendsMenuShareGameInviteLink (val)
    -- upvalues: FFlagInviteFriendsListAddEmptyState (val), EmptyFriendsList (val), FriendsListMsg (val)
    -- upvalues: VerticalUserList (val), u47 (val), FFlagGameInviteInExpJoinCta (val)
    -- upvalues: isGameInviteJoinForPioneerEnabled (val), GameInviteJoinCardPortal (val)
    -- types: a1: table
    local v1
    local createElement = React.createElement
    local View = Foundation.View
    local v2 = {
        tag = "col",
        testId = "GameInviteFriendsListView",
        Size = a1.size,
        LayoutOrder = a1.layoutOrder,
    }
    local v3 = {
        ShareGameInviteLink = if not a1.showShareGameInviteLink then
            nil
        else
            React.createElement(
                FriendsMenuShareGameInviteLink,
                {layoutOrder = 1}
            ),
    }
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v4 = {}

    if not FFlagInviteFriendsListAddEmptyState or not a1.emptyState then
        local createElement_4 = React.createElement
        local v5 = {
            isScrollEnabled = true,
            entities = a1.entities,
            renderRow = a1.renderRow,
            onRowSelected = a1.onRowSelected,
            onEndReached = a1.onEndReached,
            configs = u47,
        }
        v5.ctaConfig = if FFlagGameInviteInExpJoinCta then
            a1.ctaConfig
        else
            if not isGameInviteJoinForPioneerEnabled then nil else a1.ctaConfig
        v1 = createElement_4(VerticalUserList, v5)
    else
        local emptyState = a1.emptyState
        v1 = if emptyState ~= "NoFriends" then
            React.createElement(
                FriendsListMsg,
                {
                    msgType = if emptyState ~= "LoadFailed" then "noResultFriendsList" else "errorFriendsList",
                }
            )
        else
            React.createElement(EmptyFriendsList)
    end

    v4.List = v1
    v3.Rows = createElement_2(
        View_2,
        {
            tag = "col fill size-full-0 padding-x-xxlarge",
            testId = "GameInviteFriendsListRows",
            LayoutOrder = 2,
        },
        v4
    )
    v3.JoinCard = if FFlagGameInviteInExpJoinCta then
        if not a1.joinCard or not a1.joinCard.userId then
            nil
        else
            React.createElement(
                GameInviteJoinCardPortal,
                {joinCard = a1.joinCard}
            )
    else
        if not isGameInviteJoinForPioneerEnabled
            or not a1.joinCard or not a1.joinCard.userId then
            nil
        else
            React.createElement(
                GameInviteJoinCardPortal,
                {joinCard = a1.joinCard}
            )

    return createElement(View, v2, v3)
end