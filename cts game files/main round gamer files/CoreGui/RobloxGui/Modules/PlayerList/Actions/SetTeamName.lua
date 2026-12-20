-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Actions.SetTeamName
-- Decompile time: 0.37 ms

return require(script.Parent.Parent.ActionCreator)(
    "SetTeamName",
    function(a1, a2) -- Line: 4
        return {isTeamAction = true, team = a1, teamName = a2}
    end
)