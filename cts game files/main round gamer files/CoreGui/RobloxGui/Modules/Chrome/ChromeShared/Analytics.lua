-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Analytics
-- Decompile time: 1.07 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local ViewportUtil = require(ChromeShared.Service.ViewportUtil)
local useObservableValue = require(ChromeShared.Hooks.useObservableValue)
local ChromeAnalytics = require(script.ChromeAnalytics)
local React = require(CorePackages.Packages.React)
local u32 = (require(CorePackages.Workspace.Packages.SharedFlags)).GetFFlagUnibarLuaOcclusionMetrics()
local OcclusionMetricsManager = require(script.OcclusionMetricsManager)

return function(a1)
    -- Line: 14
    -- upvalues: ChromeAnalytics (val), useObservableValue (val), ViewportUtil (val), u32 (val), React (val)
    -- upvalues: OcclusionMetricsManager (val)
    ChromeAnalytics.default:setScreenSize((useObservableValue(ViewportUtil.screenSize)))

    if u32 then
        return React.createElement(OcclusionMetricsManager)
    end

    return nil
end