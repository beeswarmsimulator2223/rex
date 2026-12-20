-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.ChatPrivacySettingsReceived
-- Decompile time: 0.60 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 10; types: a1: boolean
        return {canUserChat = a1}
    end
)