-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Actions.CurrentExperienceInviteDismissed
-- Decompile time: 0.55 ms

return require((script:FindFirstAncestor("RoduxSquads")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5; types: a1: string
        return {payload = {notificationId = a1}}
    end
)