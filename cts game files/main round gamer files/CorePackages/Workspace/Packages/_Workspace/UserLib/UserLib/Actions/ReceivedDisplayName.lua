-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Actions.ReceivedDisplayName
-- Decompile time: 0.70 ms

return require((script:FindFirstAncestor("UserLib")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 6
        return {userId = tostring(a1), displayName = a2}
    end
)