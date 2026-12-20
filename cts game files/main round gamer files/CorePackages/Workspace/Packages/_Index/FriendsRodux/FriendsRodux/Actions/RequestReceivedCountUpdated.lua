-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Actions.RequestReceivedCountUpdated
-- Decompile time: 0.43 ms

return require(script.Parent.Parent.Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        assert(type(a1) == "number", "Request count must be a number")
        return {payload = {count = a1}}
    end
)