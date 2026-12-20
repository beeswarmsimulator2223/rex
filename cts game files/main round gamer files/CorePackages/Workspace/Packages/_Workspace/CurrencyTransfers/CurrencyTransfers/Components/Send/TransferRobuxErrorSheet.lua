-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Send.TransferRobuxErrorSheet
-- Decompile time: 29.29 ms

local ContentProvider = game:GetService("ContentProvider")
local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local getBalanceRequest = require(CurrencyTransfers.NetworkRequests.getBalanceRequest)
local useUserNameFromUserId = require(CurrencyTransfers.Hooks.useUserNameFromUserId)
local TransferLocalizationKeys = require(CurrencyTransfers.Localization.TransferLocalizationKeys)
local transferLocaleFormat = require(CurrencyTransfers.Localization.transferLocaleFormat)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local TransferOrigination = require(CurrencyTransfers.Enums.TransferOrigination)
local WebViewServiceWrapper = require(CurrencyTransfers.Utils.WebViewServiceWrapper)
local Foundation = require(Parent.Foundation)
local Sheet = Foundation.Sheet
local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local Icon = Foundation.Icon
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens
local Enums = Foundation.Enums
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FailureReason = require(CurrencyTransfers.Enums.FailureReason)
local GetFIntCurrencyTransferMinAmount = require(CurrencyTransfers.Flags.GetFIntCurrencyTransferMinAmount)
local GetFIntCurrencyTransferMaxAmount = require(CurrencyTransfers.Flags.GetFIntCurrencyTransferMaxAmount)
local GetFFlagCurrencyTransferUseBackendTransferLimits = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferUseBackendTransferLimits)
local GetFFlagCurrencyTransferReceiveLimitExceededError = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferReceiveLimitExceededError)
local GetFFlagEnableLimitHit2SVUpsell = require(CurrencyTransfers.Flags.GetFFlagEnableLimitHit2SVUpsell)
local TransferRobuxHeader = require(CurrencyTransfers.Components.Generic.TransferRobuxHeader)
local useTransferStore = require(CurrencyTransfers.Hooks.useTransferStore)

