-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameVotesRodux.GameVotesRodux.UserGameVotes.SetUserGameVotes
-- Decompile time: 1.20 ms

return require((script:FindFirstAncestor("GameVotesRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4) -- Line: 12
        assert(type(a1) == "string", "SetUserGameVotes: universeId must be a string")
        assert(type(a2) == "boolean", "SetUserGameVotes: canVote must be a boolean")
        assert(type(a3) == "string", "SetUserGameVotes: userVote must be a string")
        assert(type(a4) == "string", "SetUserGameVotes: reasonForNotVoteable must be a string")

        return {universeId = a1, canVote = a2, userVote = a3, reasonForNotVoteable = a4}
    end
)