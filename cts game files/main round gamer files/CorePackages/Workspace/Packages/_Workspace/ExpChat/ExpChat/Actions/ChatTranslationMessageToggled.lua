-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.ChatTranslationMessageToggled
-- Decompile time: 0.67 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 10; types: a1: boolean, a2: string
        return {useTranslation = a1, messageId = a2}
    end
)