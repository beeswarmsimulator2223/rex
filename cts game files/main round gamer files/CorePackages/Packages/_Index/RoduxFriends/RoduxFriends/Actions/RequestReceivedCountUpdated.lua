-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Actions.RequestReceivedCountUpdated
-- Decompile time: 0.53 ms

return require((script:FindFirstAncestor("RoduxFriends")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        assert(type(a1) == "number", "Request count must be a number")
        return {payload = {count = a1}}
    end
)