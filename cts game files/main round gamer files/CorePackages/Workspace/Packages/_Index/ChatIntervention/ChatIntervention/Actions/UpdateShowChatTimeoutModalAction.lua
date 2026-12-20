-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatIntervention.ChatIntervention.Actions.UpdateShowChatTimeoutModalAction
-- Decompile time: 0.45 ms

return require((script:FindFirstAncestor("ChatIntervention")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 9; types: a1: boolean
        return {isShow = a1}
    end
)