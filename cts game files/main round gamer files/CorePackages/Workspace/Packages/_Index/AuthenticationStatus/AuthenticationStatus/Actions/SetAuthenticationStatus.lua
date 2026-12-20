-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthenticationStatus.AuthenticationStatus.Actions.SetAuthenticationStatus
-- Decompile time: 0.49 ms

return require((script:FindFirstAncestor("AuthenticationStatus")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        return {status = a1}
    end
)