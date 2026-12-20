-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DynamicReportV2InExp.DynamicReportV2InExpError
-- Decompile time: 1.20 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local Empty = Foundation.Empty
local View = Foundation.View

return React.memo(function() -- Line: 14; upvalues: useLocalization (val), React (val), View (val), Empty (val)
    return React.createElement(
        View,
        {tag = "align-x-center align-y-center size-full"},
        {
            Empty = React.createElement(
                Empty,
                {
                    icon = {name = "icons/status/oof_xlarge", size = "XLarge"},
                    text = (useLocalization({errorText = "Feature.AbuseReportDialog.Label.GeneralError"})).errorText,
                }
            ),
        }
    )
end)