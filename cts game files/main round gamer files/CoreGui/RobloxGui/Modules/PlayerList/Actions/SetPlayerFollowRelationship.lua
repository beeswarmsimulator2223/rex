-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Actions.SetPlayerFollowRelationship
-- Decompile time: 0.31 ms

return require(script.Parent.Parent.ActionCreator)(
    "SetPlayerFollowRelationship",
    function(a1, a2, a3) -- Line: 4
        return {player = a1, userId = a1.UserId, isFollower = a2, isFollowing = a3}
    end
)