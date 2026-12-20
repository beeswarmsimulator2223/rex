-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Dialogs.SimpleSubmitDialog
-- Decompile time: 31.10 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local DsaIllegalContentReporting = require(Parent.DsaIllegalContentReporting)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local SharedFlags = require(Parent.SharedFlags)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useLocalizedStrings = require(GenericAbuseReporting.LocalizationKeys.useLocalizedStrings)
local CommentTextField = require(GenericAbuseReporting.Common.CommentTextField)
local Frame = require(GenericAbuseReporting.Common.Frame)
local UIListLayout = require(GenericAbuseReporting.Common.UIListLayout)
local ReasonDropdown = require(GenericAbuseReporting.Common.ReasonDropdown)
local MODAL_POSITION_OFFSET = require(GenericAbuseReporting.Common.MODAL_POSITION_OFFSET)
local getModalPlacement = require(GenericAbuseReporting.Common.getModalPlacement)
local useOnScreenKeyboardHeight = require(GenericAbuseReporting.Common.useOnScreenKeyboardHeight)
local FFlagAbuseReportCenteredDialogs = require(GenericAbuseReporting.Flags.FFlagAbuseReportCenteredDialogs)
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local CloseButtonIcon = UIBlox.App.Dialog.Enum.CloseButtonIcon
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local ScrollView = Foundation.ScrollView
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local Text = Foundation.Text
local GenericReportLink = DsaIllegalContentReporting.GenericReportLink
local u96 = DsaIllegalContentReporting.isShowGenericIllegalContentReportingLink()
local TakeItDownReportLink = DsaIllegalContentReporting.TakeItDownReportLink
local getTakeItDownReportLinkVisibility = DsaIllegalContentReporting.getTakeItDownReportLinkVisibility
local useAnalyticsDispatch = require(GenericAbuseReporting.Analytics.useAnalyticsDispatch)
local OnFormCommentUpdated = require(GenericAbuseReporting.Analytics.Actions.OnFormCommentUpdated)
local OnFormReasonSelected = require(GenericAbuseReporting.Analytics.Actions.OnFormReasonSelected)
local createNextOrder = (require(Parent.ReactUtils)).createNextOrder
local FFlagAddAbuseReportOffsetForLandscape = SharedFlags.FFlagAddAbuseReportOffsetForLandscape
local FFlagAddTakeItDownReportLinkToSurfaces = SharedFlags.FFlagAddTakeItDownReportLinkToSurfaces

local function getScreenSizeOffset(a1)
    -- Line: 75
    -- upvalues: FFlagAddAbuseReportOffsetForLandscape (val)
    -- types: a1: userdata
    if not FFlagAddAbuseReportOffsetForLandscape then
        return 100
    end

    if a1.Y < a1.X then
        return 180
    end

    return 100
end

local function getContentRightPadding(a1, a2) -- Line: 84; types: a1: userdata, a2: userdata
    if a2.Y < a1.Y then
        return 16
    end

    return 1
end

