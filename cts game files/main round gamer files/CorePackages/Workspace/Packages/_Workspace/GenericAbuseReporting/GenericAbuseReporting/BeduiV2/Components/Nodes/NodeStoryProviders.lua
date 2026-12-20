-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Nodes.NodeStoryProviders
-- Decompile time: 3.86 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local AbuseReportAnalyticsProvider = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext).AbuseReportAnalyticsProvider
local ArTranslationProvider = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation).ArTranslationProvider
local LayoutSlots = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local LoaderContext = require(GenericAbuseReporting.BeduiV2.Loaders.LoaderContext)
local inlineSlots = LayoutSlots.inlineSlots
local LayoutSlotsProvider = LayoutSlots.LayoutSlotsProvider
local OverlaidControlsProvider = LayoutSlots.OverlaidControlsProvider
local LoaderProvider = LoaderContext.LoaderProvider
local u45 = UDim2.new(0, 468, 0, 560)
local u46 = {}
local u47 = {}
local u48 = {}

function u48.sendEvent(...) -- Line: 25
    print("Analytics:", ...)
end

return function(a1)
    -- Line: 37
    -- upvalues: React (val), AbuseReportAnalyticsProvider (val), u48 (val), ArTranslationProvider (val), u47 (val)
    -- upvalues: LoaderProvider (val), u46 (val), LayoutSlotsProvider (val), inlineSlots (val)
    -- upvalues: OverlaidControlsProvider (val), View (val), u45 (val), Foundation (val)
    -- types: a1: table
    local v1, v2 = React.useState(nil)
    local createElement = React.createElement
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {}
    local translations = a1.translations or u47
    v4.translations = translations
    local v5 = {}
    local createElement_3 = React.createElement
    local v6 = {open = true}
    local loaders = a1.loaders or u46
    v6.loaders = loaders
    local v7 = {}
    local createElement_4 = React.createElement
    local v8 = {}
    local createElement_5 = React.createElement
    local v9 = {}
    local createElement_6 = React.createElement
    local v10 = {ClipsDescendants = true, tag = "col"}
    local containerSize = a1.containerSize or u45
    v10.Size = containerSize
    v10.ref = v2
    local v11 = {}
    local v12 = v1
        and React.createElement(
            Foundation.OverlayProvider,
            {gui = v1},
            a1.children
        )
        or nil
    v11.Overlay = v12
    v9.Container = createElement_6(View, v10, v11)
    v8.Orientation = createElement_5(
        OverlaidControlsProvider,
        {value = true},
        v9
    )
    v7.Layout = createElement_4(
        LayoutSlotsProvider,
        {slots = inlineSlots},
        v8
    )
    v5.LoaderCtx = createElement_3(LoaderProvider, v6, v7)
    v3.Translation = createElement_2(ArTranslationProvider, v4, v5)

    return createElement(
        AbuseReportAnalyticsProvider,
        {analytics = u48},
        v3
    )
end