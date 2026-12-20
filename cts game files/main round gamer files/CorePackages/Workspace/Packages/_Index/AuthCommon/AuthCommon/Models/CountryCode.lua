-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Models.CountryCode
-- Decompile time: 0.40 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
require(AuthCommon.Common.Types)

return {
    new = function() -- Line: 8
        return {}
    end,
    fromJSON = function(a1) -- Line: 14
        return {
            name = a1.name,
            code = a1.code,
            prefix = a1.prefix,
            localizedName = a1.localizedName,
            isDefault = a1.isDefault,
        }
    end,
}