return function(a1)
    -- Line: 88
    -- upvalues: useAnalyticsDispatch (val), ReactFocusNavigation (val), FocusNavigationUtils (val), useTokens (val)
    -- upvalues: React (val), useLayerCollector (val), FFlagAbuseReportCenteredDialogs (val)
    -- upvalues: useOnScreenKeyboardHeight (val), OnFormReasonSelected (val), OnFormCommentUpdated (val)
    -- upvalues: useLocalization (val), useLocalizedStrings (val), createNextOrder (val), ReasonDropdown (val)
    -- upvalues: UIListLayout (val), View (val), Text (val), u96 (val), GenericReportLink (val)
    -- upvalues: FFlagAddTakeItDownReportLinkToSurfaces (val), getTakeItDownReportLinkVisibility (val)
    -- upvalues: TakeItDownReportLink (val), getModalPlacement (val), PartialPageModal (val)
    -- upvalues: MODAL_POSITION_OFFSET (val), ButtonType (val), CloseButtonIcon (val), ScrollView (val)
    -- upvalues: FFlagAddAbuseReportOffsetForLandscape (val), ScrollBarVisibility (val), Frame (val)
    -- upvalues: StyledTextLabel (val), CommentTextField (val)
    -- types: a1: table
    local u2 = useAnalyticsDispatch()
    local u5 = ReactFocusNavigation.useFocusGuiObject()
    local u8 = FocusNavigationUtils.useLastInputMode()
    local v1 = useTokens()
    local v2, u15 = React.useState(false)
    local u19, u20 = React.useState("")
    local v3, v4 = React.useState("")
    local u29, u30 = React.useState("")
    local u34 = React.useRef(nil)
    local u38, u39 = React.useState(Vector2.zero)
    local v5, u44 = React.useState(Vector2.zero)
    local u48, u49 = React.useState(0)
    local u53, u54 = React.useState(0)
    local u58 = React.useRef(nil)
    local u62, u63 = React.useState(0)
    local u67 = React.useRef(nil)
    local v6, u72 = React.useState(0)
    local v7, u77 = React.useState(96)
    local v8 = useLayerCollector()
    local absoluteSize = v8.absoluteSize
    local isKeyboardShowing = if not FFlagAbuseReportCenteredDialogs then
        false
    else
        useOnScreenKeyboardHeight(a1.isCentered == true).isKeyboardShowing
    local useEffect = React.useEffect
    local v9 = {u38.Y, u62, u53, u48}

    useEffect(
        function() -- Line: 116; upvalues: u77 (val), u38 (val), u62 (val), u53 (val), u48 (val)
            u77((math.max(96, u38.Y - (u62 - u53) - u48 - 20)))
        end,
        v9
    )

    local useEffect_2 = React.useEffect
    v9 = {u58.current, absoluteSize}

    useEffect_2(
        function() -- Line: 125; upvalues: u58 (val), u49 (val), u63 (val)
            if u58.current then
                u49(u58.current.AbsoluteSize.Y)
                u63(u58.current.AbsolutePosition.Y)
            end
        end,
        v9
    )

    local useEffect_3 = React.useEffect
    v9 = {u34.current, absoluteSize}

    useEffect_3(
        function() -- Line: 132; upvalues: u34 (val), u44 (val), u39 (val), u54 (val)
            if not u34.current then
                u39(Vector2.zero)
                return
            end

            local ScrollingFrame = u34.current:FindFirstChildWhichIsA("ScrollingFrame")

            if ScrollingFrame then
                (ScrollingFrame:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
                    -- Line: 136
                    -- upvalues: u44 (upval), ScrollingFrame (val), u39 (upval)
                    u44(ScrollingFrame.AbsoluteWindowSize)
                    u39(ScrollingFrame.AbsoluteCanvasSize)
                end)

                ScrollingFrame.Selectable = false
            end

            u54(u34.current.AbsolutePosition.Y)
        end,
        v9
    )

    local useEffect_4 = React.useEffect
    v9 = {u67.current}

    useEffect_4(
        function() -- Line: 148; upvalues: u67 (val), u72 (val)
            if u67.current then
                u72(u67.current.AbsoluteContentSize.Y)
            end
        end,
        v9
    )

    local useCallback = React.useCallback
    v9 = {a1.onSubmit, u19, u29, u15}
    local v10 = useCallback(
        function() -- Line: 154; upvalues: u19 (val), a1 (val), u29 (val), u15 (val)
            if u19 ~= "" then
                a1.onSubmit(u19, u29)
                return
            end

            if a1.reportCategoryDefaultKey ~= nil then
                a1.onSubmit(a1.reportCategoryDefaultKey, u29)
                return
            end

            u15(true)
        end,
        v9
    )
    local v11 = {u2, u5, u8}
    local v12 = React.useCallback(
        function(a1)
            -- Line: 166
            -- upvalues: u20 (val), u2 (val), OnFormReasonSelected (upval), u8 (val), u58 (val), u5 (val)
            u20(a1)

            u2(
                OnFormReasonSelected({reason_selection = a1})
            )

            if u8 == "Focus" and u58.current then
                local SpawnButton = u58.current:FindFirstChild("SpawnButton", true)

                if SpawnButton and SpawnButton:IsA("GuiObject") then
                    u5(SpawnButton)
                end
            end
        end,
        v11
    )
    local v13 = {u2}
    v9 = React.useCallback(
        function(a1) -- Line: 180; upvalues: u30 (val), u2 (val), OnFormCommentUpdated (upval); types: a1: string
            u30(a1)

            local v1 = {comment_added = #a1 > 0}
            u2(OnFormCommentUpdated(v1))
        end,
        v13
    )
    v11 = if not a1.localizationKeys then
        useLocalizedStrings()
    else
        useLocalization(a1.localizationKeys)
    v13 = useLocalization({
        submitDialogReasonSubheading = "Feature.ReportAbuse.Label.WhatWasWrong",
        selectOnePrompt = "Feature.ReportAbuse.Label.PleaseSelectOne",
        submitDialogCommentSubheading = "Feature.ReportAbuse.Label.TellUsWhatHappened",
        submitDialogTextBoxPlaceholder = "Feature.SettingsHub.Label.ReportComment",
        defaultKey = a1.reportCategories[1].localizationKey,
    })
    local v14 = createNextOrder()
    local v15 = React.createElement(
        ReasonDropdown,
        {
            menuItemHeight = 48,
            options = a1.reportCategories,
            screenSize = absoluteSize,
            maxHeight = v7,
            isDropdownError = v2,
            setDropdownError = u15,
            onSelectedAbuseType = v12,
            reportCategoryDefaultKey = a1.reportCategoryDefaultKey,
            setDescription = v4,
            isDisabled = a1.isDisabled,
        }
    )
    local v16 = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = v14(),
        },
        {
            Layout = React.createElement(
                UIListLayout,
                {
                    Padding = UDim.new(0, 7),
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                }
            ),
            Padding = React.createElement(
                "UIPadding",
                {PaddingBottom = UDim.new(0, 15)}
            ),
            TextFrame = React.createElement(
                View,
                {
                    tag = "radius-medium stroke-standard stroke-system-neutral padding-left-small",
                    Size = UDim2.new(1, 0, 0, 48),
                },
                {
                    Text = React.createElement(
                        Text,
                        {
                            tag = "size-full content-muted",
                            Text = v13.defaultKey,
                            TextXAlignment = Enum.TextXAlignment.Left,
                        }
                    ),
                }
            ),
        }
    )
    local v17 = React.useMemo(
        function() -- Line: 241; upvalues: React (upval), View (upval), u96 (upval), GenericReportLink (upval)
            return function()
                -- Line: 242
                -- upvalues: React (upval), View (upval), u96 (upval), GenericReportLink (upval)
                return React.createElement(
                    View,
                    {tag = "size-full-0 auto-y col padding-x-xlarge padding-top-small"},
                    {
                        GenericReportingLink = if not u96 then
                            nil
                        else
                            React.createElement(
                                GenericReportLink,
                                {layoutOrder = 2}
                            ),
                    }
                )
            end
        end,
        {}
    )
    local v18 = nil

    if FFlagAddTakeItDownReportLinkToSurfaces then
        v18 = React.useMemo(
            function()
                -- Line: 257
                -- upvalues: React (upval), View (upval), u96 (upval), GenericReportLink (upval)
                -- upvalues: getTakeItDownReportLinkVisibility (upval), TakeItDownReportLink (upval)
                return function()
                    -- Line: 258
                    -- upvalues: React (upval), View (upval), u96 (upval), GenericReportLink (upval)
                    -- upvalues: getTakeItDownReportLinkVisibility (upval), TakeItDownReportLink (upval)
                    return React.createElement(
                        View,
                        {tag = "col gap-medium size-full-0 auto-y padding-x-xlarge padding-top-small"},
                        {
                            GenericReportLink = if not u96 then nil else React.createElement(GenericReportLink),
                            TakeItDownReportLink = if not getTakeItDownReportLinkVisibility() then
                                nil
                            else
                                React.createElement(
                                    TakeItDownReportLink,
                                    {layoutOrder = 2}
                                ),
                        }
                    )
                end
            end,
            {}
        )
    end

    local v19 = FFlagAddTakeItDownReportLinkToSurfaces and (u96 or getTakeItDownReportLinkVisibility())
    local v20 = if not FFlagAbuseReportCenteredDialogs then
        nil
    else
        getModalPlacement(v8.insets.top, a1.isCentered and not isKeyboardShowing)
    local createElement_7 = React.createElement
    local v21 = {
        screenSize = Vector2.new(absoluteSize.X * (a1.scaleDialog and a1.scaleDialog.X or 1), (absoluteSize.Y - v8.insets.top) * (a1.scaleDialog and a1.scaleDialog.Y or 1)),
    }
    local position = if not FFlagAbuseReportCenteredDialogs then
        UDim2.new(0.5, 0, 0, v8.insets.top + MODAL_POSITION_OFFSET)
    else
        v20.position
    v21.position = position
    local anchorPoint = if not FFlagAbuseReportCenteredDialogs then
        Vector2.new(0.5, 0)
    else
        v20.anchorPoint
    v21.anchorPoint = anchorPoint
    v21.title = v11.formTitle
    v21.onCloseClicked = a1.onAbandon
    v21.buttonStackProps = {
        buttons = {
            {
                buttonType = ButtonType.PrimaryContextual,
                props = {onActivated = v10, text = v11.formSubmit},
            },
        },
    }
    local footerContent = if not FFlagAddTakeItDownReportLinkToSurfaces then
        a1.footerContent or u96 and v17 or nil
    else
        a1.footerContent or v19 and v18 or nil
    v21.footerContent = footerContent
    v21.closeButtonIcon = if not a1.useBackButton then nil else CloseButtonIcon.Back
    local v22 = {}
    local createElement_8 = React.createElement
    local v23 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
    }
    local v24 = {}
    local createElement_9 = React.createElement
    local v25 = {
        Size = UDim2.new(1, 0, 0, (math.min(absoluteSize.Y - v8.insets.top - (if not FFlagAddAbuseReportOffsetForLandscape then 100 else if not (absoluteSize.Y < absoluteSize.X) then 100 else 180) - (if a1.footerContent ~= nil then 0 else if not u96 then 0 else 25), v6 + 50 + 50))),
        scroll = {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromOffset(0, 0),
            scrollBarVisibility = ScrollBarVisibility.Always,
            ScrollingDirection = Enum.ScrollingDirection.Y,
        },
        ref = u34,
    }
    local v26 = {
        Layout = React.createElement(
            UIListLayout,
            {
                Padding = UDim.new(0, 16),
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                Ref = u67,
            }
        ),
    }
    v26.Padding = React.createElement(
        "UIPadding",
        {
            PaddingTop = UDim.new(0, 16),
            PaddingBottom = UDim.new(0, 16),
            PaddingLeft = UDim.new(0, 1),
            PaddingRight = UDim.new(0, if not (v5.Y < u38.Y) then 1 else 16),
        }
    )
    v26.TopCustomComponent = a1.topCustomComponent
    local createElement_12 = React.createElement
    local v27 = {
        ZIndex = 2,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = v14(),
    }
    local v28 = {
        Layout = React.createElement(
            UIListLayout,
            {
                Padding = UDim.new(0, 14),
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
            }
        ),
    }
    v28.ReportReasonSubheading = React.createElement(
        StyledTextLabel,
        {
            text = "1. " .. v13.submitDialogReasonSubheading,
            fontStyle = v1.Typography.TitleLarge,
            colorStyle = v1.Color.Content.Default,
            layoutOrder = v14(),
            automaticSize = Enum.AutomaticSize.XY,
        }
    )
    v28.DropdownPosition = React.createElement(
        Frame,
        {
            ZIndex = 2,
            AutomaticSize = Enum.AutomaticSize.None,
            Size = UDim2.new(1, 0, 0, 48),
            LayoutOrder = v14(),
            ref = u58,
        },
        {ReportReasonPrompt = if not a1.isReportCategoryReadonly then v15 else v16}
    )
    v28.ReportReasonSubtext = if v2 then
        React.createElement(
            StyledTextLabel,
            {
                text = v13.selectOnePrompt,
                fontStyle = v1.Typography.BodySmall,
                colorStyle = v1.Color.System.Alert,
                layoutOrder = v14(),
                automaticSize = Enum.AutomaticSize.XY,
            }
        )
    else
        if v3 == "" then
            nil
        else
            React.createElement(
                StyledTextLabel,
                {
                    text = v3,
                    fontStyle = v1.Typography.BodySmall,
                    colorStyle = v1.Color.Content.Default,
                    layoutOrder = v14(),
                    automaticSize = Enum.AutomaticSize.XY,
                }
            )
    v28.Padding = if v3 ~= "" then
        React.createElement(
            "UIPadding",
            {PaddingBottom = UDim.new(0, 10)}
        )
    else
        if not v2 then
            nil
        else
            React.createElement(
                "UIPadding",
                {PaddingBottom = UDim.new(0, 10)}
            )
    v26.ReportReasonFrame = createElement_12(Frame, v27, v28)
    v26.ReportCommentFrame = React.createElement(
        Frame,
        {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = v14(),
        },
        {
            Layout = React.createElement(
                UIListLayout,
                {
                    Padding = UDim.new(0, 14),
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                }
            ),
            Padding = React.createElement(
                "UIPadding",
                {PaddingBottom = UDim.new(0, 15)}
            ),
            ReportCommentSubheading = React.createElement(
                StyledTextLabel,
                {
                    text = "2. " .. v13.submitDialogCommentSubheading,
                    fontStyle = v1.Typography.TitleLarge,
                    colorStyle = v1.Color.Content.Default,
                    layoutOrder = v14(),
                    automaticSize = Enum.AutomaticSize.XY,
                }
            ),
            CommentTextField = React.createElement(
                CommentTextField,
                {
                    layoutOrder = v14(),
                    text = u29,
                    placeholderText = v13.submitDialogTextBoxPlaceholder,
                    onUpdate = v9,
                }
            ),
        }
    )
    v24.SubmitReportFrame = createElement_9(ScrollView, v25, v26)
    v22.SubmitContainer = createElement_8("Frame", v23, v24)

    return createElement_7(PartialPageModal, v21, v22)
end