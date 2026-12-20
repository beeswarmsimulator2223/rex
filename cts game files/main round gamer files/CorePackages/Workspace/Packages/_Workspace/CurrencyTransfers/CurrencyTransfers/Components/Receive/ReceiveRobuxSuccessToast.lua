-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Receive.ReceiveRobuxSuccessToast
-- Decompile time: 9.26 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local TransferLocalizationKeys = require(CurrencyTransfers.Localization.TransferLocalizationKeys)
local transferLocaleFormat = require(CurrencyTransfers.Localization.transferLocaleFormat)
local SignalsReact = require(Parent.SignalsReact)
local LocalizationService = game:GetService("LocalizationService")
local Foundation = require(Parent.Foundation)
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local Enums = Foundation.Enums
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local handleReceiveComplete = require(CurrencyTransfers.Actions.Receive.handleReceiveComplete)
local useTransferStore = require(CurrencyTransfers.Hooks.useTransferStore)
local formatNumber = require(CurrencyTransfers.Utils.formatNumber)

return function(a1)
    -- Line: 34
    -- upvalues: useLocalization (val), TransferLocalizationKeys (val), useTransferStore (val), SignalsReact (val)
    -- upvalues: formatNumber (val), LocalizationService (val), React (val), transferLocaleFormat (val)
    -- upvalues: handleReceiveComplete (val), Snackbar_DEPRECATED (val), Enums (val)
    -- types: a1: table
    local u5 = useLocalization(TransferLocalizationKeys.Presets.ReceiveRobuxSuccessToast)
    local u7 = useTransferStore()
    local v1 = SignalsReact.useSignalState(u7.getRobuxTransfer)
    local u15 = SignalsReact.useSignalState(u7.getIsAlreadyAccepted)
    local u24 = formatNumber(LocalizationService.RobloxLocaleId, if not v1 then 0 else v1.receivingAmount or v1.transferAmount)
    local useMemo = React.useMemo
    local v2 = {u15, u24, u5.SuccessNotification, u5.AlreadyAcceptedNotification}
    local v3 = useMemo(
        function() -- Line: 44; upvalues: u15 (val), u5 (val), transferLocaleFormat (upval), u24 (val)
            if u15 then
                return u5.AlreadyAcceptedNotification
            end

            return transferLocaleFormat.substituteAmount(u5.SuccessNotification, (tostring(u24)))
        end,
        v2
    )
    local u39 = React.useRef(nil)

    React.useEffect(
        function() -- Line: 55; upvalues: u39 (val), handleReceiveComplete (upval), u7 (val)
            if u39.current then
                task.cancel(u39.current)
            end

            u39.current = task.delay(
                5,
                function() -- Line: 62; upvalues: handleReceiveComplete (upval), u7 (upval)
                    handleReceiveComplete(u7)
                end
            )

            return function() -- Line: 68; upvalues: u39 (upval)
                if u39.current then
                    task.cancel(u39.current)

                    u39.current = nil
                end
            end
        end,
        {}
    )

    return React.createElement(
        Snackbar_DEPRECATED,
        {
            ZIndex = 100,
            title = v3,
            icon = if u15 then
                nil
            else
                {
                    name = Enums.IconName.CircleCheck,
                    variant = Enums.IconVariant.Filled,
                },
            Position = UDim2.new(0.5, 0, 0, 50),
            AnchorPoint = Vector2.new(0.5, 0),
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            onClose = function() -- Line: 89; upvalues: handleReceiveComplete (upval), u7 (val)
                handleReceiveComplete(u7)
            end,
        }
    )
end