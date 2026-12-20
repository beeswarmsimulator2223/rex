-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.AutocompleteDropdownResultsChanged
-- Decompile time: 0.53 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 12; types: a1: table, a2: string?
        return {results = a1, query = a2}
    end
)