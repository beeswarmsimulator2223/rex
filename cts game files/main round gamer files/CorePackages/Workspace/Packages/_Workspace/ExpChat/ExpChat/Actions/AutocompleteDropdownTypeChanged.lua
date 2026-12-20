-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.AutocompleteDropdownTypeChanged
-- Decompile time: 0.49 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 9; types: a1: string
        return {autocompleteType = a1}
    end
)