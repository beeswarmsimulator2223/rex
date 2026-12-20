-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayabilityRodux.PlayabilityRodux.PlayabilityStatus.SetPlayabilityStatus
-- Decompile time: 0.73 ms

return require((script:FindFirstAncestor("PlayabilityRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 18
        assert(type(a1) == "table", "SetPlayabilityStatus action expects playabilityStatus to be a table")
        return {playabilityStatus = a1}
    end
)