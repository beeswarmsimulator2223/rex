-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.GamepadEnabledReducer
-- Decompile time: 1.92 ms

local UserInputService = game:GetService("UserInputService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = require(Parent.PurchasePromptDeps).Rodux
local SetGamepadEnabled = require(PurchasePrompt.Actions.SetGamepadEnabled)
local v1 = true

if (UserInputService:GetPlatform()) ~= Enum.Platform.XBoxOne then
    v1 = true

    if (UserInputService:GetPlatform()) ~= Enum.Platform.PS4 then
        v1 = (UserInputService:GetPlatform()) == Enum.Platform.PS5
    end
end

local createReducer = Rodux.createReducer
local v2 = {}

v2[SetGamepadEnabled.name] = function(a1, a2) -- Line: 15
    return a2.enabled
end

return (createReducer(v1, v2))