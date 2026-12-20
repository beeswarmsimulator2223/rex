-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.ReportAnything.Components.ScreenshotFlowStepHandlerContainer
-- Decompile time: 1.74 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ScreenshotFlowStepHandler = require(script.Parent.ScreenshotFlowStepHandler)
local v1 = React.PureComponent:extend("ScreenshotFlowStepHandlerContainer")
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum

function v1.render(a1)
    -- Line: 16
    -- upvalues: React (val), CoreScriptsRootProvider (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: ScreenshotFlowStepHandler (val)
    return React.createElement(
        CoreScriptsRootProvider,
        {},
        {
            FocusNavigationCoreScriptsWrapper = React.createElement(
                FocusRoot,
                {
                    isIsolated = true,
                    isAutoFocusRoot = true,
                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                },
                {
                    ScreenshotFlowStepHandlerContainer = React.createElement(ScreenshotFlowStepHandler, a1.props),
                }
            ),
        }
    )
end

return v1