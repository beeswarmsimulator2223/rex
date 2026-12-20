-- Script path: game:GetService("CorePackages").Packages._Index.RoduxUsers.RoduxUsers.Actions.UserUpdated
-- Decompile time: 0.29 ms

return require((script:FindFirstAncestor("RoduxUsers")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        return {payload = a1}
    end
)