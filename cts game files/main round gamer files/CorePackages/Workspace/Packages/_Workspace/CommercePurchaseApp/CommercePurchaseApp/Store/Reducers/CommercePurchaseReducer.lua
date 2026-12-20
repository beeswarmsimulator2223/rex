-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Store.Reducers.CommercePurchaseReducer
-- Decompile time: 0.76 ms

local Parent = script:FindFirstAncestor("CommercePurchaseApp").Parent
return (require(Parent.Rodux)).combineReducers({
    commercePurchaseState = require(script.Parent.PromptStateReducer),
    currentToastMessages = (require(Parent.ToastLite)).Reducers.CurrentToastMessagesReducer,
})