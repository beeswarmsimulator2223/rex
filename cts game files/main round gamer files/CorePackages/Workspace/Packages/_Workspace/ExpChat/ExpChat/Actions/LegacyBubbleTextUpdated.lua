-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.LegacyBubbleTextUpdated
-- Decompile time: 0.70 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 11; types: a1: string, a2: string
        return {messageId = a1, newText = a2}
    end
)