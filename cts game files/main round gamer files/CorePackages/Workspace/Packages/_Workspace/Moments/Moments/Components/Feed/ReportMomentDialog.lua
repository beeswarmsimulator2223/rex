-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.ReportMomentDialog
-- Decompile time: 8.58 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Dialog = Foundation.Dialog
local RadioGroup = Foundation.RadioGroup
local Text = Foundation.Text
local View = Foundation.View
local useLocalization = Localization.Hooks.useLocalization
local u21 = {
    report = "Feature.Moments.Action.Report",
    cancel = "Feature.Moments.Action.Cancel",
    continue = "Feature.Moments.Action.Continue",
    reportDialogTitle = "Feature.Moments.Title.ReportPost",
    reportReasonBreaksRules = "Feature.Moments.Label.ReportReason.BreaksRules",
    reportReasonIntellectualProperty = "Feature.Moments.Label.ReportReason.IntellectualProperty",
    ipReportCodeLabel = "Feature.ReportAbuse.Label.YourReportCode",
    ipReportSubmittedBody = "Feature.ReportAbuse.Description.IpInfringementReportModal",
    ipReportSubmittedClose = "Feature.ReportAbuse.Action.Close",
    ipReportSubmittedTitle = "Feature.ReportAbuse.Title.SelectInSceneIpReport",
}

return function(a1)
    -- Line: 39
    -- upvalues: useLocalization (val), u21 (val), React (val), Dialog (val), Foundation (val), View (val), Text (val)
    -- upvalues: RadioGroup (val)
    -- types: a1: table
    local v1 = useLocalization(u21)
    local v2, u8 = React.useState(false)
    local u12, u13 = React.useState(false)
    local Safety, Safety_2 = React.useState("Safety")
    local v3, u23 = React.useState("------")
    local useEffect = React.useEffect
    local v4 = {a1.isOpen}

    useEffect(
        function() -- Line: 46; upvalues: a1 (val), Safety_2 (val), u8 (val), u13 (val), u23 (val)
            if a1.isOpen then
                Safety_2("Safety")
                u8(false)
                u13(false)
                u23("------")
            end
        end,
        v4
    )

    local useCallback = React.useCallback
    v4 = {u12, Safety, a1.onClose, a1.onSubmitReport}
    local v5 = useCallback(
        function() -- Line: 55; upvalues: u12 (val), Safety (val), u13 (val), a1 (val), u23 (val), u8 (val)
            if u12 then
                return
            end

            local u1 = Safety
            local u3 = u1 == "IntellectualProperty"

            u13(true)

            if not u3 then
                u13(false)
                a1.onClose()
            end

            task.spawn(function()
                -- Line: 69
                -- upvalues: a1 (upval), u1 (val), u3 (val), u23 (upval), u8 (upval), u13 (upval)
                local v1 = a1.onSubmitReport(u1, u3)

                if u3 then
                    u23(if not v1 then "------" else if v1 == "" then "------" else v1)
                    u8(true)
                    u13(false)
                end
            end)
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v6 = {u12, a1.onClose}
    local v7 = useCallback_2(
        function() -- Line: 83; upvalues: u12 (val), a1 (val)
            if u12 then
                return
            end

            a1.onClose()
        end,
        v6
    )
    local useCallback_3 = React.useCallback
    local v8 = {a1.onClose}
    v4 = useCallback_3(
        function() -- Line: 91; upvalues: u8 (val), a1 (val)
            u8(false)
            a1.onClose()
        end,
        v8
    )

    if v2 then
        return React.createElement(
            Dialog.Root,
            {
                disablePortal = false,
                hasBackdrop = true,
                onClose = v4,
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
                                        Text = v3,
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
                                onActivated = v4,
                            },
                        },
                    }
                ),
            }
        )
    end

    if not a1.isOpen then
        return nil
    end

    local createElement_9 = React.createElement
    local Root_2 = Dialog.Root
    local v9 = {
        disablePortal = false,
        hasBackdrop = true,
        onClose = v7,
        size = Foundation.Enums.DialogSize.Medium,
    }
    local v10 = {
        DialogTitle = React.createElement(
            Dialog.Title,
            {LayoutOrder = 1, text = v1.reportDialogTitle}
        ),
        DialogContent = React.createElement(
            Dialog.Content,
            {LayoutOrder = 2},
            {
                ReportReasons = React.createElement(
                    RadioGroup.Root,
                    {value = Safety, onValueChanged = Safety_2},
                    {
                        BreaksRules = React.createElement(
                            RadioGroup.Item,
                            {value = "Safety", label = v1.reportReasonBreaksRules}
                        ),
                        IntellectualProperty = React.createElement(
                            RadioGroup.Item,
                            {
                                value = "IntellectualProperty",
                                label = v1.reportReasonIntellectualProperty,
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_15 = React.createElement
    local Actions_2 = Dialog.Actions
    local v11 = {LayoutOrder = 3}
    local v12 = {}
    local v13 = {}
    local report = if Safety ~= "IntellectualProperty" then v1.report else v1.continue
    v13.text = report
    v13.variant = Foundation.Enums.ButtonVariant.Emphasis
    v13.onActivated = v5
    v13.isDisabled = u12
    local v14 = {
        text = v1.cancel,
        variant = Foundation.Enums.ButtonVariant.Standard,
        onActivated = v7,
        isDisabled = u12,
    }
    v12[1] = v13
    v12[2] = v14
    v11.actions = v12
    v10.DialogActions = createElement_15(Actions_2, v11)

    return createElement_9(Root_2, v9, v10)
end