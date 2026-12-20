-- Script path: game:GetService("CorePackages").Packages._Index.RoduxAliases.RoduxAliases.Actions.AliasRemoved
-- Decompile time: 0.79 ms

return require((script:FindFirstAncestor("RoduxAliases")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        return {payload = {userId = a1}}
    end
)