-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.InExperienceMenuReact
-- Decompile time: 2.66 ms

local CorePackages = game:GetService("CorePackages")
local EventIngestService = game:GetService("EventIngestService")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local Analytics = require(CorePackages.Workspace.Packages.Analytics).Analytics
local EventIngest = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventIngest
local InExperienceLocales = require(CorePackages.Workspace.Packages.InExperienceLocales)
local Localization_2 = require(CorePackages.Workspace.Packages.Localization)
local ServiceProvider = require(CorePackages.Workspace.Packages.RoactServices).RoactServices.ServiceProvider
local RoactServiceTags = require(CorePackages.Workspace.Packages.RoactServiceTags)
local Utils = require(script.Parent.Integrations.Utils)
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local RoactAnalytics = RoactServiceTags.RoactAnalytics
local LocalizationProvider = Localization_2.LocalizationProvider
local GetLocalizationServiceStore = Localization_2.GetLocalizationServiceStore
local Localization = InExperienceLocales.Localization
local FoundationProvider = Foundation.FoundationProvider
local u69 = {colorMode = Foundation.Enums.ColorMode.Dark}

return React.memo(function(a1)
    -- Line: 38
    -- upvalues: GetLocalizationServiceStore (val), SignalsReact (val), Localization (val), React (val)
    -- upvalues: ServiceProvider (val), AppEventIngestService (val), EventIngest (val), EventIngestService (val)
    -- upvalues: RoactAnalytics (val), Analytics (val), LocalizationProvider (val), FoundationProvider (val), u69 (val)
    -- upvalues: Utils (val)
    -- types: a1: table
    local v1 = Localization.new((SignalsReact.useSignalState((GetLocalizationServiceStore(false)).getRobloxLocaleId)))
    local createElement = React.createElement
    local v2 = {}
    local v3 = {}
    v3[AppEventIngestService] = (EventIngest.new(EventIngestService))
    v3[RoactAnalytics] = (Analytics.new())
    v2.services = v3
    v3 = {}
    local createElement_2 = React.createElement
    local v4 = {}
    local createElement_3 = React.createElement
    local v5 = {}
    local theme = a1.theme or u69.colorMode
    v5.colorMode = theme
    v5.device = Utils.getDeviceType()
    v4.FoundationProvider = createElement_3(FoundationProvider, v5, a1.children)
    v3.LocalizationProvider = createElement_2(
        LocalizationProvider,
        {localization = v1},
        v4
    )

    return createElement(ServiceProvider, v2, v3)
end)