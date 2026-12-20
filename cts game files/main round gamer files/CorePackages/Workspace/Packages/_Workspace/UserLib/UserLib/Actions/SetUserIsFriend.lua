-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Actions.SetUserIsFriend
-- Decompile time: 0.96 ms

return require((script:FindFirstAncestor("UserLib")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 6
        return {userId = a1, isFriend = a2}
    end
)