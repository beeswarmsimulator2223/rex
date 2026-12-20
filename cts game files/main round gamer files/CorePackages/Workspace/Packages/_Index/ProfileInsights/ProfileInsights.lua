-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileInsights.ProfileInsights
-- Decompile time: 0.50 ms

local Formatters = require(script.Formatters)
local ProfileInsightsModel = require(script["data-hydration"].ProfileInsightsModel)

return {
    Enums = require(script.Enums),
    Formatters = Formatters,
    ProfileInsightsStore = require(script["data-hydration"].ProfileInsightsStore),
    ProfileInsightsModel = ProfileInsightsModel,
    useSignalProfileInsightsByUserId = require(script.Hooks.useSignalProfileInsightsByUserId),
    ["jest.config"] = script["jest.config"],
    ["data-hydration"] = require(script["data-hydration"]),
}