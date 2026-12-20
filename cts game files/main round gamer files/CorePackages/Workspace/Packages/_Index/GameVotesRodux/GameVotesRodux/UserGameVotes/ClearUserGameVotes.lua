-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameVotesRodux.GameVotesRodux.UserGameVotes.ClearUserGameVotes
-- Decompile time: 0.45 ms

return require((script:FindFirstAncestor("GameVotesRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        assert(type(a1) == "string", "ClearUserGameVotes: universeId must be a string")
        return {universeId = a1}
    end
)