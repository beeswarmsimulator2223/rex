-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Analytics
-- Decompile time: 0.53 ms

local Parent = script.Parent
local Context = require(Parent.dependencies).SocialLibraries.Context
local DiscoverabilityModalAnalyticsContext = require(script.DiscoverabilityModalAnalyticsContext)

return {
    setupFireAnalyticsEvents = require(script.setupFireAnalyticsEvents),
    Context = DiscoverabilityModalAnalyticsContext,
    connect = Context.getConnect(DiscoverabilityModalAnalyticsContext),
    EventNames = require(script.Enums.EventNames),
    useAnalytics = require(script.useAnalytics),
    EntryPoints = require(script.Enums.EntryPoints),
    AnalyticsService = require(script.AnalyticsService),
}