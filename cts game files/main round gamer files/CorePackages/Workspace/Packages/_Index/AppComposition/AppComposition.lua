-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppComposition.AppComposition
-- Decompile time: 1.85 ms

local Parent = script.Parent
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local CompositionTags = require(script.CompositionTags)
local useCompositionLayout = require(script.useCompositionLayout)
local CompositionConfig = if not FFlagEnableSplitPane then nil else require(script.CompositionConfig)
local resolveBreakpoint = if not FFlagEnableSplitPane then nil else require(script.resolveBreakpoint)
local setupCompositionStyleRules = require(script.setupCompositionStyleRules)
local CompositionStyleSheet = require(script.CompositionStyleSheet)

require(script.AppCompositionTypes)

local AppCompositionEnums = require(script.AppCompositionEnums)

return {
    CompositionTags = CompositionTags,
    useCompositionLayout = useCompositionLayout,
    resolveBreakpoint = resolveBreakpoint,
    getRegionOverrides = if not FFlagEnableSplitPane then nil else CompositionConfig.getRegionOverrides,
    RegionName = if not FFlagEnableSplitPane then nil else AppCompositionEnums.RegionName,
    CompositionStyleSheet = CompositionStyleSheet,
    setupCompositionStyleRules = setupCompositionStyleRules,
    ["jest.config"] = script["jest.config"],
}