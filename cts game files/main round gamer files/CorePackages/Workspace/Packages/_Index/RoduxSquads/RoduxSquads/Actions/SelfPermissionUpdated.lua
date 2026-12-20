-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Actions.SelfPermissionUpdated
-- Decompile time: 0.32 ms

return require((script:FindFirstAncestor("RoduxSquads")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 6
        return {payload = {selfPermissions = a1}}
    end
)