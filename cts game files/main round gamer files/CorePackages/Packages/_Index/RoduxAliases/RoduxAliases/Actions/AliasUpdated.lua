-- Script path: game:GetService("CorePackages").Packages._Index.RoduxAliases.RoduxAliases.Actions.AliasUpdated
-- Decompile time: 0.59 ms

return require((script:FindFirstAncestor("RoduxAliases")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 5
        return {payload = {userId = a1, newAlias = a2}}
    end
)