-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialModalsCommon.SocialModalsCommon.Actions.UpdateIsDiscoverabilityUnset
-- Decompile time: 0.71 ms

return require((script:FindFirstAncestor("SocialModalsCommon")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 9; types: a1: table
        local v1 = string.format("UpdateIsDiscoverabilityUnset action expects params to be a table, was %s", (type(a1)))
        assert(type(a1) == "table", v1)

        return a1
    end
)