-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameVotesRodux.GameVotesRodux.GameVotes.SetGameVotes
-- Decompile time: 0.56 ms

return require((script:FindFirstAncestor("GameVotesRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 11
        assert(type(a1) == "string", "SetGameVotes: universeId must be a string")
        assert(type(a2) == "number", "SetGameVotes: upVotes must be a number")
        assert(type(a3) == "number", "SetGameVotes: downVotes must be a number")

        return {universeId = a1, upVotes = a2, downVotes = a3}
    end
)