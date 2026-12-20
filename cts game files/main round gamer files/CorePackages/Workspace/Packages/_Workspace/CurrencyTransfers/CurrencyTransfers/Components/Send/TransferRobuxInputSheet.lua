-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Send.TransferRobuxInputSheet
-- Decompile time: 35.94 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local LocalizationService = game:GetService("LocalizationService")
local UserInputService = game:GetService("UserInputService")
local TransferLocalizationKeys = require(CurrencyTransfers.Localization.TransferLocalizationKeys)
local transferLocaleFormat = require(CurrencyTransfers.Localization.transferLocaleFormat)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Sheet = Foundation.Sheet
local Button = Foundation.Button
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local FillBehavior = Foundation.Enums.FillBehavior
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local RobuxText = require(CurrencyTransfers.Components.Generic.RobuxText)
local TransferRobuxHeader = require(CurrencyTransfers.Components.Generic.TransferRobuxHeader)
local TransferAmountOptionChips = require(CurrencyTransfers.Components.Generic.TransferAmountOptionChips)
local TransferProfileThumbnail = require(CurrencyTransfers.Components.Generic.TransferProfileThumbnail)
local useTransferStore = require(CurrencyTransfers.Hooks.useTransferStore)
local useTextBoxOnChangeRef = require(CurrencyTransfers.Hooks.useTextBoxOnChangeRef)
local useAutoFocusTextBoxOnMount = require(CurrencyTransfers.Hooks.useAutoFocusTextBoxOnMount)
local proceedToConfirm = require(CurrencyTransfers.Actions.Send.proceedToConfirm)
local setTransferPromptState = require(CurrencyTransfers.Actions.Send.setTransferPromptState)
local PromptState = require(CurrencyTransfers.Enums.PromptState)
local GetFIntCurrencyTransferMinAmount = require(CurrencyTransfers.Flags.GetFIntCurrencyTransferMinAmount)
local GetFIntCurrencyTransferMaxAmount = require(CurrencyTransfers.Flags.GetFIntCurrencyTransferMaxAmount)
local GetFFlagCurrencyTransferFixTextBoxInput = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFixTextBoxInput)
local GetFFlagCurrencyTransferFlowUIImprovementFix = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFlowUIImprovementFix)
local GetFFlagCurrencyTransferFixDesktopInput = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFixDesktopInput)
local GetFFlagCurrencyTransferFocusNavigation = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFocusNavigation)
local useTransferSheetFocus = require(CurrencyTransfers.Hooks.useTransferSheetFocus)
local GetFFlagCurrencyTransferUseBackendTransferLimits = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferUseBackendTransferLimits)
local FFlagShowRemainingTransfersForNonPlus = require(CurrencyTransfers.Flags.FFlagShowRemainingTransfersForNonPlus)
local FFlagCurrencyTransferHideAmountChipsAboveMax = require(CurrencyTransfers.Flags.FFlagCurrencyTransferHideAmountChipsAboveMax)
local TransferBenefitSource = require(CurrencyTransfers.Enums.TransferBenefitSource)
local CurrencyTransferTelemetry = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local RobuxTransferFlowEventName = require(CurrencyTransfers.Enums.RobuxTransferFlowEventName)
local logCurrencyTransferCounter = require(CurrencyTransfers.Utils.logCurrencyTransferCounter)
local logRobuxTransferFlowEvent = require(CurrencyTransfers.Utils.logRobuxTransferFlowEvent)
local formatNumber = require(CurrencyTransfers.Utils.formatNumber)

