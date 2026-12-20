-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.InGame.CountryCodeDropdownContainer
-- Decompile time: 1.70 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local React = require(Parent.React)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local ApiFetchCountryCodes = require(AuthCommon.Thunks.ApiFetchCountryCodes)
local CountryCodeDropdownView = require(AuthCommon.Components.InGame.CountryCodeDropdownView)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local FFlagUseSignalsForCountryCodeList = require(Parent.SharedFlags).FFlagUseSignalsForCountryCodeList
local GetCountryCodeListStore = require(AuthCommon.Stores.GetCountryCodeListStore)

require(AuthCommon.Common.Types)

return function(a1)
    -- Line: 23
    -- upvalues: useRoactService (val), RoactNetworking (val), useDispatch (val), ApiFetchCountryCodes (val)
    -- upvalues: FFlagUseSignalsForCountryCodeList (val), useSignalState (val), GetCountryCodeListStore (val)
    -- upvalues: useSelector (val), React (val), CountryCodeDropdownView (val)
    -- types: a1: table
    local u3 = useRoactService(RoactNetworking)
    local u5 = useDispatch()
    local position = a1.position
    local maxHeight = a1.maxHeight
    local dropdownVisible = a1.dropdownVisible
    local onCountryCodeSelected = a1.onCountryCodeSelected

    local function v1(a1) -- Line: 31; upvalues: u5 (val), ApiFetchCountryCodes (upval)
        return u5(ApiFetchCountryCodes.Fetch(a1))
    end

    local v2 = if not FFlagUseSignalsForCountryCodeList then
        useSelector(function(a1) -- Line: 37
            return a1.CountryCodeList
        end)
    else
        useSignalState(GetCountryCodeListStore(false).getCountryCodeList)

    React.useEffect(
        function() -- Line: 41; upvalues: u3 (val), u5 (val), ApiFetchCountryCodes (upval)
            (u5(ApiFetchCountryCodes.Fetch(u3))):catch(function() -- Line: 42
            end)
        end,
        {}
    )

    return React.createElement(
        CountryCodeDropdownView,
        {
            dropdownVisible = dropdownVisible,
            countryCodeList = v2,
            onCountryCodeSelected = onCountryCodeSelected,
            maxHeight = maxHeight,
            position = position,
        }
    )
end