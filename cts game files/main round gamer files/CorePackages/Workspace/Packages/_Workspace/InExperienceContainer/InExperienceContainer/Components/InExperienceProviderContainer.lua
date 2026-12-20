-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceContainer.InExperienceContainer.Components.InExperienceProviderContainer
-- Decompile time: 6.37 ms

local HttpService = game:GetService("HttpService")
local InExperienceContainer = script:FindFirstAncestor("InExperienceContainer")
local LocalizationService = game:GetService("LocalizationService")
local IXPService = game:GetService("IXPService")
local Parent = InExperienceContainer.Parent
local React = require(Parent.React)
local StyleProviderWithDefaultTheme = require(Parent.Style).StyleProviderWithDefaultTheme
local openWebview = require(InExperienceContainer.Http.openWebview)
local RoactRodux = require(Parent.RoactRodux)
local FetchingStatus = require(Parent.Http).Reducers.FetchingStatus
local RoactAnalytics = require(Parent.RoactServiceTags).RoactAnalytics
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local LinkingProtocol = require(Parent.LinkingProtocol).LinkingProtocol
local Analytics = require(Parent.Analytics).Analytics
local requestInternalWrapper = require(Parent.Http).NetworkLayers.requestInternalWrapper
local RoactServices = require(Parent.RoactServices).RoactServices
local ProviderContainer = require(Parent.RoactUtils).Components.ProviderContainer
local useSelectedTheme = require(Parent.RoactUtils).Hooks.useSelectedTheme
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local RoactAppPolicy = require(Parent.UniversalAppPolicy).RoactAppPolicy
local AppFeaturePolicies = require(Parent.UniversalAppPolicy).AppFeaturePolicies
local Localization = require(Parent.RobloxAppLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local UIBlox = require(Parent.UIBlox)
local SelectionCursorProvider = UIBlox.App.SelectionImage.SelectionCursorProvider
local CursorProvider = UIBlox.App.SelectionCursor.CursorProvider
local Rodux = require(Parent.Rodux)
local CountryCodeList = require(Parent.AuthCommon).Reducers.CountryCodeList
local Cryo = require(Parent.Cryo)
local GetFFlagInExperienceContainerScreenSizeReducer = require(Parent.SharedFlags).GetFFlagInExperienceContainerScreenSizeReducer
local SetScreenSize = if not GetFFlagInExperienceContainerScreenSizeReducer() then
    nil
else
    require(InExperienceContainer.Actions.SetScreenSize)
local GetFFlagInExperienceContainerAppLinking = require(Parent.SharedFlags).GetFFlagInExperienceContainerAppLinking
local GetFFlagInExperienceContainerRespectUserTheme = require(Parent.SharedFlags).GetFFlagInExperienceContainerRespectUserTheme
local FFlagUseSignalsForCountryCodeList = (require(Parent.SharedFlags)).FFlagUseSignalsForCountryCodeList
local u142 = {reducer = {}}

return function(a1)
    -- Line: 54
    -- upvalues: useSelectedTheme (val), Cryo (val), u142 (val), React (val), Rodux (val)
    -- upvalues: FFlagUseSignalsForCountryCodeList (val), CountryCodeList (val), FetchingStatus (val)
    -- upvalues: GetFFlagInExperienceContainerScreenSizeReducer (val), SetScreenSize (val)
    -- upvalues: StyleProviderWithDefaultTheme (val), GetFFlagInExperienceContainerRespectUserTheme (val)
    -- upvalues: RoactRodux (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: RoactAppExperiment (val), IXPService (val), RoactAppPolicy (val), AppFeaturePolicies (val)
    -- upvalues: RoactServices (val), RoactAnalytics (val), Analytics (val), RoactNetworking (val)
    -- upvalues: requestInternalWrapper (val), HttpService (val), AppLinking (val)
    -- upvalues: GetFFlagInExperienceContainerAppLinking (val), LinkingProtocol (val), SelectionCursorProvider (val)
    -- upvalues: CursorProvider (val), ProviderContainer (val), openWebview (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = useSelectedTheme()
    local v5 = Cryo.Dictionary.union(u142, a1)
    local v6 = React.Children.only(v5.children)
    local v7 = {Rodux.thunkMiddleware}
    local new = Rodux.Store.new
    local combineReducers = Rodux.combineReducers
    local join = Cryo.Dictionary.join
    local v8 = {
        CountryCodeList = if not FFlagUseSignalsForCountryCodeList then CountryCodeList else nil,
        FetchingStatus = FetchingStatus,
    }

    if not GetFFlagInExperienceContainerScreenSizeReducer() then
        function v3(a1, a2) -- Line: 73
            return Vector2.new(400, 400)
        end
    else
        local createReducer = Rodux.createReducer
        v1 = Vector2.new(400, 400)
        v2 = {}

        v2[SetScreenSize.name] = function(a1, a2) -- Line: 69
            return a2.screenSize
        end

        v3 = createReducer(v1, v2)
    end

    v8.ScreenSize = v3
    local v9 = new(combineReducers(join(v8, v5.reducer)), nil, v7)
    local v10 = {}
    v3 = {}
    v3.class = StyleProviderWithDefaultTheme
    v1 = {}
    v1.withDarkTheme = if not GetFFlagInExperienceContainerRespectUserTheme() then true else v4 ~= "light"
    v3.props = v1

    table.insert(v10, v3)

    table.insert(
        v10,
        {class = RoactRodux.StoreProvider, props = {store = v9}}
    )

    table.insert(
        v10,
        {
            class = LocalizationProvider,
            props = {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        }
    )

    table.insert(
        v10,
        {class = RoactAppExperiment.Provider, props = {value = IXPService}}
    )

    table.insert(
        v10,
        {class = RoactAppPolicy.Provider, props = {policy = {AppFeaturePolicies}}}
    )

    v3 = {class = RoactServices.ServiceProvider}
    v1 = {}
    v2 = {}
    v2[RoactAnalytics] = (Analytics.new())
    v2[RoactNetworking] = (requestInternalWrapper(HttpService))
    v2[AppLinking] = if not GetFFlagInExperienceContainerAppLinking() then
        nil
    else
        LinkingProtocol.default
    v1.services = v2
    v3.props = v1

    table.insert(v10, v3)

    table.insert(
        v10,
        {class = SelectionCursorProvider}
    )

    table.insert(
        v10,
        {class = CursorProvider}
    )

    return React.createElement(
        ProviderContainer,
        {providers = v10},
        {
            Child = React.cloneElement(
                v6,
                {showWebpage = openWebview}
            ),
        }
    )
end