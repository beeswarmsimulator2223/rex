-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Send.InsufficientBalanceSheet
-- Decompile time: 12.76 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local TransferLocalizationKeys = require(CurrencyTransfers.Localization.TransferLocalizationKeys)
local transferLocaleFormat = require(CurrencyTransfers.Localization.transferLocaleFormat)
local LocalizationService = game:GetService("LocalizationService")
local WebViewServiceWrapper = require(CurrencyTransfers.Utils.WebViewServiceWrapper)
local PurchaseRobuxConstants = require(CurrencyTransfers.Constants.PurchaseRobuxConstants)
local TransferOrigination = require(CurrencyTransfers.Enums.TransferOrigination)
local getBalanceAfterPurchaseWebview = require(CurrencyTransfers.NetworkRequests.getBalanceAfterPurchaseWebview)
local PromptState = require(CurrencyTransfers.Enums.PromptState)
local setTransferPromptState = require(CurrencyTransfers.Actions.Send.setTransferPromptState)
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
local TransferRobuxHeader = require(CurrencyTransfers.Components.Generic.TransferRobuxHeader)
local useTransferStore = require(CurrencyTransfers.Hooks.useTransferStore)
local formatNumber = require(CurrencyTransfers.Utils.formatNumber)
local GetFFlagCurrencyTransferFocusNavigation = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFocusNavigation)
local useTransferSheetFocus = require(CurrencyTransfers.Hooks.useTransferSheetFocus)

return function(a1)
    -- Line: 46
    -- upvalues: useTransferStore (val), useTokens (val), useLocalization (val), TransferLocalizationKeys (val)
    -- upvalues: SignalsReact (val), React (val), formatNumber (val), LocalizationService (val)
    -- upvalues: transferLocaleFormat (val), PurchaseRobuxConstants (val), WebViewServiceWrapper (val)
    -- upvalues: TransferOrigination (val), setTransferPromptState (val), PromptState (val)
    -- upvalues: getBalanceAfterPurchaseWebview (val), GetFFlagCurrencyTransferFocusNavigation (val)
    -- upvalues: useTransferSheetFocus (val), Sheet (val), useScaledValue (val), TransferRobuxHeader (val), View (val)
    -- upvalues: Icon (val), Enums (val), Text (val), Button (val), ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local u2 = useTransferStore()
    local v1 = useTokens()
    local u9 = useLocalization(TransferLocalizationKeys.Presets.InsufficientBalanceSheet)
    local v2 = SignalsReact.useSignalState(u2.getRobuxBalanceAmount) or 0
    local u18 = React.useRef(0)
    local u33 = formatNumber(LocalizationService.RobloxLocaleId, (math.max(0, ((SignalsReact.useSignalState(u2.getSelectedAmount)) or 0 or 0) - v2)))
    local useMemo = React.useMemo
    local v3 = {u33, u9.InsufficientBalance}
    local v4 = useMemo(
        function() -- Line: 55; upvalues: transferLocaleFormat (upval), u9 (val), u33 (val)
            return transferLocaleFormat.substituteAmount(u9.InsufficientBalance or "", (tostring(u33)))
        end,
        v3
    )

    local function handleClose()
        -- Line: 96
        -- upvalues: u2 (val), TransferOrigination (upval), setTransferPromptState (upval), PromptState (upval)
        if (u2.getTransferOrigination(false)) == TransferOrigination.InExperience then
            u2.triggerOnClose()
            return
        end

        setTransferPromptState(u2, PromptState.TransferInput)
    end

    local v5 = nil
    local v6 = nil

    if GetFFlagCurrencyTransferFocusNavigation() then
        local v7, v8 = useTransferSheetFocus(handleClose)
        v5 = v7
        v6 = v8
    end

    return React.createElement(
        Sheet.Root,
        {
            preferCenterSheet = true,
            snapPoints = {useScaledValue(300), 0.5},
            onClose = handleClose,
            ref = v5,
        },
        {
            Header = React.createElement(
                Sheet.Header,
                {},
                {
                    TransferRobuxHeader = React.createElement(
                        TransferRobuxHeader,
                        {titleText = u9.SendRobux, robuxBalanceAmount = v2}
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
                                            ref = v6,
                                            text = u9.BuyRobux or "Buy",
                                            onActivated = function()
                                                -- Line: 59
                                                -- upvalues: u2 (val), PurchaseRobuxConstants (upval)
                                                -- upvalues: WebViewServiceWrapper (upval), TransferOrigination (upval)
                                                -- upvalues: setTransferPromptState (upval), PromptState (upval)
                                                -- upvalues: u18 (val), getBalanceAfterPurchaseWebview (upval)
                                                local u3 = u2.getTransferOrigination(false)
                                                local v1 = PurchaseRobuxConstants.getPurchaseRobuxUrl()
                                                local PURCHASE_ROBUX_WEBVIEW_TITLE = PurchaseRobuxConstants.PURCHASE_ROBUX_WEBVIEW_TITLE

                                                WebViewServiceWrapper.new({
                                                    url = v1,
                                                    title = PURCHASE_ROBUX_WEBVIEW_TITLE,
                                                    closeCallback = function()
                                                        -- Line: 66
                                                        -- upvalues: u3 (val), TransferOrigination (upval)
                                                        -- upvalues: setTransferPromptState (upval), u2 (upval)
                                                        -- upvalues: PromptState (upval), u18 (upval)
                                                        -- upvalues: getBalanceAfterPurchaseWebview (upval)
                                                        local function applyPromptAfterBalance()
                                                            -- Line: 67
                                                            -- upvalues: u3 (upval), TransferOrigination (upval)
                                                            -- upvalues: setTransferPromptState (upval), u2 (upval)
                                                            -- upvalues: PromptState (upval)
                                                            if u3 == TransferOrigination.InExperience then
                                                                setTransferPromptState(u2, PromptState.TransferConfirm)
                                                                return
                                                            end

                                                            setTransferPromptState(u2, PromptState.TransferInput)
                                                        end

                                                        u18.current = u18.current + 1
                                                        local current = u18.current

                                                        ;((getBalanceAfterPurchaseWebview(nil, u2.getNetworkImpl())):andThen(function(a1)
                                                            -- Line: 77
                                                            -- upvalues: u18 (upval), current (val), u2 (upval)
                                                            -- upvalues: u3 (upval), TransferOrigination (upval)
                                                            -- upvalues: setTransferPromptState (upval)
                                                            -- upvalues: PromptState (upval)
                                                            if u18.current ~= current then
                                                                return
                                                            end

                                                            u2.setRobuxBalanceAmount(a1)
                                                            u2.setBalanceReceivedFromApi(true)

                                                            if u3 == TransferOrigination.InExperience then
                                                                setTransferPromptState(u2, PromptState.TransferConfirm)
                                                                return
                                                            end

                                                            setTransferPromptState(u2, PromptState.TransferInput)
                                                        end)):catch(function(a1)
                                                            -- Line: 85
                                                            -- upvalues: u18 (upval), current (val), u3 (upval)
                                                            -- upvalues: TransferOrigination (upval)
                                                            -- upvalues: setTransferPromptState (upval), u2 (upval)
                                                            -- upvalues: PromptState (upval)
                                                            if u18.current ~= current then
                                                                return
                                                            end

                                                            if u3 == TransferOrigination.InExperience then
                                                                setTransferPromptState(u2, PromptState.TransferConfirm)
                                                                return
                                                            end

                                                            setTransferPromptState(u2, PromptState.TransferInput)
                                                        end)
                                                    end,
                                                }):open()
                                            end,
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