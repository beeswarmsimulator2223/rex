-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Actions.UpdateFetchingStatus
-- Decompile time: 0.56 ms

return require((script:FindFirstAncestor("Http")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 6
        return {key = a1, status = a2}
    end
)