-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Actions.SetPlayerFriendStatus
-- Decompile time: 0.42 ms

return require(script.Parent.Parent.ActionCreator)(
    "SetPlayerFriendStatus",
    function(a1, a2) -- Line: 4
        return {player = a1, userId = a1.UserId, friendStatus = a2}
    end
)