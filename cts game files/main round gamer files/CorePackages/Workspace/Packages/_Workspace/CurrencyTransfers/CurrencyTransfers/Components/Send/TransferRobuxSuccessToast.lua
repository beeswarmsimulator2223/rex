-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Send.TransferRobuxSuccessToast
-- Decompile time: 3.68 ms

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
local handleTransferComplete = require(CurrencyTransfers.Actions.Send.handleTransferComplete)
local useTransferStore = require(CurrencyTransfers.Hooks.useTransferStore)
local formatNumber = require(CurrencyTransfers.Utils.formatNumber)

return function(a1)
    -- Line: 31
    -- upvalues: useLocalization (val), TransferLocalizationKeys (val), useTransferStore (val), SignalsReact (val)
    -- upvalues: formatNumber (val), LocalizationService (val), React (val), transferLocaleFormat (val)
    -- upvalues: handleTransferComplete (val), Snackbar_DEPRECATED (val), Enums (val)
    -- types: a1: table
    local u5 = useLocalization(TransferLocalizationKeys.Presets.TransferRobuxSuccessToast)
    local u7 = useTransferStore()
    local v1 = SignalsReact.useSignalState(u7.getSelectedAmount)
    local u17 = if not v1 then "0" else formatNumber(LocalizationService.RobloxLocaleId, v1)
    local useMemo = React.useMemo
    local v2 = {u17, u5.SuccessNotification}
    local v3 = useMemo(
        function() -- Line: 40; upvalues: transferLocaleFormat (upval), u5 (val), u17 (val)
            return transferLocaleFormat.substituteAmount(u5.SuccessNotification, (tostring(u17)))
        end,
        v2
    )
    local u30 = React.useRef(nil)

    React.useEffect(
        function() -- Line: 46; upvalues: u30 (val), handleTransferComplete (upval), u7 (val)
            if u30.current then
                task.cancel(u30.current)
            end

            u30.current = task.delay(
                5,
                function() -- Line: 53; upvalues: handleTransferComplete (upval), u7 (upval)
                    handleTransferComplete(u7)
                end
            )

            return function() -- Line: 59; upvalues: u30 (upval)
                if u30.current then
                    task.cancel(u30.current)

                    u30.current = nil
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
            icon = {
                name = Enums.IconName.CircleCheck,
                variant = Enums.IconVariant.Filled,
            },
            Position = UDim2.new(0.5, 0, 0, 50),
            AnchorPoint = Vector2.new(0.5, 0),
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            onClose = function() -- Line: 81; upvalues: handleTransferComplete (upval), u7 (val)
                handleTransferComplete(u7)
            end,
        }
    )
end