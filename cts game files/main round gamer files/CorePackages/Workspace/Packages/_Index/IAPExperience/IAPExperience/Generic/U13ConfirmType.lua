-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.U13ConfirmType
-- Decompile time: 0.47 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local addRawValueMethodToEnum = require(Parent.Utility.addRawValueMethodToEnum)
local v1 = {
    None = "None",
    U13PaymentModal = "U13PaymentModal",
    U13MonthlyThreshold1Modal = "U13MonthlyThreshold1Modal",
    U13MonthlyThreshold2Modal = "U13MonthlyThreshold2Modal",
    ParentalConsentWarningPaymentModal13To17 = "ParentalConsentWarningPaymentModal13To17",
}
local v2 = require(Parent_2.enumerate)(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2