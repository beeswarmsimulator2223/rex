-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Actions.SetTeamColor
-- Decompile time: 0.43 ms

return require(script.Parent.Parent.ActionCreator)(
    "SetTeamColor",
    function(a1, a2) -- Line: 4
        return {isTeamAction = true, team = a1, teamColor = a2}
    end
)