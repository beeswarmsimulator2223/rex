-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Reducers.installReducer
-- Decompile time: 1.03 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Rodux = require(Parent.Rodux)
local CountryCodeList = require(AuthCommon.Reducers.CountryCodeList)
local FFlagUseSignalsForCountryCodeList = (require(Parent.SharedFlags)).FFlagUseSignalsForCountryCodeList

return function() -- Line: 10; upvalues: Rodux (val), FFlagUseSignalsForCountryCodeList (val), CountryCodeList (val)
    return Rodux.combineReducers({CountryCodeList = if not FFlagUseSignalsForCountryCodeList then CountryCodeList else nil})
end