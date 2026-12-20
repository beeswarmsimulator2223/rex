-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Actions.SetLocalUserId
-- Decompile time: 0.59 ms

return require((script:FindFirstAncestor("UserLib")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 6; types: a1: string
        return {userId = a1}
    end
)