-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Hooks.useBenefitStatusReceivedListenerEffect
-- Decompile time: 3.62 ms

local CommerceService = game:GetService("CommerceService")
local Parent = script:FindFirstAncestor("CommercePurchaseApp").Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ToastRodux = require(Parent.ToastRodux)
local ToastType = ToastRodux.Enums.ToastType
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage

return function()
    -- Line: 13
    -- upvalues: useDispatch (val), useLocalization (val), React (val), CommerceService (val), ToastType (val)
    -- upvalues: SetCurrentToastMessage (val)
    local u1 = useDispatch()
    local u4 = useLocalization({
        granted = "CoreScripts.CommercePurchasePrompt.SuccessToast.Granted",
        pending = "CoreScripts.CommercePurchasePrompt.SuccessToast.GrantPending",
    })
    local v1 = {u1, u4}

    React.useEffect(
        function()
            -- Line: 19
            -- upvalues: u1 (val), CommerceService (upval), ToastType (upval), u4 (val), SetCurrentToastMessage (upval)
            local u8 = nil

            if u1 then
                u8 = CommerceService.BenefitStatusReceived:Connect(function(a1)
                    -- Line: 22
                    -- upvalues: ToastType (upval), u4 (upval), u1 (upval), SetCurrentToastMessage (upval)
                    local v1 = if not a1 then
                        {toastType = ToastType.NetworkingError, toastTitle = u4.pending}
                    else
                        {
                            toastType = ToastType.SuccessConfirmation,
                            toastTitle = u4.granted,
                        }
                    u1(SetCurrentToastMessage(v1))
                end)
            end

            return function() -- Line: 29; upvalues: u8 (ref)
                if u8 then
                    u8:Disconnect()

                    u8 = nil
                end
            end
        end,
        v1
    )
end