local function getErrorMessageAndButton(a1, a2, a3, a4, a5, a6)
    -- Line: 58
    -- upvalues: GetFFlagEnableLimitHit2SVUpsell (val), FailureReason (val)
    -- upvalues: GetFFlagCurrencyTransferReceiveLimitExceededError (val), transferLocaleFormat (val)
    local DailyLimitTwoStepVerificationUpsell

    if not a1 then
        return a2.GenericError, a2.TryAgain
    end

    local OK = a2.OK

    if not GetFFlagEnableLimitHit2SVUpsell() then
        if a1 == FailureReason.TransferDailyLimitExceeded then
            DailyLimitTwoStepVerificationUpsell = a2.DailyLimitExceeded
        elseif a1 == FailureReason.TransferMonthlyLimitExceeded then
            DailyLimitTwoStepVerificationUpsell = a2.MonthlyLimitExceeded
        elseif a1 == FailureReason.TransferDisabledForUser then
            DailyLimitTwoStepVerificationUpsell = a2.AccountDisabled
        elseif not GetFFlagCurrencyTransferReceiveLimitExceededError() then
            if a1 == FailureReason.ReceiverNotAllowed then
                DailyLimitTwoStepVerificationUpsell = transferLocaleFormat.substituteUsername(a2.ReceiverNotAllowed, a3 or "")
            else
                DailyLimitTwoStepVerificationUpsell = if a1 == FailureReason.TransferAmountBelowMinimum then
                    transferLocaleFormat.substituteMinAmount(a2.TransferAmountBelowMinimum, (tostring(a4)))
                else
                    if a1 == FailureReason.TransferAmountExceedsMaximum then
                        transferLocaleFormat.substituteMaxAmount(a2.TransferAmountExceedsMaximum, (tostring(a5)))
                    else
                        if a1 ~= FailureReason.TransferAmountExceedsNonSecuredMaximum then
                            a2.GenericError
                        else
                            transferLocaleFormat.substituteMaxAmount(a2.TransferAmountExceedsMaximum, (tostring(a5)))
                OK = a2.TryAgain
            end
        elseif a1 == FailureReason.ReceiveLimitExceeded then
            DailyLimitTwoStepVerificationUpsell = a2.ReceiveLimitExceeded
        elseif a1 == FailureReason.ReceiverNotAllowed then
            DailyLimitTwoStepVerificationUpsell = transferLocaleFormat.substituteUsername(a2.ReceiverNotAllowed, a3 or "")
        else
            DailyLimitTwoStepVerificationUpsell = if a1 == FailureReason.TransferAmountBelowMinimum then
                transferLocaleFormat.substituteMinAmount(a2.TransferAmountBelowMinimum, (tostring(a4)))
            else
                if a1 == FailureReason.TransferAmountExceedsMaximum then
                    transferLocaleFormat.substituteMaxAmount(a2.TransferAmountExceedsMaximum, (tostring(a5)))
                else
                    if a1 ~= FailureReason.TransferAmountExceedsNonSecuredMaximum then
                        a2.GenericError
                    else
                        transferLocaleFormat.substituteMaxAmount(a2.TransferAmountExceedsMaximum, (tostring(a5)))
            OK = a2.TryAgain
        end
    elseif a1 ~= FailureReason.TransferDailyLimitExceeded then
        if a1 ~= FailureReason.TransferMonthlyLimitExceeded then
            if a1 == FailureReason.TransferDisabledForUser then
                DailyLimitTwoStepVerificationUpsell = a2.AccountDisabled
            elseif not GetFFlagCurrencyTransferReceiveLimitExceededError() then
                if a1 == FailureReason.ReceiverNotAllowed then
                    DailyLimitTwoStepVerificationUpsell = transferLocaleFormat.substituteUsername(a2.ReceiverNotAllowed, a3 or "")
                else
                    DailyLimitTwoStepVerificationUpsell = if a1
                        == FailureReason.TransferAmountBelowMinimum then
                        transferLocaleFormat.substituteMinAmount(a2.TransferAmountBelowMinimum, (tostring(a4)))
                    else
                        if a1 == FailureReason.TransferAmountExceedsMaximum then
                            transferLocaleFormat.substituteMaxAmount(a2.TransferAmountExceedsMaximum, (tostring(a5)))
                        else
                            if a1 ~= FailureReason.TransferAmountExceedsNonSecuredMaximum then
                                a2.GenericError
                            else
                                transferLocaleFormat.substituteMaxAmount(a2.TransferAmountExceedsMaximum, (tostring(a5)))
                    OK = a2.TryAgain
                end
            elseif a1 == FailureReason.ReceiveLimitExceeded then
                DailyLimitTwoStepVerificationUpsell = a2.ReceiveLimitExceeded
            elseif a1 == FailureReason.ReceiverNotAllowed then
                DailyLimitTwoStepVerificationUpsell = transferLocaleFormat.substituteUsername(a2.ReceiverNotAllowed, a3 or "")
            else
                DailyLimitTwoStepVerificationUpsell = if a1 == FailureReason.TransferAmountBelowMinimum then
                    transferLocaleFormat.substituteMinAmount(a2.TransferAmountBelowMinimum, (tostring(a4)))
                else
                    if a1 == FailureReason.TransferAmountExceedsMaximum then
                        transferLocaleFormat.substituteMaxAmount(a2.TransferAmountExceedsMaximum, (tostring(a5)))
                    else
                        if a1 ~= FailureReason.TransferAmountExceedsNonSecuredMaximum then
                            a2.GenericError
                        else
                            transferLocaleFormat.substituteMaxAmount(a2.TransferAmountExceedsMaximum, (tostring(a5)))
                OK = a2.TryAgain
            end
        elseif not a6 then
            DailyLimitTwoStepVerificationUpsell = a2.MonthlyLimitExceeded
        else
            DailyLimitTwoStepVerificationUpsell = a2.MonthlyLimitTwoStepVerificationUpsell
            OK = a2.TurnOnTwoStepVerification
        end
    elseif not a6 then
        DailyLimitTwoStepVerificationUpsell = a2.DailyLimitExceeded
    else
        DailyLimitTwoStepVerificationUpsell = a2.DailyLimitTwoStepVerificationUpsell
        OK = a2.TurnOnTwoStepVerification
    end

    return DailyLimitTwoStepVerificationUpsell, OK
