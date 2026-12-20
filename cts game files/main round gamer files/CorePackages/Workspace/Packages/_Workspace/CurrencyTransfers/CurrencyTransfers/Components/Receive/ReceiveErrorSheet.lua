-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Receive.ReceiveErrorSheet
-- Decompile time: 10.87 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local getTransferRequestByIdRequest = require(CurrencyTransfers.NetworkRequests.getTransferRequestByIdRequest)
local useUserNameFromUserId = require(CurrencyTransfers.Hooks.useUserNameFromUserId)
local TransferLocalizationKeys = require(CurrencyTransfers.Localization.TransferLocalizationKeys)
local transferLocaleFormat = require(CurrencyTransfers.Localization.transferLocaleFormat)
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
local useTransferStore = require(CurrencyTransfers.Hooks.useTransferStore)

local function getErrorMessageAndButton(a1, a2, a3)
    -- Line: 38
    -- upvalues: FailureReason (val), transferLocaleFormat (val)
    -- types: a2: table, a3: string?
    local AccountDisabled

    if not a1 then
        return a2.GenericError, a2.TryAgain
    end

    local OK = a2.OK

    if a1 == FailureReason.TransferDisabledForUser then
        AccountDisabled = a2.AccountDisabled
    elseif a1 ~= FailureReason.TransferExpired then
        AccountDisabled = a2.GenericError
        OK = a2.TryAgain
    else
        AccountDisabled = transferLocaleFormat.substituteUsername(a2.TransferExpired, (tostring(a3)))
    end

    return AccountDisabled, OK
end

local GetFFlagCurrencyTransferFocusNavigation = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFocusNavigation)
local useTransferSheetFocus = require(CurrencyTransfers.Hooks.useTransferSheetFocus)

return function(a1)
    -- Line: 67
    -- upvalues: useTransferStore (val), useTokens (val), SignalsReact (val), FailureReason (val), React (val)
    -- upvalues: getTransferRequestByIdRequest (val), useUserNameFromUserId (val), useLocalization (val)
    -- upvalues: TransferLocalizationKeys (val), transferLocaleFormat (val)
    -- upvalues: GetFFlagCurrencyTransferFocusNavigation (val), useTransferSheetFocus (val), Sheet (val)
    -- upvalues: useScaledValue (val), View (val), Icon (val), Enums (val), Text (val), Button (val)
    -- upvalues: ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local GenericError, TryAgain, failureReason
    local u2 = useTransferStore()
    local v1 = useTokens()
    local v2 = SignalsReact.useSignalState(u2.getErrorTransferModel)
    local u12 = SignalsReact.useSignalState(u2.getSender)
    local u16 = SignalsReact.useSignalState(u2.getRobuxTransfer)
    local u20 = SignalsReact.useSignalState(u2.getTransferRequestId)
    local triggerOnClose = u2.triggerOnClose
    local u28 = (if not v2 then nil else v2.failureReason) == FailureReason.TransferExpired
    local v3 = {u28, u20, u12, u16}

    React.useEffect(
        function()
            -- Line: 84
            -- upvalues: u28 (val), u12 (val), u16 (val), u20 (val), getTransferRequestByIdRequest (upval), u2 (val)
            if u28 and not u12 then
                if u16 and u16.sender then
                    return
                end

                if u20 then
                    ((getTransferRequestByIdRequest(
                        {transferRequestId = u20},
                        nil,
                        u2.getNetworkImpl()
                    )):andThen(function(a1) -- Line: 94; upvalues: u2 (upval)
                        if a1 and a1.transfer and a1.transfer.sender then
                            u2.setSender(a1.transfer.sender)
                        end
                    end)):catch(function() -- Line: 99
                    end)
                end
            end
        end,
        v3
    )

    local sender = u12 or u16 and u16.sender or nil
    local targetId = if not sender then nil else sender.targetId
    v3 = useUserNameFromUserId(if not u28 then nil else if not targetId then nil else if targetId == 0 then nil else targetId)
    local targetName = if not sender then
        if not u28 then nil else if not v3 then nil else if v3 == "" then nil else v3
    else
        if sender.targetName then
            sender.targetName or sender.targetDisplayName
        else
            if not sender.targetDisplayName then
                if not u28 then nil else if not v3 then nil else if v3 == "" then nil else v3
            else
                sender.targetName or sender.targetDisplayName
    local v4 = useLocalization(TransferLocalizationKeys.Presets.ReceiveErrorSheet)

    if failureReason then
        local AccountDisabled
        local OK = v4.OK

        if failureReason == FailureReason.TransferDisabledForUser then
            AccountDisabled = v4.AccountDisabled
        elseif failureReason ~= FailureReason.TransferExpired then
            AccountDisabled = v4.GenericError
            OK = v4.TryAgain
        else
            AccountDisabled = transferLocaleFormat.substituteUsername(v4.TransferExpired, (tostring(targetName)))
        end

        GenericError = AccountDisabled
        TryAgain = OK
    else
        GenericError = v4.GenericError
        TryAgain = v4.TryAgain
    end

    local v5 = nil
    local v6 = nil

    if GetFFlagCurrencyTransferFocusNavigation() then
        local v7, v8 = useTransferSheetFocus(triggerOnClose)
        v5 = v7
        v6 = v8
    end

    return React.createElement(
        Sheet.Root,
        {
            preferCenterSheet = true,
            snapPoints = {useScaledValue(300), 0.5},
            onClose = triggerOnClose,
            ref = v5,
        },
        {
            Content = React.createElement(
                Sheet.Content,
                {LayoutOrder = 1},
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
                                            size = v1.Size.Size_1200,
                                        }
                                    ),
                                }
                            ),
                            ErrorMessage = React.createElement(
                                Text,
                                {
                                    tag = "text-body-large content-emphasis text-align-x-center auto-y text-wrap",
                                    LayoutOrder = 2,
                                    Text = GenericError,
                                    Size = UDim2.new(1, 0, 0, 0),
                                }
                            ),
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                Sheet.Actions,
                {LayoutOrder = 2},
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
                                            ref = v6,
                                            text = TryAgain,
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