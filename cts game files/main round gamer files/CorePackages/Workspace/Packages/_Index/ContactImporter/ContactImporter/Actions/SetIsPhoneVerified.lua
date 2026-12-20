-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Actions.SetIsPhoneVerified
-- Decompile time: 0.46 ms

return require(script.Parent.Parent.dependencies).Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 9; types: a1: table
        local v1 = string.format("SetIsPhoneVerified action expects params to be a table, was %s", (type(a1)))
        assert(type(a1) == "table", v1)

        return a1
    end
)