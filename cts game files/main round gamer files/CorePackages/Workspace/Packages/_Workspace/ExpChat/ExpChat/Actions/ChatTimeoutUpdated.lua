-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.ChatTimeoutUpdated
-- Decompile time: 0.71 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 10; types: a1: number, a2: boolean
        return {endTimestamp = a1, isEnforced = a2}
    end
)