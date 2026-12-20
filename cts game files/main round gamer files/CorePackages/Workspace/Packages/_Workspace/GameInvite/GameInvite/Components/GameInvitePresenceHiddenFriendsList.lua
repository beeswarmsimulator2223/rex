-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInvitePresenceHiddenFriendsList
-- Decompile time: 1.71 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local FriendsMenu = require(Parent.FriendsMenu)
local hidePresenceInOtherExperience = require(GameInvite.utils.hidePresenceInOtherExperience)
local FriendsMenuFriendsList = FriendsMenu.FriendsMenuFriendsList
local FriendsListContext = FriendsMenu.FriendsListContext

return function(a1)
    -- Line: 16
    -- upvalues: React (val), FriendsListContext (val), hidePresenceInOtherExperience (val)
    -- upvalues: FriendsMenuFriendsList (val)
    local u4 = React.useContext(FriendsListContext)
    local friends = u4.friends
    local v1 = {friends}
    local u11 = React.useMemo(
        function() -- Line: 20; upvalues: hidePresenceInOtherExperience (upval), friends (val)
            return hidePresenceInOtherExperience(friends, (tostring(game.GameId)))
        end,
        v1
    )

    return React.createElement(
        FriendsListContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 24; upvalues: u4 (val), u11 (val)
                    local v1 = table.clone(u4)
                    v1.friends = u11

                    return v1
                end,
                {u4, u11}
            ),
        },
        {FriendsList = React.createElement(FriendsMenuFriendsList, a1)}
    )
end