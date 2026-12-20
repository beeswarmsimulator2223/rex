-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Actions.SetUserHasRobloxSubscription
-- Decompile time: 1.23 ms

return require((script:FindFirstAncestor("UserLib")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 6
        return {userId = a1, hasRobloxSubscription = a2}
    end
)