end

local GetFFlagCurrencyTransferFocusNavigation = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFocusNavigation)
local useTransferSheetFocus = require(CurrencyTransfers.Hooks.useTransferSheetFocus)

return function(a1)
    -- Line: 166
    -- upvalues: useTransferStore (val), useTokens (val), SignalsReact (val)
    -- upvalues: GetFFlagCurrencyTransferFocusNavigation (val), useTransferSheetFocus (val)
    -- upvalues: GetFFlagEnableLimitHit2SVUpsell (val), useDispatch (val), FailureReason (val)
    -- upvalues: useUserNameFromUserId (val), Enums (val), TransferOrigination (val), ContentProvider (val)
    -- upvalues: WebViewServiceWrapper (val), NavigateDown (val), AppPage (val), UrlBuilder (val), React (val)
    -- upvalues: getBalanceRequest (val), useLocalization (val), TransferLocalizationKeys (val)
    -- upvalues: GetFFlagCurrencyTransferUseBackendTransferLimits (val), GetFIntCurrencyTransferMinAmount (val)
    -- upvalues: GetFIntCurrencyTransferMaxAmount (val), getErrorMessageAndButton (val), Sheet (val)
    -- upvalues: useScaledValue (val), TransferRobuxHeader (val), View (val), Icon (val), Text (val), Button (val)
    -- upvalues: ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local u78, v1, v2, v3, v4, v5
    local u2 = useTransferStore()
    local v6 = useTokens()
    local v7 = SignalsReact.useSignalState(u2.getRobuxBalanceAmount) or 0
    local u12 = u2.getBalanceReceivedFromApi(false)
    local v8 = u2.getErrorTransferModel(false)
    local v9 = u2.getRecipient(false)
    local v10 = u2.getRecipientUserId(false)
    local triggerOnClose = u2.triggerOnClose
    local v11 = nil
    local v12 = nil

    if GetFFlagCurrencyTransferFocusNavigation() then
        local v13
        v13, v1 = useTransferSheetFocus(triggerOnClose)
        v11 = v13
        v12 = v1
    end

    if not GetFFlagEnableLimitHit2SVUpsell() then
        local failureReason_2 = if not v8 then nil else v8.failureReason
        v1 = false

        if failureReason_2 == FailureReason.ReceiverNotAllowed then
            v1 = not v9 and v10 and v10 ~= 0
        end

        v2 = useUserNameFromUserId(if not v1 then nil else if not v10 then nil else if v10 == 0 then nil else v10)
        local v14 = {u12}

        React.useEffect(
            function() -- Line: 349; upvalues: u12 (val), getBalanceRequest (upval), u2 (val)
                if u12 then
                    return
                end

                ;((getBalanceRequest(nil, u2.getNetworkImpl())):andThen(function(a1) -- Line: 354; upvalues: u2 (upval)
                    u2.setRobuxBalanceAmount(a1)
                    u2.setBalanceReceivedFromApi(true)
                end)):catch(function() -- Line: 358
                end)
            end,
            v14
        )

        v3 = useLocalization(TransferLocalizationKeys.Presets.TransferRobuxErrorSheet)
        local v15 = SignalsReact.useSignalState(u2.getMinimumTransferAmount)
        v14 = SignalsReact.useSignalState(u2.getMaximumTransferAmount)
        local v16 = if not GetFFlagCurrencyTransferUseBackendTransferLimits() then
            GetFIntCurrencyTransferMaxAmount()
        else
            if not v14 then GetFIntCurrencyTransferMaxAmount() else v14
        v4, v5 = getErrorMessageAndButton(failureReason_2, v3, (if not v9 then if not v1 then nil else if not v2 then nil else if v2 == "" then nil else v2 else if v9.targetName then v9.targetName or v9.targetDisplayName else if not v9.targetDisplayName then if not v1 then nil else if not v2 then nil else if v2 == "" then nil else v2 else v9.targetName or v9.targetDisplayName) or "", if not GetFFlagCurrencyTransferUseBackendTransferLimits() then GetFIntCurrencyTransferMinAmount() else if not v15 then GetFIntCurrencyTransferMinAmount() else v15, v16, false)

        return React.createElement(
            Sheet.Root,
            {
                preferCenterSheet = true,
                snapPoints = {useScaledValue(300), 0.5},
                onClose = triggerOnClose,
                ref = v11,
            },
            {
                Header = React.createElement(
                    Sheet.Header,
                    {},
                    {
                        TransferRobuxHeader = React.createElement(
                            TransferRobuxHeader,
                            {titleText = v3.SendRobux or "", robuxBalanceAmount = v7}
                        ),
                    }
                ),
                Content = React.createElement(
                    Sheet.Content,
                    {LayoutOrder = 2},
                    {
                        SheetContentContainer = React.createElement(
                            View,
                            {
                                tag = "col gap-xlarge auto-y size-full-0 align-x-center align-y-center padding-top-xlarge",
                            },
                            {
                                ErrorIconContainer = React.createElement(
                                    View,
                                    {
                                        tag = "size-1200-1200 radius-circle align-x-center align-y-center bg-inverse-emphasis",
                                        LayoutOrder = 1,
                                    },
                                    {
                                        ErrorIcon = React.createElement(
                                            Icon,
                                            {
                                                tag = "content-inverse-emphasis",
                                                name = Enums.IconName.TriangleExclamation,
                                                size = v6.Size.Size_1200,
                                            }
                                        ),
                                    }
                                ),
                                ErrorMessage = React.createElement(
                                    Text,
                                    {
                                        tag = "text-body-large content-emphasis text-align-x-center auto-y text-wrap",
                                        LayoutOrder = 2,
                                        Text = v4,
                                        Size = UDim2.new(1, 0, 0, 0),
                                    }
                                ),
                            }
                        ),
                    }
                ),
                Actions = React.createElement(
                    Sheet.Actions,
                    {LayoutOrder = 3},
                    {
                        React.createElement(
                            View,
                            {tag = "col auto-y align-y-center align-x-center size-full-0 gap-small"},
                            {
                                React.createElement(
                                    View,
                                    {tag = "row auto-y size-full-0 gap-small"},
                                    {
                                        React.createElement(
                                            Button,
                                            {
                                                ref = v12,
                                                text = v5,
                                                onActivated = triggerOnClose,
                                                variant = ButtonVariant.Emphasis,
                                                fillBehavior = FillBehavior.Fill,
                                            }
                                        ),
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end

    local u36 = useDispatch()
    local failureReason = if not v8 then nil else v8.failureReason
    v2 = false

    if failureReason == FailureReason.ReceiverNotAllowed then
        v2 = not v9 and v10 and v10 ~= 0
    end

    v3 = useUserNameFromUserId(if not v2 then nil else if not v10 then nil else if v10 == 0 then nil else v10)
    local isEligibleForElevatedLimitUpsell = if not v8 then false else v8.isEligibleForElevatedLimitUpsell

    if failureReason == FailureReason.TransferDailyLimitExceeded then
        u78 = isEligibleForElevatedLimitUpsell
    else
        u78 = false

        if failureReason == FailureReason.TransferMonthlyLimitExceeded then
            u78 = isEligibleForElevatedLimitUpsell
        end
    end

    local CircleArrowUp = if not u78 then
        Enums.IconName.TriangleExclamation
    else
        Enums.IconName.CircleArrowUp

    local function handleButtonActivated()
        -- Line: 202
        -- upvalues: triggerOnClose (val), u78 (val), u2 (val), TransferOrigination (upval), ContentProvider (upval)
        -- upvalues: WebViewServiceWrapper (upval), u36 (val), NavigateDown (upval), AppPage (upval), UrlBuilder (upval)
        triggerOnClose()

        if u78 then
            if (u2.getTransferOrigination(false)) == TransferOrigination.InExperience then
                local v1 = string.gsub(string.gsub(ContentProvider.BaseUrl:lower(), "/m.", "/www."), "http:", "https:")
                    .. "my/account#!/robux"
                WebViewServiceWrapper.new({title = "Robux", url = v1}):open()

                return
            end

            u36(
                NavigateDown({
                    name = AppPage.SettingsSubPage,
                    detail = UrlBuilder.static.settings.robux(),
                    extraProps = {titleKey = "Feature.AccountSettings.Heading.Tab.Robux"},
                })
            )
        end
    end

    v5 = {u12}

    React.useEffect(
        function() -- Line: 231; upvalues: u12 (val), getBalanceRequest (upval), u2 (val)
            if u12 then
                return
            end

            ;((getBalanceRequest(nil, u2.getNetworkImpl())):andThen(function(a1) -- Line: 236; upvalues: u2 (upval)
                u2.setRobuxBalanceAmount(a1)
                u2.setBalanceReceivedFromApi(true)
            end)):catch(function() -- Line: 240
            end)
        end,
        v5
    )

    local v17 = useLocalization(TransferLocalizationKeys.Presets.TransferRobuxErrorSheet)
    v4 = SignalsReact.useSignalState(u2.getMinimumTransferAmount)
    v5 = SignalsReact.useSignalState(u2.getMaximumTransferAmount)
    local v18 = if not GetFFlagCurrencyTransferUseBackendTransferLimits() then
        GetFIntCurrencyTransferMaxAmount()
    else
        if not v5 then GetFIntCurrencyTransferMaxAmount() else v5
    local v19, v20 = getErrorMessageAndButton(failureReason, v17, (if not v9 then if not v2 then nil else if not v3 then nil else if v3 == "" then nil else v3 else if v9.targetName then v9.targetName or v9.targetDisplayName else if not v9.targetDisplayName then if not v2 then nil else if not v3 then nil else if v3 == "" then nil else v3 else v9.targetName or v9.targetDisplayName) or "", if not GetFFlagCurrencyTransferUseBackendTransferLimits() then GetFIntCurrencyTransferMinAmount() else if not v4 then GetFIntCurrencyTransferMinAmount() else v4, v18, isEligibleForElevatedLimitUpsell)

    return React.createElement(
        Sheet.Root,
        {
            preferCenterSheet = true,
            snapPoints = {useScaledValue(300), 0.5},
            onClose = triggerOnClose,
            ref = v11,
        },
        {
            Header = React.createElement(
                Sheet.Header,
                {},
                {
                    TransferRobuxHeader = React.createElement(
                        TransferRobuxHeader,
                        {titleText = v17.SendRobux or "", robuxBalanceAmount = v7}
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                {LayoutOrder = 2},
                {
                    SheetContentContainer = React.createElement(
                        View,
                        {
                            tag = "col gap-xlarge auto-y size-full-0 align-x-center align-y-center padding-top-xlarge",
                        },
                        {
                            ErrorIconContainer = React.createElement(
                                View,
                                {
                                    tag = "size-1200-1200 radius-circle align-x-center align-y-center bg-inverse-emphasis",
                                    LayoutOrder = 1,
                                },
                                {
                                    ErrorIcon = React.createElement(
                                        Icon,
                                        {
                                            tag = "content-inverse-emphasis",
                                            name = CircleArrowUp,
                                            size = v6.Size.Size_1200,
                                        }
                                    ),
                                }
                            ),
                            ErrorMessage = React.createElement(
                                Text,
                                {
                                    tag = "text-body-large content-emphasis text-align-x-center auto-y text-wrap",
                                    LayoutOrder = 2,
                                    Text = v19,
                                    Size = UDim2.new(1, 0, 0, 0),
                                }
                            ),
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                Sheet.Actions,
                {LayoutOrder = 3},
                {
                    React.createElement(
                        View,
                        {tag = "col auto-y align-y-center align-x-center size-full-0 gap-small"},
                        {
                            React.createElement(
                                View,
                                {tag = "row auto-y size-full-0 gap-small"},
                                {
                                    React.createElement(
                                        Button,
                                        {
                                            ref = v12,
                                            text = v20,
                                            onActivated = handleButtonActivated,
                                            variant = ButtonVariant.Emphasis,
                                            fillBehavior = FillBehavior.Fill,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end