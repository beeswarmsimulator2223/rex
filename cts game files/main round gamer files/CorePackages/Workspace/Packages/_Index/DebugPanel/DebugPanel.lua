-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DebugPanel.DebugPanel
-- Decompile time: 1.01 ms

local AnalyticsFeedNoopShim = require(script.AnalyticsFeedNoopShim)

local function NoopComponent() -- Line: 33
    return nil
end

local function u5() -- Line: 37
end

if _G.ENVIRONMENT ~= "PRODUCTION" and script:FindFirstChild("DevOnly") ~= nil then
    local DevOnly = script.DevOnly
    local DebugPanelSectionRegistry = require(DevOnly.DebugPanelSectionRegistry)
    local AnalyticsFeed = require(DevOnly.AnalyticsFeed)

    return {
        ["jest.config"] = script["jest.config"],
        DebugPanel = require(DevOnly.DebugPanel),
        registerSection = DebugPanelSectionRegistry.registerSection,
        registerSections = DebugPanelSectionRegistry.registerSections,
        getRootSignal = DebugPanelSectionRegistry.getRootSignal,
        DebugPanelWindow = require(DevOnly.DebugPanelWindow),
        DebugPanelSection = require(DevOnly.DebugPanelSection),
        AnalyticsFeed = AnalyticsFeed,
    }
end

return {
    ["jest.config"] = script["jest.config"],
    DebugPanel = NoopComponent,
    registerSection = function(a1) -- Line: 38; upvalues: u5 (val)
        return u5
    end,
    registerSections = function(a1) -- Line: 41; upvalues: u5 (val)
        return u5
    end,
    getRootSignal = function() -- Line: 46
        return {title = "root", order = 0, children = {}}
    end,
    DebugPanelWindow = NoopComponent,
    DebugPanelSection = NoopComponent,
    AnalyticsFeed = AnalyticsFeedNoopShim,
}