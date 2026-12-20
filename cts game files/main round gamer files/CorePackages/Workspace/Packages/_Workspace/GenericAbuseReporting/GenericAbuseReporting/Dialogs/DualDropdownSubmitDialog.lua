-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Dialogs.DualDropdownSubmitDialog
-- Decompile time: 20.82 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UIBlox = require(Parent.UIBlox)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useLocalizedStrings = require(GenericAbuseReporting.LocalizationKeys.useLocalizedStrings)
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector
local View = Foundation.View
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local createNextOrder = require(Parent.ReactUtils).createNextOrder
local ButtonList = require(GenericAbuseReporting.Common.ButtonList)
local CommentTextField = require(GenericAbuseReporting.Common.CommentTextField)

require(GenericAbuseReporting.Common.ReasonDropdown)

local ScrollViewGradient = require(GenericAbuseReporting.Common.ScrollViewGradient)
local SideModal = require(GenericAbuseReporting.Common.SideModal)
local SideModalDropdownButton = require(GenericAbuseReporting.Common.SideModalDropdownButton)

local function getContentRightPadding(a1, a2) -- Line: 43; types: a1: userdata, a2: userdata
    if a2.Y < a1.Y then
        return 16
    end

    return 1
end

return function(a1)
    -- Line: 47
    -- upvalues: useTokens (val), useLayerCollector (val), React (val), useLocalizedStrings (val), useLocalization (val)
    -- upvalues: createNextOrder (val), View (val), SideModal (val), ScrollViewGradient (val), Text (val)
    -- upvalues: SideModalDropdownButton (val), CommentTextField (val), ButtonList (val)
    -- types: a1: table
    local createElement_21, createElement_22, createElement_23, createElement_24, createElement_26, reportProblems,
        submitDialogProblemSubheading, v1
    local v2 = useTokens()
    local absoluteSize = useLayerCollector().absoluteSize
    local v3, u10 = React.useState(false)
    local v4, u15 = React.useState(false)
    local u19, u20 = React.useState("")
    local v5, u25 = React.useState("")
    local v6, v7 = React.useState("")
    local u34, u35 = React.useState("")
    local v8, u40 = React.useState("")
    local u44, u45 = React.useState(false)
    local v9, u50 = React.useState(false)
    local v10, u55 = React.useState(false)
    local u59, v11 = React.useState("")
    local u64 = React.useRef(nil)
    local v12, u69 = React.useState(Vector2.zero)
    local v13, u74 = React.useState(Vector2.zero)
    local v14 = useLocalizedStrings()
    local v15 = useLocalization({
        submitDialogProblemSubheading = "Feature.ReportAbuse.Label.WhatWasWrong",
        submitDialogSurfaceSubheading = "Feature.ReportAbuse.Label.WhereDidItHappen",
        selectOnePrompt = "Feature.ReportAbuse.Label.PleaseSelectOne",
        submitDialogCommentSubheading = "Feature.ReportAbuse.Label.TellUsWhatHappenedNoOptional",
        submitDialogTextBoxPlaceholder = "Feature.SettingsHub.Label.ReportComment",
        submitDialogOptional = "Feature.ReportAbuse.Label.Optional",
        chooseOne = "Feature.ReportAbuse.Label.ChooseOne",
    })
    local v16 = createNextOrder()
    local useLayoutEffect = React.useLayoutEffect
    local v17 = {u64.current, absoluteSize}

    useLayoutEffect(
        function() -- Line: 80; upvalues: u64 (val), u69 (val), u74 (val)
            if not u64.current then
                u69(Vector2.zero)
                u74(Vector2.zero)

                return function() -- Line: 106
                end
            end

            local ScrollingFrame = u64.current:FindFirstChildWhichIsA("ScrollingFrame")

            if not ScrollingFrame then
                return function() -- Line: 106
                end
            end

            u69(ScrollingFrame.AbsoluteCanvasSize)
            u74(ScrollingFrame.AbsoluteWindowSize)

            local u21 = (ScrollingFrame:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(function()
                -- Line: 89
                -- upvalues: u69 (upval), ScrollingFrame (val)
                u69(ScrollingFrame.AbsoluteCanvasSize)
            end)
            local u29 = (ScrollingFrame:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
                -- Line: 94
                -- upvalues: u74 (upval), ScrollingFrame (val)
                u74(ScrollingFrame.AbsoluteWindowSize)
            end)

            return function() -- Line: 97; upvalues: u21 (val), u29 (val)
                u21:Disconnect()
                u29:Disconnect()
            end
        end,
        v17
    )

    local useCallback = React.useCallback
    v17 = {a1.onSubmit, u19, u34, u59}
    local v18 = useCallback(
        function() -- Line: 109; upvalues: a1 (val), u19 (val), u34 (val), u59 (val)
            a1.onSubmit(u19, u34, u59)
        end,
        v17
    )
    local v19 = {u19, u34, u10, u15}
    local v20 = React.useCallback(
        function() -- Line: 113; upvalues: u19 (val), u34 (val), u10 (val), u15 (val)
            if u19 ~= "" and u34 ~= "" then
                return true
            end

            if u19 == "" then
                u10(true)
            end

            if u34 == "" then
                u15(true)
            end

            return false
        end,
        v19
    )
    local v21 = {u45, u50}
    v17 = React.useCallback(
        function() -- Line: 127; upvalues: u45 (val), u50 (val)
            u45(false)
            u50(false)
        end,
        v21
    )
    local createElement = React.createElement
    local v22 = {}
    local createElement_2 = React.createElement
    local v23 = {screenSize = absoluteSize}
    v23.buttonProps = {text = v14.formSubmit, onActivated = v18, validateState = v20}
    v23.footerContent = a1.footerContent
    v23.onAbandon = a1.onAbandon
    v23.title = v14.formTitle
    v23.width = math.min(400, absoluteSize.X - 50)
    v23.height = math.min(500, absoluteSize.Y - 50)
    local v24 = {}
    local createElement_3 = React.createElement
    local v25 = {gradientHeight = 40, Size = UDim2.new(1, 0, 1, 0), ref = u64}
    local v26 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                Padding = UDim.new(0, 30),
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    v26.Padding = React.createElement(
        "UIPadding",
        {
            PaddingBottom = UDim.new(0, 10),
            PaddingLeft = UDim.new(0, 1),
            PaddingRight = UDim.new(0, if not (v13.Y < v12.Y) then 1 else 16),
        }
    )
    local createElement_6 = React.createElement
    local v27 = {ZIndex = 3, tag = "size-full-0 auto-y col align-x-left", LayoutOrder = v16()}
    local v28 = {
        ProblemHeading = React.createElement(
            Text,
            {
                tag = "auto-xy padding-bottom-medium",
                Text = "1. " .. v15.submitDialogProblemSubheading,
                fontStyle = v2.Typography.TitleLarge,
                textStyle = v2.Color.Content.Emphasis,
                LayoutOrder = v16(),
            }
        ),
    }
    local createElement_8 = React.createElement
    local v29 = {tag = "col align-x-left", Size = UDim2.new(1, 0, 0, 48), LayoutOrder = v16()}
    local v30 = {}
    local createElement_9 = React.createElement
    local v31 = {
        setDropdownError = u10,
        onActivated = function() -- Line: 185; upvalues: u45 (val), u55 (val)
            u45(true)
            u55(false)
        end,
        title = v15.submitDialogProblemSubheading,
    }
    v31.text = not (v5 == "") and v5 or v15.chooseOne
    v31.isDropdownError = v3
    v30.ProblemDropdown = createElement_9(SideModalDropdownButton, v31)
    local createElement_10 = React.createElement
    v31 = {
        TextWrapped = true,
        tag = "auto-xy padding-top-xxsmall",
        Text = v3 and v15.selectOnePrompt or v6,
        TextXAlignment = Enum.TextXAlignment.Left,
        fontStyle = v2.Typography.BodySmall,
    }
    local Alert = v3 and v2.Color.System.Alert or v2.Color.Content.Muted
    v31.textStyle = Alert
    v31.LayoutOrder = v16()
    v30.ProblemSubtext = createElement_10(Text, v31)
    v28.ProblemDropdownPosition = createElement_8(View, v29, v30)
    v26.ReportProblemFrame = createElement_6(View, v27, v28)
    local createElement_11 = React.createElement
    v27 = {tag = "size-full-0 auto-y col align-x-left", LayoutOrder = v16()}
    v28 = {
        SurfaceHeading = React.createElement(
            Text,
            {
                tag = "auto-xy padding-bottom-medium",
                Text = "2. " .. v15.submitDialogSurfaceSubheading,
                fontStyle = v2.Typography.TitleLarge,
                textStyle = v2.Color.Content.Emphasis,
                LayoutOrder = v16(),
            }
        ),
    }
    local createElement_13 = React.createElement
    v29 = {tag = "col align-x-left", Size = UDim2.new(1, 0, 0, 48), LayoutOrder = v16()}
    v30 = {}
    local createElement_14 = React.createElement
    v31 = {
        setDropdownError = u15,
        onActivated = function() -- Line: 224; upvalues: u50 (val), u55 (val)
            u50(true)
            u55(false)
        end,
        title = v15.submitDialogSurfaceSubheading,
    }
    v31.text = not (u34 == "") and v8 or v15.chooseOne
    v31.isDropdownError = v4
    v30.SurfaceDropdown = createElement_14(SideModalDropdownButton, v31)
    v30.SurfaceSubtext = React.createElement(
        Text,
        {
            TextWrapped = true,
            tag = "auto-xy padding-top-xxsmall",
            Text = v4 and v15.selectOnePrompt or "",
            TextXAlignment = Enum.TextXAlignment.Left,
            fontStyle = v2.Typography.BodySmall,
            textStyle = v2.Color.System.Alert,
            LayoutOrder = v16(),
        }
    )
    v28.SurfaceDropdownPosition = createElement_13(View, v29, v30)
    v26.ReportSurfaceFrame = createElement_11(View, v27, v28)
    local createElement_16 = React.createElement
    v27 = {tag = "size-full-0 auto-y col align-x-left", LayoutOrder = v16()}
    v28 = {
        CommentHeading = React.createElement(
            Text,
            {
                tag = "auto-xy padding-bottom-medium",
                Text = "3. " .. v15.submitDialogCommentSubheading,
                fontStyle = v2.Typography.TitleLarge,
                textStyle = v2.Color.Content.Emphasis,
                LayoutOrder = v16(),
            }
        ),
    }
    local createElement_18 = React.createElement
    v29 = {
        tag = "size-full-0 auto-y col align-x-left stroke-thick stroke-default radius-medium",
        LayoutOrder = v16(),
    }
    v30 = {}
    local createElement_19 = React.createElement
    v31 = {
        text = u59,
        backgroundColor3 = v2.Color.Surface.Surface_100.Color3,
        placeholderText = v15.submitDialogTextBoxPlaceholder,
        onUpdate = v11,
        layoutOrder = v16(),
    }
    v30.CommentTextField = createElement_19(CommentTextField, v31)
    v28.CommentTextContainer = createElement_18(View, v29, v30)
    local createElement_20 = React.createElement
    v29 = {
        TextWrapped = true,
        tag = "auto-xy padding-top-xxsmall",
        Text = v15.submitDialogOptional,
        TextXAlignment = Enum.TextXAlignment.Left,
        fontStyle = v2.Typography.CaptionSmall,
        LayoutOrder = v16(),
    }
    v28.CommentSubtext = createElement_20(Text, v29)
    v26.ReportCommentFrame = createElement_16(View, v27, v28)
    v24.SubmitReportFrame = createElement_3(ScrollViewGradient, v25, v26)
    v22.ReportFlowModal = createElement_2(SideModal, v23, v24)

    if u44 then
        createElement_21 = React.createElement
        v24 = {}
        createElement_22 = React.createElement
        v26 = {}
        createElement_23 = React.createElement
        v27 = {screenSize = absoluteSize}
        submitDialogProblemSubheading = if not u44 then
            v15.submitDialogSurfaceSubheading
        else
            v15.submitDialogProblemSubheading
        v27.title = submitDialogProblemSubheading
        v27.width = math.min(400, absoluteSize.X - 50) - 50
        v27.height = math.min(500, absoluteSize.Y - 50) - 50
        v27.onAbandon = v17
        v27.closeWithAnimation = v10
        v28 = {}
        createElement_24 = React.createElement
        v29 = {gradientHeight = 48, Size = UDim2.new(1, 0, 1, 0)}
        v30 = {
            Padding = React.createElement(
                "UIPadding",
                {PaddingRight = UDim.new(0, 16)}
            ),
        }
        createElement_26 = React.createElement
        v31 = {}
        reportProblems = if not u44 then a1.reportSurfaces else a1.reportProblems
        v31.options = reportProblems

        function v31.onSelected(a1, a2)
            -- Line: 304
            -- upvalues: u44 (val), u20 (val), u25 (val), u10 (val), u55 (val), u35 (val), u40 (val), u15 (val)
            -- types: a1: string, a2: string
            if u44 then
                u20(a1)
                u25(a2)
                u10(false)
                u55(true)

                return
            end

            u35(a1)
            u40(a2)
            u15(false)
            u55(true)
        end

        v31.setDescription = if not u44 then nil else v7
        v31.defaultValue = if not u44 then u34 else u19
        v30.ButtonList = createElement_26(ButtonList, v31)
        v28.ScrollView = createElement_24(ScrollViewGradient, v29, v30)
        v26.DropdownSideModal = createElement_23(SideModal, v27, v28)
        v24.DropdownSideModalContainer = createElement_22(
            View,
            {tag = "size-full"},
            v26
        )
        v1 = createElement_21(
            View,
            {tag = "size-full"},
            v24
        )
    elseif not v9 then
        v1 = nil
    else
        createElement_21 = React.createElement
        v24 = {}
        createElement_22 = React.createElement
        v26 = {}
        createElement_23 = React.createElement
        v27 = {screenSize = absoluteSize}
        submitDialogProblemSubheading = if not u44 then
            v15.submitDialogSurfaceSubheading
        else
            v15.submitDialogProblemSubheading
        v27.title = submitDialogProblemSubheading
        v27.width = math.min(400, absoluteSize.X - 50) - 50
        v27.height = math.min(500, absoluteSize.Y - 50) - 50
        v27.onAbandon = v17
        v27.closeWithAnimation = v10
        v28 = {}
        createElement_24 = React.createElement
        v29 = {gradientHeight = 48, Size = UDim2.new(1, 0, 1, 0)}
        v30 = {
            Padding = React.createElement(
                "UIPadding",
                {PaddingRight = UDim.new(0, 16)}
            ),
        }
        createElement_26 = React.createElement
        v31 = {}
        reportProblems = if not u44 then a1.reportSurfaces else a1.reportProblems
        v31.options = reportProblems

        function v31.onSelected(a1, a2)
            -- Line: 304
            -- upvalues: u44 (val), u20 (val), u25 (val), u10 (val), u55 (val), u35 (val), u40 (val), u15 (val)
            -- types: a1: string, a2: string
            if u44 then
                u20(a1)
                u25(a2)
                u10(false)
                u55(true)

                return
            end

            u35(a1)
            u40(a2)
            u15(false)
            u55(true)
        end

        v31.setDescription = if not u44 then nil else v7
        v31.defaultValue = if not u44 then u34 else u19
        v30.ButtonList = createElement_26(ButtonList, v31)
        v28.ScrollView = createElement_24(ScrollViewGradient, v29, v30)
        v26.DropdownSideModal = createElement_23(SideModal, v27, v28)
        v24.DropdownSideModalContainer = createElement_22(
            View,
            {tag = "size-full"},
            v26
        )
        v1 = createElement_21(
            View,
            {tag = "size-full"},
            v24
        )
    end

    v22.DropdownSideModalBackground = v1

    return createElement(
        View,
        {tag = "size-full auto-xy"},
        v22
    )
end