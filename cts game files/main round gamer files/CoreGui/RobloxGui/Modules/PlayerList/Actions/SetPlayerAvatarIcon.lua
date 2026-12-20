-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Actions.SetPlayerAvatarIcon
-- Decompile time: 0.41 ms

return require(script.Parent.Parent.ActionCreator)(
    "SetPlayerAvatarIcon",
    function(a1, a2) -- Line: 4
        return {player = a1, userId = a1.UserId, avatarIcon = a2}
    end
)