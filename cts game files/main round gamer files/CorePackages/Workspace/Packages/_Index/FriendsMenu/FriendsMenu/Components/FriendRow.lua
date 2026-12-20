-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Components.FriendRow
-- Decompile time: 8.74 ms

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Components = FriendsMenu.Components
local Parent = FriendsMenu.Parent
local Context = FriendsMenu.Context
local Enums = FriendsMenu.Enums
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Cryo = require(Parent.Cryo)
local SharedFlags = require(Parent.SharedFlags)
local GetFFlagEnableCommonFriendsMenu = SharedFlags.GetFFlagEnableCommonFriendsMenu
local GetFFlagFriendsMenuDummyLoadingFriendsFix = SharedFlags.GetFFlagFriendsMenuDummyLoadingFriendsFix
local FFlagGameInviteLegacyListJoin = SharedFlags.FFlagGameInviteLegacyListJoin
local Foundation = require(Parent.Foundation)
local useCursor = Foundation.Hooks.useCursor
local FriendThumbnail = require(Components.FriendThumbnail)
local FriendsMenuButton = require(Components.FriendsMenuButton)
local FriendInfo = require(Components.FriendInfo)
local FriendsMenuCheckbox = require(Components.FriendsMenuCheckbox)
local InviteCallbackContext = if not GetFFlagEnableCommonFriendsMenu() then
    require(Context.InviteFriendContext)
else
    require(Context.InviteCallbackContext)
local SelectedUsersContext = require(Context.SelectedUsersContext)
local FriendMenuType = require(Enums.FriendMenuType)
local useStyle = UIBlox.Core.Style.useStyle

require(FriendsMenu.friendsMenuModalType)

local u70 = UDim2.new(1, 0, 0.5, 0)
local u74 = Vector2.new(1, 0.5)

local function u75() -- Line: 43
end

local u76 = {sidePadding = 24, isFullRowActivatable = false}

