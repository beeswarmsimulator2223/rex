-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Actions.SetPlayerIsFollowing
-- Decompile time: 0.28 ms

return require(script.Parent.Parent.ActionCreator)(
    "SetPlayerIsFollowing",
    function(a1, a2) -- Line: 4
        return {player = a1, userId = a1.UserId, isFollowing = a2}
    end
)