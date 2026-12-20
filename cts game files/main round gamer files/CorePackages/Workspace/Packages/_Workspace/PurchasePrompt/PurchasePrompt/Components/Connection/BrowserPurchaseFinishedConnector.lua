-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.BrowserPurchaseFinishedConnector
-- Decompile time: 1.87 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local GuiService = game:GetService("GuiService")
local Roact = (require(Parent.PurchasePromptDeps)).Roact
local retryAfterUpsell = require(PurchasePrompt.Thunks.retryAfterUpsell)
local connectToStore = require(PurchasePrompt.connectToStore)
local ExternalEventConnection = require(script.Parent.ExternalEventConnection)

return (connectToStore(
    nil,
    function(a1) -- Line: 31; upvalues: retryAfterUpsell (val)
        return {
            onBrowserWindowClosed = function() -- Line: 33; upvalues: a1 (val), retryAfterUpsell (upval)
                a1(retryAfterUpsell())
            end,
        }
    end
)(function(a1) -- Line: 17; upvalues: Roact (val), ExternalEventConnection (val), GuiService (val)
    return Roact.createElement(
        ExternalEventConnection,
        {event = GuiService.BrowserWindowClosed, callback = a1.onBrowserWindowClosed}
    )
end))