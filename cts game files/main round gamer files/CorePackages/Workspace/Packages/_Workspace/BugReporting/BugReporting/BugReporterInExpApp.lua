-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.BugReporterInExpApp
-- Decompile time: 2.34 ms

local Parent = script:FindFirstAncestor("BugReporting").Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusRoot = FocusNavigationUtils.FocusRoot
local BugReporterInExpContainer = require(script.Parent.BugReporterInExpContainer)
local BugReporterInExpResultModal = require(script.Parent.BugReporterInExpResultModal)
local GetInExpBugReportStore = require(script.Parent.Stores.GetInExpBugReportStore)

return function()
    -- Line: 18
    -- upvalues: GetInExpBugReportStore (val), React (val), BugReporterInExpContainer (val)
    -- upvalues: BugReporterInExpResultModal (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    local v1 = GetInExpBugReportStore(false)
    local v2 = v1.useReportId()
    local v3 = v1.useResult()
    local v4 = nil

    if v2 ~= nil then
        v4 = React.createElement(
            BugReporterInExpContainer,
            {
                key = tostring(v2),
                onClose = v1.close,
                onReportComplete = v1.showResult,
            }
        )
    elseif v3 ~= nil then
        v4 = React.createElement(
            BugReporterInExpResultModal,
            {succeeded = v3 == "succeeded", onClose = v1.dismissResult}
        )
    end

    if v4 == nil then
        return nil
    end

    return React.createElement(
        FocusRoot,
        {
            isIsolated = true,
            isAutoFocusRoot = true,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
        },
        {Content = v4}
    )
end