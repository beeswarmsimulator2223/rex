-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.ButtonStateReducer
-- Decompile time: 1.10 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local SetButtonState = require(PurchasePrompt.Actions.SetButtonState)
local ButtonState = require(PurchasePrompt.Enums.ButtonState)
local createReducer = Rodux.createReducer
local Enabled = ButtonState.Enabled
local v1 = {}

v1[SetButtonState.name] = function(a1, a2) -- Line: 11
    return a2.state
end

return createReducer(Enabled, v1)