return function(a1)
    -- Line: 64
    -- upvalues: Cryo (val), u76 (val), React (val), useStyle (val), InviteCallbackContext (val)
    -- upvalues: SelectedUsersContext (val), useCursor (val), Foundation (val)
    -- upvalues: GetFFlagFriendsMenuDummyLoadingFriendsFix (val), FriendMenuType (val), u75 (val), FriendThumbnail (val)
    -- upvalues: FFlagGameInviteLegacyListJoin (val), FriendInfo (val), FriendsMenuCheckbox (val), u70 (val), u74 (val)
    -- upvalues: FriendsMenuButton (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u76, a1)
    local v1, u11 = React.useState(false)
    local Theme = useStyle().Theme
    local friend = u6.friend

    assert(friend, "friend should be non-nil. Silence type checker.")

    local u23 = React.useContext(InviteCallbackContext)
    local u27 = React.useContext(SelectedUsersContext)
    local sidePadding = u6.sidePadding
    local v2 = useCursor(Foundation.Enums.CursorType.RoundedSlot)
    local isFullRowActivatable = u6.isFullRowActivatable

    if isFullRowActivatable then
        isFullRowActivatable = not u6.isFetchingFriends
    end

    local useCallback = React.useCallback
    local v3 = {
        u23,
        u23.inviteSingleFriend,
        friend.id,
        friend.isLoadingPlaceholder,
        u6.layoutOrder,
    }
    local u50 = useCallback(
        function() -- Line: 80; upvalues: u23 (val), friend (val), u6 (val)
            if u23 and u23.inviteSingleFriend and not friend.isLoadingPlaceholder then
                u23.inviteSingleFriend(friend.id, u6.layoutOrder)
            end
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v4 = {
        u27.isFriendSelected,
        u27.removeFriend,
        u27.addFriend,
        u6.friend.id,
    }
    local u61 = useCallback_2(
        function() -- Line: 95; upvalues: u27 (val), u6 (val)
            if u27.isFriendSelected(u6.friend.id) then
                u27.removeFriend(u6.friend.id, u6.friend.displayName)
                return
            end

            u27.addFriend(u6.friend.id, u6.friend.displayName)
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    local v5 = {isFullRowActivatable, u6.menuType, u50, u61, friend.isLoadingPlaceholder}
    v3 = useCallback_3(
        function()
            -- Line: 111
            -- upvalues: isFullRowActivatable (val), GetFFlagFriendsMenuDummyLoadingFriendsFix (upval), friend (val)
            -- upvalues: u6 (val), FriendMenuType (upval), u50 (val), u61 (val)
            if not isFullRowActivatable then
                return
            end

            if GetFFlagFriendsMenuDummyLoadingFriendsFix() and friend.isLoadingPlaceholder then
                return
            end

            if u6.menuType ~= FriendMenuType.MultiSelect then
                u50()
                return
            end

            u61()
        end,
        v5
    )
    local createElement = React.createElement
    local v6 = {Size = UDim2.new(1, 0, 0, 72), AutomaticSize = Enum.AutomaticSize.Y}
    local Color = v1 and Theme.BackgroundOnHover.Color or Theme.BackgroundDefault.Color
    v6.BackgroundColor3 = Color
    local Transparency = if not v1 then
        if not u6.backgroundTransparency then
            Theme.BackgroundDefault.Transparency
        else
            u6.backgroundTransparency
    else
        Theme.BackgroundOnHover.Transparency
    v6.BackgroundTransparency = Transparency
    v6.BorderSizePixel = 0
    v6.LayoutOrder = u6.layoutOrder
    v6.SelectionImageObject = if not u6.isFullRowActivatable then nil else v2

    v6[React.Event.MouseEnter] = function() -- Line: 146; upvalues: u6 (val), u11 (val)
        if not u6.isFetchingFriends then
            u11(true)
        end
    end

    v6[React.Event.MouseLeave] = function() -- Line: 151; upvalues: u11 (val)
        u11(false)
    end

    local Activated = React.Event.Activated
    v6[Activated] = if not GetFFlagFriendsMenuDummyLoadingFriendsFix() then
        if isFullRowActivatable then v3 else u75
    else
        if friend.isLoadingPlaceholder then u75 else if isFullRowActivatable then v3 else u75
    v6.AutoButtonColor = isFullRowActivatable
    local v7 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, 12),
            }
        ),
    }
    v7.Padding = React.createElement(
        "UIPadding",
        {
            PaddingRight = UDim.new(0, sidePadding),
            PaddingLeft = UDim.new(0, sidePadding),
            PaddingBottom = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 8),
        }
    )
    v7.ThumbnailAndPresenceWrapper = React.createElement(
        FriendThumbnail,
        {
            LayoutOrder = 1,
            friend = friend,
            isHoverRow = v1,
            size = UDim2.new(0, 56, 0, 56),
            position = UDim2.new(0, 0, 0.5, 0),
            anchorPoint = Vector2.new(0, 0.5),
            isFetchingFriends = u6.isFetchingFriends,
        }
    )
    local v8 = if not FFlagGameInviteLegacyListJoin or not u6.renderJoinButton then
        React.createElement(
            FriendInfo,
            {
                LayoutOrder = 2,
                position = UDim2.new(0, 56, 0, 0),
                size = UDim2.new(1, -134, 0, 0),
                friend = friend,
                isFetchingFriendsNames = u6.isFetchingFriendsNames,
            }
        )
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(1, -134, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, 12),
                    }
                ),
                FriendInfo = React.createElement(
                    FriendInfo,
                    {
                        LayoutOrder = 1,
                        position = UDim2.new(0, 0, 0, 0),
                        size = UDim2.fromScale(1, 0),
                        friend = friend,
                        isFetchingFriendsNames = u6.isFetchingFriendsNames,
                    }
                ),
                JoinButton = u6.renderJoinButton(friend, 2),
            }
        )
    v7.UserInfo = v8
    v8 = if u6.menuType ~= FriendMenuType.MultiSelect then
        React.createElement(
            FriendsMenuButton,
            {
                layoutOrder = 3,
                size = UDim2.new(0, 66, 0, 36),
                position = u70,
                anchorPoint = u74,
                friend = friend,
                onInvite = u50,
                isFullRowActivatable = u6.isFullRowActivatable,
            }
        )
    else
        React.createElement(
            FriendsMenuCheckbox,
            {
                layoutOrder = 3,
                size = UDim2.new(0, 66, 0, 36),
                position = u70,
                anchorPoint = u74,
                friend = friend,
                isDisabled = u6.isFetchingFriends,
                selectable = if not u6.isFullRowActivatable then nil else false,
            }
        )
    v7.InviteButton = v8

    return createElement("ImageButton", v6, v7)
end