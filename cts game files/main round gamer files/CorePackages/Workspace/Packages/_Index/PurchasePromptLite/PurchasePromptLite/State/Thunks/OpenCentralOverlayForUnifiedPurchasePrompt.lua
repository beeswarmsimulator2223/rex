-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PurchasePromptLite.PurchasePromptLite.State.Thunks.OpenCentralOverlayForUnifiedPurchasePrompt
-- Decompile time: 0.67 ms

local Parent = script:FindFirstAncestor("PurchasePromptLite").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function(a1) -- Line: 6; upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    return function(a1_2) -- Line: 7; upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val)
        a1_2:dispatch((SetCentralOverlay(CentralOverlayType.UnifiedProductPurchaseModal, a1)))
    end
end