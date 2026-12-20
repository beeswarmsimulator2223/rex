-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.postPurchaseWarningAcknowledge
-- Decompile time: 1.20 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local enumerate = (require(Parent.PurchasePromptDeps)).enumerate
local addRawValueMethodToEnum = require(PurchasePrompt.Utils.addRawValueMethodToEnum)
local u14 = {}
local v1 = {
    None = "None",
    ConfirmedU13PaymentModal = "ConfirmedU13PaymentModal",
    ConfirmedU13MonthlyThreshold1Modal = "ConfirmedU13MonthlyThreshold1Modal",
    ConfirmedU13MonthlyThreshold2Modal = "ConfirmedU13MonthlyThreshold2Modal",
    ConfirmedParentalConsentWarningPaymentModal13To17 = "ConfirmedParentalConsentWarningPaymentModal13To17",
}
u14.UserActionType = enumerate(script.Name, v1)

addRawValueMethodToEnum(u14.UserActionType, v1)

function u14.Post(a1, a2) -- Line: 21; upvalues: u14 (val); types: a2: string
    return a1.postPurchaseWarningAcknowledge((u14.UserActionType.toRawValue(a2)))
end

return u14