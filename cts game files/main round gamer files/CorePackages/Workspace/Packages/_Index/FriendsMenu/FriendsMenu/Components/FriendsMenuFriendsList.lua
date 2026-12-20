-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Components.FriendsMenuFriendsList
-- Decompile time: 7.41 ms

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Components = FriendsMenu.Components
local Context = FriendsMenu.Context
local Enums = FriendsMenu.Enums
local Parent = FriendsMenu.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local FriendRow = require(Components.FriendRow)
local EmptyFriendsList = require(Components.EmptyFriendsList)
local FriendsListMsg = require(Components.FriendsListMsg)
local FriendsListContext = require(Context.FriendsListContext)

require(Enums.FriendMenuType)
require(FriendsMenu.friendsMenuModalType)

local VerticalScrollView = UIBlox.App.Container.VerticalScrollView
local FFlagUpdateInvitesToUsePaginatedFriends = require(FriendsMenu.Flags.FFlagUpdateInvitesToUsePaginatedFriends)
local FFlagGameInviteLegacyListJoin = require(Parent.SharedFlags).FFlagGameInviteLegacyListJoin
local FriendsMenuShareGameInviteLink = require(Components.FriendsMenuShareGameInviteLink)
local u62 = game:DefineFastFlag("EnableFriendsMenuShareGameInviteLink3", false)
local useAppPolicy = (require(Parent.UniversalAppPolicy)).useAppPolicy

