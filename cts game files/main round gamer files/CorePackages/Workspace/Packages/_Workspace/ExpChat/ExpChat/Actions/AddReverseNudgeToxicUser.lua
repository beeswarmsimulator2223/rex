-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.AddReverseNudgeToxicUser
-- Decompile time: 1.03 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 11; types: a2: string
        return {toxicUserId = tostring(a1), reverseNudgeType = a2}
    end
)