-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PurchasePromptLite.PurchasePromptLite.Events.PurchaseEvents
-- Decompile time: 0.31 ms

local BindableEvent = Instance.new("BindableEvent")
return {
    purchaseCompletedEvent = BindableEvent.Event,
    firePurchaseCompleted = function() -- Line: 15; upvalues: BindableEvent (val)
        BindableEvent:Fire()
    end,
}