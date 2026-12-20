-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Actions.SetConnectionState
-- Decompile time: 0.32 ms

return require((script:FindFirstAncestor("AppChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 7
        return {connectionState = a1}
    end
)