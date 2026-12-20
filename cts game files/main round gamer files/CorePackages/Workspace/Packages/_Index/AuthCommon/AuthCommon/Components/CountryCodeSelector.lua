-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.CountryCodeSelector
-- Decompile time: 4.08 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local RoactRodux = require(Parent.RoactRodux)
local RoactServices = require(Parent.RoactServices).RoactServices
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local Cryo = require(Parent.Cryo)
local useSignalState = require(Parent.SignalsReact).useSignalState
local FFlagUseSignalsForCountryCodeList = require(Parent.SharedFlags).FFlagUseSignalsForCountryCodeList
local GetCountryCodeListStore = require(AuthCommon.Stores.GetCountryCodeListStore)
local ListSearchWidget = require(AuthCommon.Components.ListSearchWidget)
local ApiFetchCountryCodes = require(AuthCommon.Thunks.ApiFetchCountryCodes)
local CountryCodeSelectorButton = require(AuthCommon.Components.CountryCodeSelectorButton)
local v1 = Roact.PureComponent:extend("CountryCodeSelector")

function v1.init(a1) -- Line: 21
    a1.props.fetchCountryCodes(a1.props.networking):catch(function() -- Line: 22
    end)
end

function v1.render(a1) -- Line: 27; upvalues: Roact (val), ListSearchWidget (val), CountryCodeSelectorButton (val)
    return Roact.createElement(
        ListSearchWidget,
        {
            Heading = "Authentication.SignUp.Heading.CountryCodeSelector",
            CloseCallback = a1.props.CloseCallback,
            VisibilityTarget = if not a1.props.WidgetVisible then 0 else 1,
            List = a1.props.countryCodeList,
            ListButton = CountryCodeSelectorButton,
            SelectionCallback = a1.props.SelectionCallback,
        }
    )
end

local connect = RoactRodux.connect
local u78 = connect(
    if not FFlagUseSignalsForCountryCodeList then
        function(a1) -- Line: 41
            return {countryCodeList = a1.CountryCodeList}
        end
    else
        nil,
    function(a1) -- Line: 46; upvalues: ApiFetchCountryCodes (val)
        return {
            fetchCountryCodes = function(a1_2) -- Line: 48; upvalues: a1 (val), ApiFetchCountryCodes (upval)
                return a1(ApiFetchCountryCodes.Fetch(a1_2))
            end,
        }
    end
)(v1)

if FFlagUseSignalsForCountryCodeList then
    u78 = React.memo(function(a1)
        -- Line: 57
        -- upvalues: useSignalState (val), GetCountryCodeListStore (val), Roact (val), u78 (val), Cryo (val)
        return Roact.createElement(
            u78,
            Cryo.Dictionary.union(
                a1,
                {
                    countryCodeList = useSignalState(GetCountryCodeListStore(false).getCountryCodeList),
                }
            )
        )
    end)
end

return RoactServices.connect({networking = RoactNetworking})(u78)