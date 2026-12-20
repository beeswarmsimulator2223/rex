-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Actions.AddUser
-- Decompile time: 0.58 ms

return require((script:FindFirstAncestor("UserLib")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 6
        return {user = a1}
    end
)