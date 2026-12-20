-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias.Analytics
-- Decompile time: 1.35 ms

local Parent = script.Parent
local SetAliasAnalyticsContext = require(script.SetAliasAnalyticsContext)
local Context = require(Parent.dependencies).SocialLibraries.Context

return {
    AnalyticsService = require(script.AnalyticsService),
    Context = SetAliasAnalyticsContext,
    connect = Context.getConnect(SetAliasAnalyticsContext),
    EventNames = require(script.Enums.EventNames),
    EntryPoints = require(script.Enums.EntryPoints),
    setupFireAnalyticsEvents = require(script.setupFireAnalyticsEvents),
    useAnalytics = require(script.useAnalytics),
}