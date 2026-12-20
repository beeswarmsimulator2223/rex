-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DynamicReportV2.DynamicReportV2Error
-- Decompile time: 2.33 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local Empty = Foundation.Empty
local Sheet = Foundation.Sheet
local View = Foundation.View

return React.memo(function()
    -- Line: 12
    -- upvalues: useLocalization (val), React (val), Sheet (val), View (val), Empty (val)
    return React.createElement(
        React.Fragment,
        nil,
        {
            Content = React.createElement(
                Sheet.Content,
                {},
                {
                    Center = React.createElement(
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
                    ),
                }
            ),
        }
    )
end)