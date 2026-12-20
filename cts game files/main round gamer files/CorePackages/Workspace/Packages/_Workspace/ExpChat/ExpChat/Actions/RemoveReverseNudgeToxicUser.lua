-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.RemoveReverseNudgeToxicUser
-- Decompile time: 0.47 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 10
        return {toxicUserId = tostring(a1)}
    end
)