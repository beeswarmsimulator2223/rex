-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DualDropdownReport.DualDropdownReportV2
-- Decompile time: 22.44 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Dash = require(Parent.Dash)
local DsaIllegalContentReporting = require(Parent.DsaIllegalContentReporting)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local GenericReportLink = DsaIllegalContentReporting.GenericReportLink
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local InputLabel = Foundation.InputLabel
local InputSize = Foundation.Enums.InputSize
local isShowGenericIllegalContentReportingLink = DsaIllegalContentReporting.isShowGenericIllegalContentReportingLink
local OptionSelectorGroup = Foundation.OptionSelectorGroup
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local TextArea = Foundation.TextArea
local useLocalization = Localization.Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local SideModalDropdownButton = require(GenericAbuseReporting.Common.SideModalDropdownButton)

return React.memo(function(a1)
    -- Line: 46
    -- upvalues: useTokens (val), React (val), useLocalization (val), Dash (val), Sheet (val), View (val)
    -- upvalues: IconButton (val), ButtonVariant (val), IconName (val), Text (val), InputLabel (val), InputSize (val)
    -- upvalues: SideModalDropdownButton (val), TextArea (val), Button (val)
    -- upvalues: isShowGenericIllegalContentReportingLink (val), GenericReportLink (val), OptionSelectorGroup (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3, u7 = React.useState(true)
    local None, None_2 = React.useState("None")
    local u22, u23 = React.useState(a1.preselected and a1.preselected.problem or nil)
    local u35, u36 = React.useState(a1.preselected and a1.preselected.surface or nil)
    local u40, u41 = React.useState("")
    local None_4, None_3 = React.useState("None")
    local v4 = useLocalization({
        problemHeading = "Feature.ReportAbuse.Label.WhatWasWrong",
        surfaceHeading = "Feature.ReportAbuse.Label.WhereDidItHappen",
        selectOnePrompt = "Feature.ReportAbuse.Label.PleaseSelectOne",
        commentHeading = "Feature.ReportAbuse.Label.TellUsWhatHappenedNoOptional",
        textAreaPlaceholder = "Feature.SettingsHub.Label.ReportComment",
        submitButton = "Feature.ReportAbuse.Label.Report",
        continueButton = "Feature.ReportAbuse.Action.Continue",
        titleIpInfringement = "Feature.ReportAbuse.Title.SelectInSceneContinueYourReport",
    })
    local v5 = React.useCallback(
        function(a1) -- Line: 67; upvalues: u41 (val)
            u41(a1)
        end,
        {}
    )
    local v6 = React.useCallback(
        function() -- Line: 71; upvalues: None_2 (val)
            None_2("Problem")
        end,
        {}
    )
    local v7 = React.useCallback(
        function() -- Line: 75; upvalues: None_2 (val)
            None_2("Surface")
        end,
        {}
    )
    local useCallback_4 = React.useCallback
    local v8 = {a1.onClose}
    local u80 = useCallback_4(
        function() -- Line: 79; upvalues: u7 (val), a1 (val)
            u7(false)
            task.wait(0.3)
            a1.onClose()
        end,
        v8
    )
    local u85 = React.useCallback(
        function() -- Line: 85; upvalues: None_2 (val)
            None_2("None")
        end,
        {}
    )
    local useCallback_6 = React.useCallback
    local v9 = {None, a1.problems, a1.surfaces, u85}
    v8 = useCallback_6(
        function(a1_2)
            -- Line: 89
            -- upvalues: None (val), Dash (upval), a1 (val), u23 (val), u36 (val), u85 (val)
            -- types: a1_2: string
            if None ~= "Problem" then
                u36(
                    (Dash.find(
                        a1.surfaces,
                        function(a1) -- Line: 96; upvalues: a1_2 (val); types: a1: table
                            return a1.value == a1_2
                        end
                    ))
                )
            else
                u23(
                    (Dash.find(
                        a1.problems,
                        function(a1) -- Line: 91; upvalues: a1_2 (val); types: a1: table
                            return a1.value == a1_2
                        end
                    ))
                )
            end

            u85()
        end,
        v9
    )
    local u106 = u22

    if u106 then
        u106 = u22.value == "ip infringement"
    end

    local useCallback_7 = React.useCallback
    local v10 = {u22, u35, u40, u80, a1.onSubmit, u106}
    v9 = useCallback_7(
        function()
            -- Line: 106
            -- upvalues: u22 (val), u35 (val), None_3 (val), u106 (val), u80 (val), a1 (val), u40 (val)
            local value = if u22 == nil then "" else u22.value
            local value_2 = if u35 == nil then "" else u35.value

            if value == "" and value_2 == "" then
                None_3("Both")
                return
            end

            if value == "" then
                None_3("Problem")
                return
            end

            if value_2 == "" and not u106 then
                None_3("Surface")
                return
            end

            None_3("None")
            u80()
            a1.onSubmit(value, value_2, u40)
        end,
        v10
    )
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v11 = {}
    local createElement_2 = React.createElement
    local Root = Sheet.Root
    local v12 = {}
    local createElement_3 = React.createElement
    local Header = Sheet.Header
    local createElement_4 = React.createElement
    local v13 = {
        Icon = React.createElement(
            IconButton,
            {
                LayoutOrder = 1,
                variant = ButtonVariant.Utility,
                icon = IconName.X,
                onActivated = u80,
            }
        ),
    }
    local createElement_6 = React.createElement
    local v14 = {RichText = true, tag = "auto-xy text-wrap text-heading-small text-align-x-left", LayoutOrder = 2}
    local titleIpInfringement = if not u106 then a1.title else v4.titleIpInfringement
    v14.Text = titleIpInfringement
    v13.Title = createElement_6(Text, v14)
    v12.Header = createElement_3(
        Header,
        {hasCloseAffordance = false},
        createElement_4(
            View,
            {tag = "size-full-0 auto-y row gap-medium align-y-center"},
            v13
        )
    )
    local createElement_7 = React.createElement
    local Content = Sheet.Content
    local v15 = {}
    local createElement_8 = React.createElement
    local v16 = {
        ProblemHeading = React.createElement(
            InputLabel,
            {LayoutOrder = 1, Text = v4.problemHeading, size = InputSize.Small}
        ),
    }
    local createElement_10 = React.createElement
    local v17 = {layoutOrder = 2}
    local label = u22 and u22.label or v4.chooseOne
    v17.text = label
    v17.onActivated = v6
    local v18 = true

    if None_4 ~= "Problem" then
        v18 = None_4 == "Both"
    end

    v17.isDropdownError = v18
    v16.ProblemDropdownButton = createElement_10(SideModalDropdownButton, v17)
    local createElement_11 = React.createElement
    v17 = {
        RichText = true,
        tag = "auto-xy text-wrap text-align-x-left text-body-small",
        LayoutOrder = 3,
        Text = if None_4 == "Problem" then
            v4.selectOnePrompt or ""
        else
            not (None_4 ~= "Both") and v4.selectOnePrompt or "",
        textStyle = v2.Color.System.Alert,
    }
    v16.ProblemSubtext = createElement_11(Text, v17)
    v15.ProblemFrame = createElement_8(
        View,
        {tag = "size-full-0 auto-y col gap-small", LayoutOrder = 1},
        v16
    )

    if not u106 then
        local createElement_12 = React.createElement
        v16 = {
            SurfaceHeading = React.createElement(
                InputLabel,
                {LayoutOrder = 1, Text = v4.surfaceHeading, size = InputSize.Small}
            ),
        }
        local createElement_14 = React.createElement
        v17 = {layoutOrder = 2}
        local label_2 = u35 and u35.label or v4.chooseOne
        v17.text = label_2
        v17.onActivated = v7
        v18 = true

        if None_4 ~= "Surface" then
            v18 = None_4 == "Both"
        end

        v17.isDropdownError = v18
        v16.SurfaceDropdownButton = createElement_14(SideModalDropdownButton, v17)
        v16.SurfaceSubtext = React.createElement(
            Text,
            {
                RichText = true,
                tag = "auto-xy text-wrap text-align-x-left text-body-small",
                LayoutOrder = 3,
                Text = if None_4 == "Surface" then
                    v4.selectOnePrompt or ""
                else
                    not (None_4 ~= "Both") and v4.selectOnePrompt or "",
                textStyle = v2.Color.System.Alert,
            }
        )
        v1 = createElement_12(
            View,
            {tag = "size-full-0 auto-y col gap-small", LayoutOrder = 2},
            v16
        )
    else
        v1 = nil
    end

    v15.ProblemSurface = v1
    v15.TextArea = if not u106 then
        React.createElement(
            TextArea,
            {
                isRequired = false,
                LayoutOrder = 3,
                label = v4.commentHeading,
                text = u40,
                placeholder = v4.textAreaPlaceholder,
                onChanged = v5,
                width = UDim.new(1, 0),
            }
        )
    else
        nil
    v12.Content = createElement_7(Content, nil, v15)
    local createElement_17 = React.createElement
    local Actions = Sheet.Actions
    v15 = {}
    local createElement_18 = React.createElement
    v16 = {}
    local createElement_19 = React.createElement
    v17 = {LayoutOrder = 0}
    local continueButton = if not u106 then v4.submitButton else v4.continueButton
    v17.text = continueButton
    v17.onActivated = v9
    v17.variant = ButtonVariant.Emphasis
    v17.width = UDim.new(1, 0)
    v16.SubmitButton = createElement_19(Button, v17)
    v16.GenericReportLink = if not isShowGenericIllegalContentReportingLink() then
        nil
    else
        React.createElement(
            GenericReportLink,
            {}
        )
    v15.ActionsFrame = createElement_18(
        View,
        {tag = "size-full-0 auto-xy col gap-small"},
        v16
    )
    v12.Actions = createElement_17(Actions, nil, v15)
    v11.MainSheet = createElement_2(
        Root,
        {isOpen = v3, onClose = u80},
        v12
    )
    local createElement_20 = React.createElement
    local Root_2 = Sheet.Root
    local v19 = {isOpen = None ~= "None", onClose = u85}
    v12 = {}
    local createElement_21 = React.createElement
    local Header_2 = Sheet.Header
    local createElement_22 = React.createElement
    v13 = {
        Icon = React.createElement(
            IconButton,
            {
                LayoutOrder = 1,
                variant = ButtonVariant.Utility,
                icon = IconName.ChevronLargeLeft,
                onActivated = u85,
            }
        ),
    }
    local createElement_24 = React.createElement
    v14 = {
        RichText = true,
        tag = "auto-xy text-align-x-left text-wrap text-heading-small text-align-x-left",
        LayoutOrder = 2,
    }
    local problemHeading = not (None ~= "Problem") and v4.problemHeading or v4.surfaceHeading
    v14.Text = problemHeading
    v13.Title = createElement_24(Text, v14)
    v12.Header = createElement_21(
        Header_2,
        {hasCloseAffordance = false},
        createElement_22(
            View,
            {tag = "auto-xy row gap-medium align-y-center"},
            v13
        )
    )
    local createElement_25 = React.createElement
    local Content_2 = Sheet.Content
    v15 = {
        Padding = React.createElement(
            View,
            {tag = "padding-top-xxsmall", LayoutOrder = 1}
        ),
    }
    v15.OptionsList = React.createElement(
        OptionSelectorGroup.Root,
        {
            LayoutOrder = 2,
            value = if None ~= "Problem" then
                if None ~= "Surface" then "" else if u35 == nil then "" else u35.value
            else
                if u22 == nil then
                    if None ~= "Surface" then "" else if u35 == nil then "" else u35.value
                else
                    u22.value,
            onValueChanged = v8,
        },
        Dash.map(
            a1[if None ~= "Problem" then "surfaces" else "problems"],
            function(a1)
                -- Line: 279
                -- upvalues: React (upval), OptionSelectorGroup (upval), InputSize (upval)
                -- types: a1: table
                return React.createElement(
                    OptionSelectorGroup.Item,
                    {
                        key = a1.value,
                        value = a1.value,
                        label = a1.label,
                        description = a1.description,
                        size = InputSize.Small,
                    }
                )
            end
        )
    )
    v12.Content = createElement_25(Content_2, nil, v15)
    v11.OptionSheet = createElement_20(Root_2, v19, v12)

    return createElement(Fragment, nil, v11)
end)