return function(a1)
    -- Line: 74
    -- upvalues: useLocalization (val), TransferLocalizationKeys (val), useTokens (val)
    -- upvalues: GetFFlagCurrencyTransferFixDesktopInput (val), UserInputService (val), useTransferStore (val)
    -- upvalues: React (val), logCurrencyTransferCounter (val), CurrencyTransferTelemetry (val), SharedFlags (val)
    -- upvalues: logRobuxTransferFlowEvent (val), RobuxTransferFlowEventName (val), SignalsReact (val)
    -- upvalues: GetFFlagCurrencyTransferUseBackendTransferLimits (val), GetFIntCurrencyTransferMinAmount (val)
    -- upvalues: GetFIntCurrencyTransferMaxAmount (val), FFlagShowRemainingTransfersForNonPlus (val), formatNumber (val)
    -- upvalues: LocalizationService (val), setTransferPromptState (val), PromptState (val), proceedToConfirm (val)
    -- upvalues: useTextBoxOnChangeRef (val), GetFFlagCurrencyTransferFocusNavigation (val), useTransferSheetFocus (val)
    -- upvalues: useAutoFocusTextBoxOnMount (val), FFlagCurrencyTransferHideAmountChipsAboveMax (val)
    -- upvalues: TransferBenefitSource (val), GetFFlagCurrencyTransferFlowUIImprovementFix (val)
    -- upvalues: transferLocaleFormat (val), useScaledValue (val), Sheet (val), TransferRobuxHeader (val), View (val)
    -- upvalues: GetFFlagCurrencyTransferFixTextBoxInput (val), TransferProfileThumbnail (val), RobuxText (val)
    -- upvalues: Icon (val), normalizeFontFace (val), Text (val), TransferAmountOptionChips (val), Button (val)
    -- upvalues: ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local u31, v1, v2, v3, v4, v5, v6, v7, v8
    local u5 = useLocalization(TransferLocalizationKeys.Presets.TransferRobuxInputSheet)
    local v9 = useTokens()
    local v10 = GetFFlagCurrencyTransferFixDesktopInput() and not UserInputService.TouchEnabled
    local u14 = useTransferStore()
    local v11 = {u14}

    React.useEffect(
        function()
            -- Line: 82
            -- upvalues: logCurrencyTransferCounter (upval), u14 (val), CurrencyTransferTelemetry (upval)
            -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
            logCurrencyTransferCounter(u14, CurrencyTransferTelemetry.CurrencyTransferInputSheetShownCounter)

            if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                logRobuxTransferFlowEvent(u14, RobuxTransferFlowEventName.input_shown)
            end

            return nil
        end,
        v11
    )

    local u25 = SignalsReact.useSignalState(u14.getSelectedAmount) or 0
    local setSelectedAmount = u14.setSelectedAmount
    v11, u31 = React.useState(false)
    local u36 = SignalsReact.useSignalState(u14.getRobuxBalanceAmount) or 0
    local v12 = u14.getRecipient(false)
    local u43 = React.useRef(nil)
    local v13 = SignalsReact.useSignalState(u14.getMinimumTransferAmount)
    local v14 = SignalsReact.useSignalState(u14.getMaximumTransferAmount)
    local u56 = if not GetFFlagCurrencyTransferUseBackendTransferLimits() then
        GetFIntCurrencyTransferMinAmount()
    else
        if not v13 then GetFIntCurrencyTransferMinAmount() else v13
    local u63 = if not GetFFlagCurrencyTransferUseBackendTransferLimits() then
        GetFIntCurrencyTransferMaxAmount()
    else
        if not v14 then GetFIntCurrencyTransferMaxAmount() else v14
    local u73 = if not FFlagShowRemainingTransfersForNonPlus then
        nil
    else
        SignalsReact.useSignalState(u14.getTransferBenefitSource)
    local v15 = if not FFlagShowRemainingTransfersForNonPlus then
        nil
    else
        SignalsReact.useSignalState(u14.getNumFreeTransfersRemaining)
    local v16 = if not FFlagShowRemainingTransfersForNonPlus then
        nil
    else
        if v15 == nil then nil else formatNumber(LocalizationService.RobloxLocaleId, v15)
    local v17 = useLocalization({
        FreeTransfersRemaining = if not FFlagShowRemainingTransfersForNonPlus or v16 == nil or v15 == 1 then
            nil
        else
            {
                "Features.Transfers.RobuxTransfer.FreeTransfersRemaining",
                numFreeTransfersRemaining = v16,
            },
        FreeTransfersRemainingSingular = if not FFlagShowRemainingTransfersForNonPlus then
            nil
        else
            if v15 ~= 1 then nil else "Features.Transfers.RobuxTransfer.FreeTransfersRemainingSingular",
    })
    local v18 = {u25, u56, u63}

    React.useEffect(
        function() -- Line: 129; upvalues: u25 (val), u56 (val), u63 (val), u31 (val)
            if u25 == 0 or u56 <= u25 and u25 <= u63 then
                u31(false)
            end
        end,
        v18
    )

    v18 = {u14, u25, u36, u56, u63}
    local u194 = React.useCallback(
        function()
            -- Line: 135
            -- upvalues: u25 (val), u56 (val), u63 (val), u31 (val), u36 (val), setTransferPromptState (upval)
            -- upvalues: u14 (val), PromptState (upval), proceedToConfirm (upval)
            if not u25 then
                if u25 and u36 < u25 then
                    setTransferPromptState(u14, PromptState.TransferInsufficientBalance)
                    return
                end

                proceedToConfirm(u14, u25 or 0)

                return
            end

            if not (u25 < u56) and not (u63 < u25) then
                if u25 and u36 < u25 then
                    setTransferPromptState(u14, PromptState.TransferInsufficientBalance)
                    return
                end

                proceedToConfirm(u14, u25 or 0)

                return
            end

            u31(true)
        end,
        v18
    )
    local v19 = {setSelectedAmount}
    local v20 = {u194, u25, u56, u63}
    v19 = useTextBoxOnChangeRef(
        React.useCallback(
            function(a1) -- Line: 149; upvalues: setSelectedAmount (val); types: a1: number?
                setSelectedAmount(a1 or 0)
            end,
            v19
        ),
        (React.useCallback(
            function(a1, a2)
                -- Line: 153
                -- upvalues: u25 (val), u56 (val), u63 (val), u31 (val), u194 (val)
                -- types: a1: boolean, a2: boolean
                if not a1 and a2 then
                    if u25 and u25 > 0 then
                        if not (u25 < u56) and not (u63 < u25) then
                            u194()
                            return
                        end

                        u31(true)

                        return
                    end

                    u194()
                end
            end,
            v20
        ))
    )
    local triggerOnClose = u14.triggerOnClose
    local v21 = nil

    if GetFFlagCurrencyTransferFocusNavigation() then
        v21 = useTransferSheetFocus(triggerOnClose)
    end

    local u238 = useAutoFocusTextBoxOnMount(v19, 0.05)
    local v22 = {u238}
    local v23 = React.useCallback(
        function(a1) -- Line: 176; upvalues: u43 (val), u238 (val); types: a1: userdata?
            if a1 then
                u43.current = a1
                u238(a1)
            end
        end,
        v22
    )
    local v24 = {u73, u63}
    local v25 = React.useMemo(
        function()
            -- Line: 183
            -- upvalues: FFlagCurrencyTransferHideAmountChipsAboveMax (upval)
            -- upvalues: FFlagShowRemainingTransfersForNonPlus (upval), u73 (val), TransferBenefitSource (upval)
            -- upvalues: u63 (val)
            local v1
            local v2 = {
                {amount = 25, text = "25"},
                {amount = 50, text = "50"},
                {amount = 100, text = "100"},
                {amount = 200, text = "200"},
            }

            if FFlagCurrencyTransferHideAmountChipsAboveMax then
                v1 = {}

                for k, n in v2 do
                    if n.amount <= u63 then
                        table.insert(v1, n)
                    end
                end

                return v1
            end

            if FFlagShowRemainingTransfersForNonPlus and u73 == TransferBenefitSource.Free then
                v1 = {}

                for i, j in v2 do
                    if j.amount <= u63 then
                        table.insert(v1, j)
                    end
                end

                return v1
            end

            return v2
        end,
        v24
    )
    local v26 = {setSelectedAmount}
    v22 = React.useCallback(
        function(a1)
            -- Line: 205
            -- upvalues: setSelectedAmount (val), GetFFlagCurrencyTransferFlowUIImprovementFix (upval), u43 (val)
            -- types: a1: number
            setSelectedAmount(a1)

            if GetFFlagCurrencyTransferFlowUIImprovementFix() then
                local current = u43.current

                if current then
                    current:ReleaseFocus()
                end
            end
        end,
        v26
    )
    v24 = false

    if u25 > 0 then
        v24 = true

        if not (u25 < u56) then
            v24 = u63 < u25
        end
    end

    local u304 = v11 and v24
    local useMemo_2 = React.useMemo
    local v27 = {u304, u25, u56, u63, u5.LowerThanMinAmount, u5.GreaterThanMaxAmount}
    local v28 = useMemo_2(
        function()
            -- Line: 221
            -- upvalues: u304 (val), u25 (val), u56 (val), formatNumber (upval), LocalizationService (upval)
            -- upvalues: transferLocaleFormat (upval), u5 (val), u63 (val)
            if u304 and u25 and not (u25 <= 0) then
                if u25 < u56 then
                    return transferLocaleFormat.substituteAmount(u5.LowerThanMinAmount or "", (tostring((formatNumber(LocalizationService.RobloxLocaleId, u56)))))
                end

                if u63 < u25 then
                    return transferLocaleFormat.substituteAmount(u5.GreaterThanMaxAmount or "", (tostring((formatNumber(LocalizationService.RobloxLocaleId, u63)))))
                end

                return nil
            end

            return nil
        end,
        v27
    )
    local v29 = {u25}
    local v30 = React.useMemo(
        function() -- Line: 244; upvalues: u25 (val)
            return not u25 or u25 <= 0
        end,
        v29
    )
    local u342 = useScaledValue(500)
    local v31 = {u342}
    v29 = React.useMemo(
        function() -- Line: 254; upvalues: u342 (val)
            return {u342, 0.62}
        end,
        v31
    )
    local Disclaimer = u5.Disclaimer

    if FFlagShowRemainingTransfersForNonPlus and u73 == TransferBenefitSource.Free and v15 ~= nil then
        Disclaimer = if v15 ~= 1 then
            v17.FreeTransfersRemaining
        else
            v17.FreeTransfersRemainingSingular
    end

    local createElement = React.createElement
    local Root = Sheet.Root
    local v32 = {
        Header = React.createElement(
            Sheet.Header,
            {},
            {
                TransferRobuxHeader = React.createElement(
                    TransferRobuxHeader,
                    {titleText = u5.SendRobux, robuxBalanceAmount = u36}
                ),
            }
        ),
    }
    local createElement_4 = React.createElement
    local Content = Sheet.Content
    local v33 = {}
    local createElement_5 = React.createElement
    local v34 = {}

    if v10 then
        v1 = nil
    else
        local createElement_6 = React.createElement
        v2 = {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            LayoutOrder = 0,
            Size = UDim2.new(0, 0, 0, 0),
        }
        v3 = {}
        local createElement_7 = React.createElement
        v5 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 80, 0, 40),
            Position = UDim2.new(0, -10000, 0, 0),
        }
        v6 = {}
        local createElement_8 = React.createElement
        local v35 = {PlaceholderText = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
        v35.Text = if not u25 then
            if not GetFFlagCurrencyTransferFixTextBoxInput() then "0" else ""
        else
            if not (u25 > 0) then
                if not GetFFlagCurrencyTransferFixTextBoxInput() then "0" else ""
            else
                tostring(u25)
        v35.TextInputType = Enum.TextInputType.Number
        v35.ClearTextOnFocus = not GetFFlagCurrencyTransferFlowUIImprovementFix()
        v35.ref = v23
        v6.TextBox = createElement_8("TextBox", v35)
        v3.RobuxInput = createElement_7("Frame", v5, v6)
        v1 = createElement_6("Frame", v2, v3)
    end

    v34.RobuxInputWrapper = v1
    local createElement_9 = React.createElement
    v2 = {BackgroundTransparency = 1, LayoutOrder = 1}
    v2.Size = UDim2.new(1, 0, 0, 0)
    v2.AutomaticSize = Enum.AutomaticSize.Y
    v3 = {}
    local createElement_10 = React.createElement
    v5 = {tag = "col align-x-center items-center gap-xlarge size-full-0 auto-y padding-top-xlarge"}
    v6 = {}
    v6.RecipientProfile = if not v12 or not v12.targetId then
        nil
    else
        React.createElement(
            TransferProfileThumbnail,
            {
                showUsername = true,
                layoutOrder = 1,
                userId = tostring(v12.targetId),
                username = if not GetFFlagCurrencyTransferFlowUIImprovementFix() then v12.targetName else nil,
                displayName = if not GetFFlagCurrencyTransferFlowUIImprovementFix() then nil else v12.targetDisplayName,
                size = UDim2.fromOffset(60, 60),
                thumbnailSize = Enum.ThumbnailSize.Size48x48,
            }
        )
    local createElement_12 = React.createElement
    local v36 = {
        ThumbnailAmountGap = React.createElement(
            View,
            {tag = "size-full-0", LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 20)}
        ),
    }
    local createElement_14 = React.createElement
    local v37 = {}
    local createElement_15 = React.createElement
    local v38 = {BackgroundTransparency = 1, LayoutOrder = 1, AutomaticSize = Enum.AutomaticSize.XY}
    local v39 = {
        SelectedAmountDisplay = if v10 then nil else React.createElement(
            RobuxText,
            {layoutOrder = 1, amount = u25}
        ),
    }

    if not v10 then
        v7 = nil
    else
        local createElement_17 = React.createElement
        v8 = {BackgroundTransparency = 1, LayoutOrder = 1, AutomaticSize = Enum.AutomaticSize.XY}
        local v40 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4),
                }
            ),
        }
        v40.RobuxIconWrapper = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromOffset(math.round(v9.Typography.HeadingLarge.FontSize), (math.round(v9.Typography.DisplaySmall.FontSize))),
            },
            {
                RobuxIcon = React.createElement(
                    Icon,
                    {
                        name = "robux",
                        size = v9.Typography.HeadingLarge.FontSize,
                        style = v9.Color.Content.Emphasis,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 4),
                    }
                ),
            }
        )
        local createElement_21 = React.createElement
        local v41 = {
            PlaceholderText = "0",
            BackgroundTransparency = 1,
            ClearTextOnFocus = false,
            LayoutOrder = 2,
            Text = if not u25 then "" else if not (u25 > 0) then "" else tostring(u25),
            TextInputType = Enum.TextInputType.Number,
            FontFace = normalizeFontFace(v9.Typography.DisplaySmall.Font),
            TextSize = v9.Typography.DisplaySmall.FontSize,
            TextColor3 = v9.Color.Content.Emphasis.Color3,
            PlaceholderColor3 = v9.Color.Content.Emphasis.Color3,
            AutomaticSize = Enum.AutomaticSize.X,
        }
        v41.Size = UDim2.fromOffset(0, (math.round(v9.Typography.DisplaySmall.FontSize)))
        v41.ref = v23
        v40.DesktopTextBox = createElement_21("TextBox", v41)
        v7 = createElement_17("Frame", v8, v40)
    end

    v39.DesktopInputRow = v7

    if v10 then
        v7 = nil
    else
        local createElement_22 = React.createElement
        v8 = {
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            Text = "",
            BackgroundTransparency = 1,
            ZIndex = 2,
        }

        v8[React.Event.Activated] = function() -- Line: 430; upvalues: u43 (val)
            if u43.current then
                u43.current:CaptureFocus()
            end
        end

        v7 = createElement_22("TextButton", v8)
    end

    v39.AmountTapTarget = v7
    v37.AmountWrapper = createElement_15("Frame", v38, v39)
    v36.AmountRow = createElement_14(
        View,
        {tag = "row align-x-center align-y-center", LayoutOrder = 2},
        v37
    )
    v36.ErrorSlot = React.createElement(
        View,
        {
            tag = "col align-x-center align-y-center size-full-0 padding-top-medium",
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 0, 40),
        },
        {
            ValidationErrorText = if not v28 then
                nil
            else
                React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-caption-small text-align-x-center content-system-alert",
                        LayoutOrder = 1,
                        Text = v28,
                    }
                ),
        }
    )
    v6.AmountContainer = createElement_12(
        View,
        {tag = "col align-x-center gap-large size-full-1600", LayoutOrder = 2},
        v36
    )
    v3.Content = createElement_10(View, v5, v6)

    if v10 then
        v4 = nil
    else
        local createElement_25 = React.createElement
        v5 = {
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            Text = "",
            BackgroundTransparency = 1,
            ZIndex = 2,
        }

        v5[React.Event.Activated] = function() -- Line: 463; upvalues: u43 (val)
            if u43.current then
                u43.current:CaptureFocus()
            end
        end

        v4 = createElement_25("TextButton", v5)
    end

    v3.TapToFocusOverlay = v4
    v34.ThumbnailAndAmountArea = createElement_9("Frame", v2, v3)
    v34.AmountChips = React.createElement(
        View,
        {tag = "col align-x-center size-full-1600 auto-y", LayoutOrder = 2, ZIndex = 3},
        {
            Chips = React.createElement(
                TransferAmountOptionChips,
                {layoutOrder = 1, chips = v25, onChipSelected = v22, selectedAmount = u25}
            ),
        }
    )
    v33.SheetContentContainer = createElement_5(
        View,
        {
            tag = "col align-x-center items-center gap-large size-full-0 auto-y padding-x-large padding-top-xxlarge",
        },
        v34
    )
    v32.Content = createElement_4(
        Content,
        {LayoutOrder = 2},
        v33
    )
    v32.Actions = React.createElement(
        Sheet.Actions,
        {LayoutOrder = 3},
        {
            React.createElement(
                View,
                {tag = "col align-x-center align-y-center gap-medium size-full-1000"},
                {
                    React.createElement(
                        View,
                        {tag = "row gap-small size-full-0 auto-y", LayoutOrder = 1},
                        {
                            React.createElement(
                                Button,
                                {
                                    text = u5.Next,
                                    onActivated = u194,
                                    variant = ButtonVariant.Emphasis,
                                    fillBehavior = FillBehavior.Fill,
                                    isDisabled = v30,
                                }
                            ),
                        }
                    ),
                    Disclaimer = React.createElement(
                        Text,
                        {
                            tag = "wrap size-full-0 auto-y text-caption-small text-wrap text-align-x-center",
                            LayoutOrder = 2,
                            Text = Disclaimer,
                        }
                    ),
                }
            ),
        }
    )

    return createElement(
        Root,
        {preferCenterSheet = true, snapPoints = v29, onClose = triggerOnClose, ref = v21},
        v32
    )
end