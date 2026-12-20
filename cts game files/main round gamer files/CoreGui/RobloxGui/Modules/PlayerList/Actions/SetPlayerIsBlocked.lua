-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Actions.SetPlayerIsBlocked
-- Decompile time: 0.81 ms

return require(script.Parent.Parent.ActionCreator)(
    "SetPlayerIsBlocked",
    function(a1, a2) -- Line: 4
        return {player = a1, userId = a1.UserId, isBlocked = a2}
    end
)