-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Actions.SetUserPresence
-- Decompile time: 2.07 ms

return require((script:FindFirstAncestor("UserLib")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 6
        return {userId = tostring(a1), presence = a2, lastLocation = a3}
    end
)