-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Actions.PlayerAdded
-- Decompile time: 0.79 ms

return require((script:FindFirstAncestor("ExpChatShared")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4) -- Line: 15; types: a2: string, a3: string, a4: boolean?
        return {userId = tostring(a1), username = a2, displayName = a3, hasVerifiedBadge = a4}
    end
)