-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.IpReportConfirmationDialog
-- Decompile time: 2.37 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Dialog = Foundation.Dialog
local Text = Foundation.Text
local View = Foundation.View
local useLocalization = Localization.Hooks.useLocalization
local u20 = {
    ipReportCodeLabel = "Feature.ReportAbuse.Label.YourReportCode",
    ipReportSubmittedBody = "Feature.ReportAbuse.Description.IpInfringementReportModal",
    ipReportSubmittedClose = "Feature.ReportAbuse.Action.Close",
    ipReportSubmittedTitle = "Feature.ReportAbuse.Title.SelectInSceneIpReport",
}

return function(a1)
    -- Line: 33
    -- upvalues: useLocalization (val), u20 (val), React (val), Dialog (val), Foundation (val), View (val), Text (val)
    -- types: a1: table
    local v1 = useLocalization(u20)
    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            onClose = a1.onClose,
            size = Foundation.Enums.DialogSize.Medium,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.ipReportSubmittedTitle}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    ReportCodeContent = React.createElement(
                        View,
                        {tag = "col align-x-center gap-small size-full-0 auto-y"},
                        {
                            ReportCodeLabel = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-title-medium text-align-x-center content-default",
                                    LayoutOrder = 1,
                                    Text = v1.ipReportCodeLabel,
                                }
                            ),
                            ReportCode = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-heading-medium text-align-x-center content-emphasis",
                                    LayoutOrder = 2,
                                    Text = a1.reportCode,
                                }
                            ),
                            ReportSubmittedBody = React.createElement(
                                Text,
                                {
                                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
                                    RichText = true,
                                    LayoutOrder = 3,
                                    Text = v1.ipReportSubmittedBody,
                                }
                            ),
                        }
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v1.ipReportSubmittedClose,
                            variant = Foundation.Enums.ButtonVariant.Emphasis,
                            onActivated = a1.onClose,
                        },
                    },
                }
            ),
        }
    )
end