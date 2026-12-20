-- Script path: game:GetService("CorePackages").Packages._Index.RoduxAliases.RoduxAliases.Actions.ReceivedCanShowUserAlias
-- Decompile time: 0.46 ms

return (require((script:FindFirstAncestor("RoduxAliases")).Parent.Rodux)).makeActionCreator(
    (require(script.Parent.ActionDomain)) .. script.Name,
    function(a1) -- Line: 6
        return {payload = {showUserAlias = a1}}
    end
)