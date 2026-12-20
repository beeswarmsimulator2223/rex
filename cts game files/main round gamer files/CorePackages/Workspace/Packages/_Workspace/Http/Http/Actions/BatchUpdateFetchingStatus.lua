-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Actions.BatchUpdateFetchingStatus
-- Decompile time: 1.47 ms

return require((script:FindFirstAncestor("Http")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 11; types: a1: table, a2: boolean?
        return {fetchingStatuses = a1, shouldImmediatelyDispatch = a2 or false}
    end
)