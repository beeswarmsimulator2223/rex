-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCommon.FriendsCommon.Hooks.useHandleFriendshipEvent
-- Decompile time: 0.93 ms

local FriendsCommon = script:FindFirstAncestor("FriendsCommon")
local Parent = FriendsCommon.Parent
local React = require(Parent.React)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local handleFriendshipEvent = require(FriendsCommon.EventHandlers.handleFriendshipEvent)

return function() -- Line: 10; upvalues: useLocalUserId (val), React (val), handleFriendshipEvent (val)
    local u1 = useLocalUserId()
    return (React.useCallback(
        function(a1) -- Line: 13; upvalues: handleFriendshipEvent (upval), u1 (val)
            handleFriendshipEvent({localUserId = u1, friendshipUpdate = a1})
        end,
        {}
    ))
end