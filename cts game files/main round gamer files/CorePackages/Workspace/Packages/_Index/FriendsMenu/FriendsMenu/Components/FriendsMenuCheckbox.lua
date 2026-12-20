-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Components.FriendsMenuCheckbox
-- Decompile time: 1.39 ms

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Parent = FriendsMenu.Parent
local Context = FriendsMenu.Context
local React = require(Parent.React)
local Checkbox = (require(Parent.Foundation)).Checkbox

require(FriendsMenu.friendsMenuModalType)

local SelectedUsersContext = require(Context.SelectedUsersContext)

return function(a1) -- Line: 23; upvalues: React (val), SelectedUsersContext (val), Checkbox (val); types: a1: table
    local u4 = React.useContext(SelectedUsersContext)
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            AnchorPoint = a1.anchorPoint,
            Position = a1.position,
            LayoutOrder = a1.layoutOrder,
        },
        {
            CheckboxAlignment = React.createElement(
                "UIListLayout",
                {VerticalAlignment = Enum.VerticalAlignment.Center}
            ),
            Button = React.createElement(
                Checkbox,
                {
                    label = "",
                    onActivated = React.useCallback(
                        function() -- Line: 27; upvalues: u4 (val), a1 (val)
                            if u4.isFriendSelected(a1.friend.id) then
                                u4.removeFriend(a1.friend.id)
                                return
                            end

                            u4.addFriend(a1.friend.id, a1.friend.displayName)
                        end,
                        {
                            u4.isFriendSelected(a1.friend.id),
                            u4.removeFriend,
                            u4.addFriend,
                            a1.friend.id,
                        }
                    ),
                    isChecked = u4.isFriendSelected(a1.friend.id),
                    isDisabled = a1.isDisabled,
                    Selectable = a1.selectable,
                }
            ),
        }
    )
end