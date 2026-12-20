-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Reducers.CountryCodeList
-- Decompile time: 0.94 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local SetCountryCodeList = require(AuthCommon.Actions.SetCountryCodeList)

return function(a1, a2) -- Line: 13; upvalues: SetCountryCodeList (val); types: a1: table?
    local countryCodeList = a1 or {}
    assert(countryCodeList, "")

    if a2.type == SetCountryCodeList.name then
        countryCodeList = a2.countryCodeList
    end

    return countryCodeList
end