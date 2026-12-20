-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Actions.SetLocalUserUnder13
-- Decompile time: 1.50 ms

return require((script:FindFirstAncestor("UserLib")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 6
        return {isUnder13 = a1}
    end
)