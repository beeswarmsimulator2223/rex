-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FetchStatusRodux.FetchStatusRodux.SetFetchStatus
-- Decompile time: 0.38 ms

return require((script:FindFirstAncestor("FetchStatusRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 6
        return {fetchNamespace = a1, fetchKey = a2, fetchStatus = a3}
    end
)