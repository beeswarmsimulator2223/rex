-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Actions.SetPlayerLeaderstat
-- Decompile time: 0.32 ms

return require(script.Parent.Parent.ActionCreator)(
    "SetPlayerLeaderstat",
    function(a1, a2, a3) -- Line: 4
        return {player = a1, userId = a1.UserId, leaderstat = a2, value = a3}
    end
)