return function(a1)
    -- Line: 44
    -- upvalues: React (val), FriendsListContext (val), UserInputService (val), GuiService (val), useAppPolicy (val)
    -- upvalues: u62 (val), FriendRow (val), FFlagGameInviteLegacyListJoin (val), FriendsMenuShareGameInviteLink (val)
    -- upvalues: FriendsListMsg (val), EmptyFriendsList (val), VerticalScrollView (val)
    -- upvalues: FFlagUpdateInvitesToUsePaginatedFriends (val)
    -- types: a1: table
    local v1
    local u4 = React.useContext(FriendsListContext)
    local friends = u4.friends
    local isFetchingFriends = u4.isFetchingFriends
    local friendsNames = isFetchingFriends

    if not friendsNames then
        friendsNames = u4.friendsNames

        if friendsNames then
            friendsNames = u4.friendsNames.loading
        end
    end

    local isFriendsListFetchFailed = u4.isFriendsListFetchFailed
    local hasFriends = u4.hasFriends
    local u17 = React.useRef(nil)
    local u21, u22 = React.useState(0)
    local useEffect = React.useEffect
    local v2 = {friends, a1.disableListFocus, a1.disableSelectionParentManagement}

    useEffect(
        function() -- Line: 56; upvalues: UserInputService (upval), a1 (val), u17 (val), GuiService (upval)
            if UserInputService.GamepadEnabled and not a1.disableListFocus then
                local current = u17.current
                local u11 = nil

                if current then
                    u11 = current:FindFirstAncestorOfClass("ScreenGui")

                    if u11 and u11.Enabled and GuiService.SelectedCoreObject == nil then
                        if not a1.disableSelectionParentManagement then
                            GuiService:AddSelectionParent(a1.parentComponentName, current)
                        end

                        for i, v in ipairs(current:GetChildren()) do
                            if v:IsA("ImageButton") and v.LayoutOrder == 1 then
                                GuiService.SelectedCoreObject = v
                            end
                        end
                    end
                end

                return function() -- Line: 78; upvalues: GuiService (upval), u11 (ref), a1 (upval)
                    if GuiService.SelectedCoreObject and u11 then
                        if GuiService.SelectedCoreObject.Parent == nil
                            or u11:IsAncestorOf(GuiService.SelectedCoreObject) then
                            GuiService.SelectedCoreObject = nil
                        end
                    end

                    if not a1.disableSelectionParentManagement then
                        GuiService:RemoveSelectionGroup(a1.parentComponentName)
                    end
                end
            end
        end,
        v2
    )

    local v3 = useAppPolicy(function(a1) -- Line: 104
        return a1.getExperienceInviteShareLinkEnabled()
    end)
    local gameDetailsData = u62

    if gameDetailsData then
        gameDetailsData = false

        if a1.parentComponentName == "GameInviteModal" then
            gameDetailsData = false

            if 0 < game.GameId then
                gameDetailsData = a1.gameDetailsData

                if gameDetailsData then
                    gameDetailsData = a1.gameDetailsData.isCoreScript

                    if gameDetailsData then
                        gameDetailsData = false

                        if a1.gameDetailsData.serverType == "StandardServer" then
                            gameDetailsData = v3
                        end
                    end
                end
            end
        end
    end

    local useMemo = React.useMemo
    local v4 = if not FFlagGameInviteLegacyListJoin then {friends} else {friends, a1.renderJoinButton}
    v2 = useMemo(
        function()
            -- Line: 118
            -- upvalues: React (upval), friends (val), FriendRow (upval), UserInputService (upval), a1 (val)
            -- upvalues: isFetchingFriends (val), friendsNames (val), FFlagGameInviteLegacyListJoin (upval)
            local GamepadEnabled, createElement_2, v1, v2
            local v3 = {
                RowListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                    }
                ),
            }

            for i, v in ipairs(friends) do
                v1 = "User-" .. tostring(v.id)
                createElement_2 = React.createElement
                v2 = {friend = v, layoutOrder = i}
                GamepadEnabled = UserInputService.GamepadEnabled or a1.isFullRowActivatable
                v2.isFullRowActivatable = GamepadEnabled == true
                v2.menuType = a1.menuType
                v2.sidePadding = a1.sidePadding
                v2.backgroundTransparency = a1.backgroundTransparency
                v2.isFetchingFriends = isFetchingFriends
                v2.isFetchingFriendsNames = friendsNames
                v2.renderJoinButton = if not FFlagGameInviteLegacyListJoin then nil else a1.renderJoinButton
                v3[v1] = (createElement_2(FriendRow, v2))
            end

            return v3
        end,
        v4
    )

    if not isFriendsListFetchFailed then
        if not isFetchingFriends then
            if not hasFriends then
                v1 = if not gameDetailsData then
                    React.createElement(EmptyFriendsList)
                else
                    {
                        InviteLink = React.createElement(
                            FriendsMenuShareGameInviteLink,
                            {layoutOrder = 0}
                        ),
                        EmptyFriendsList = React.createElement(EmptyFriendsList),
                    }
            elseif not (#friends > 0) then
                v1 = if not gameDetailsData then
                    React.createElement(
                        FriendsListMsg,
                        {msgType = "noResultFriendsList"}
                    )
                else
                    {
                        InviteLink = React.createElement(
                            FriendsMenuShareGameInviteLink,
                            {layoutOrder = 0}
                        ),
                        FriendsListMsg = React.createElement(
                            FriendsListMsg,
                            {msgType = "noResultFriendsList"}
                        ),
                    }
            elseif gameDetailsData then
                v2.InviteLink = React.createElement(
                    FriendsMenuShareGameInviteLink,
                    {layoutOrder = 0}
                )
            end
        elseif gameDetailsData then
            v2.InviteLink = React.createElement(
                FriendsMenuShareGameInviteLink,
                {layoutOrder = 0}
            )
        end
    else
        v1 = if not gameDetailsData then
            React.createElement(
                FriendsListMsg,
                {msgType = "errorFriendsList"}
            )
        else
            {
                InviteLink = React.createElement(
                    FriendsMenuShareGameInviteLink,
                    {layoutOrder = 0}
                ),
                FriendsListMsg = React.createElement(
                    FriendsListMsg,
                    {msgType = "errorFriendsList"}
                ),
            }
    end

    local createElement = React.createElement
    local v5 = {
        layoutOrder = a1.layoutOrder,
        size = a1.size,
        useAutomaticCanvasSize = true,
        canvasSizeY = UDim.new(1, 0),
        selectable = false,
        scrollingFrameRef = u17,
    }
    local CanvasPosition = React.Change.CanvasPosition
    v5[CanvasPosition] = if not FFlagUpdateInvitesToUsePaginatedFriends then
        nil
    else
        function(a1) -- Line: 206; upvalues: u21 (val), u22 (val), u4 (val); types: a1: userdata
            if 0.8
                    <= a1.CanvasPosition.Y
                        / (a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y)
                and u21 < a1.AbsoluteCanvasSize.Y then
                u22(a1.AbsoluteCanvasSize.Y)
                u4.fetchMoreFriends()
            end
        end

    return createElement(VerticalScrollView, v5, v1)
end