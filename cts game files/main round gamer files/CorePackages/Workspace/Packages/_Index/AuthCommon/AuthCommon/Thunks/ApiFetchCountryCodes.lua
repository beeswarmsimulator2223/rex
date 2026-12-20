-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.ApiFetchCountryCodes
-- Decompile time: 2.29 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Promise = require(Parent.Promise)
local PerformFetch = require(Parent.Http).PerformFetch
local GetCountryCodes = require(AuthCommon.Http.Requests.GetCountryCodes)
local CountryCode = require(AuthCommon.Models.CountryCode)
local SetCountryCodeList = require(AuthCommon.Actions.SetCountryCodeList)
local FFlagUseSignalsForCountryCodeList = require(Parent.SharedFlags).FFlagUseSignalsForCountryCodeList
local GetCountryCodeListStore = require(AuthCommon.Stores.GetCountryCodeListStore)
local u34 = {}

function u34._updateStoreWithCountryCodes(a1, a2)
    -- Line: 15
    -- upvalues: CountryCode (val), FFlagUseSignalsForCountryCodeList (val), GetCountryCodeListStore (val)
    -- upvalues: SetCountryCodeList (val), Promise (val)
    local v1 = {}

    for k, v in pairs(a2.responseBody) do
        v1[k] = (CountryCode.fromJSON(v))
    end

    if not FFlagUseSignalsForCountryCodeList then
        a1:dispatch((SetCountryCodeList(v1)))
    else
        GetCountryCodeListStore(false).setCountryCodeList(v1)
    end

    return Promise.resolve()
end

function u34.Fetch(a1) -- Line: 28; upvalues: PerformFetch (val), GetCountryCodes (val), u34 (val), Promise (val)
    return PerformFetch.Single(
        "luaapp.countriesapi.countrycodes",
        function(a1_2) -- Line: 29; upvalues: GetCountryCodes (upval), a1 (val), u34 (upval), Promise (upval)
            return (GetCountryCodes(a1)):andThen(function(a1)
                -- Line: 30
                -- upvalues: u34 (upval), a1_2 (val), Promise (upval)
                if a1 and a1.responseBody then
                    return u34._updateStoreWithCountryCodes(a1_2, a1)
                end

                return Promise.reject()
            end)
        end
    )
end

function u34.GetFetchingStatus(a1) -- Line: 40; upvalues: PerformFetch (val)
    return PerformFetch.GetStatus(a1, "luaapp.countriesapi.countrycodes")
end

return u34