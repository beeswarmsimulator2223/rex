-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Actions.ChatInputBarResetTargetChannel
-- Decompile time: 1.36 ms

return require((script:FindFirstAncestor("ExpChatShared")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 10; types: a1: boolean?
        return {isGlobalTabActive = a1}
    end
)