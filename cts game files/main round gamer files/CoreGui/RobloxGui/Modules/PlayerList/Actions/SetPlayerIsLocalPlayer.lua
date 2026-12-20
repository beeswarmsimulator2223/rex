-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Actions.SetPlayerIsLocalPlayer
-- Decompile time: 0.31 ms

return require(script.Parent.Parent.ActionCreator)(
    "SetPlayerIsLocalPlayer",
    function(a1, a2) -- Line: 4
        return {player = a1, userId = a1.UserId, isLocalPlayer = a2}
    end
)