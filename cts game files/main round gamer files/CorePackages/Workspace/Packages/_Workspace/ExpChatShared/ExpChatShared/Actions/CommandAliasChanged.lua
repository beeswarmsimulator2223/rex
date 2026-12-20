-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Actions.CommandAliasChanged
-- Decompile time: 0.61 ms

return require((script:FindFirstAncestor("ExpChatShared")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 12; types: a1: string, a2: string, a3: string
        return {name = a1, primaryAlias = a2, secondaryAlias = a3}
    end
)