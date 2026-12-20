-- Script path: game:GetService("CorePackages").Packages._Index.RoduxUsers.RoduxUsers.Actions.UserRemoved
-- Decompile time: 0.34 ms

return require((script:FindFirstAncestor("RoduxUsers")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        return {payload = {id = a1}}
    end
)