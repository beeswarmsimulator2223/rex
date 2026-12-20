-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseSuccess.BulkPurchaseSuccess
-- Decompile time: 0.83 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AlertPrompt = require(BulkPurchaseApp.Components.AlertPrompt)

return function(a1) -- Line: 13; upvalues: useLocalization (val), React (val), AlertPrompt (val); types: a1: table
    local v1 = useLocalization({
        title = "CoreScripts.BulkPurchasePrompt.SuccessPrompt.Heading",
        bodyText = "CoreScripts.BulkPurchasePrompt.SuccessPrompt.Body",
        dismissCTA = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.DismissCTA",
    })
    return React.createElement(
        AlertPrompt,
        {
            title = v1.title,
            bodyText = v1.bodyText:gsub("{.*}", (tostring(a1.itemCount))),
            dismissCTA = v1.dismissCTA,
            onDismiss = a1.onDismiss,
        }
    )
end