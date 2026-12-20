-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.BubbleChatChildSettingChanged
-- Decompile time: 0.69 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 11; types: a1: string, a2: string
        return {childName = a1, property = a2, value = a3}
    end
)