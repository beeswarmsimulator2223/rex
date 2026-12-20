-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.GameDetails.SetGameDetailError
-- Decompile time: 0.46 ms

return require((script:FindFirstAncestor("GameDetailRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 13
        return {universeId = a1, errorType = a2}
    end
)