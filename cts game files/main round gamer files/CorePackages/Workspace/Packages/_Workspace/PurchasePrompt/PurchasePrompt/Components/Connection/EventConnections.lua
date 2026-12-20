-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.EventConnections
-- Decompile time: 3.46 ms

local UserInputService = game:GetService("UserInputService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Roact = (require(Parent.PurchasePromptDeps)).Roact
local UpsellFlow = require(PurchasePrompt.Enums.UpsellFlow)
local getUpsellFlow = require(PurchasePrompt.NativeUpsell.getUpsellFlow)
local MarketplaceServiceEventConnector = require(script.Parent.MarketplaceServiceEventConnector)
local InputTypeManager = require(script.Parent.InputTypeManager)
local BrowserPurchaseFinishedConnector = require(script.Parent.BrowserPurchaseFinishedConnector)
local NativePurchaseFinishedConnector = require(script.Parent.NativePurchaseFinishedConnector)

return function()
    -- Line: 20
    -- upvalues: getUpsellFlow (val), UserInputService (val), UpsellFlow (val), Roact (val)
    -- upvalues: BrowserPurchaseFinishedConnector (val), NativePurchaseFinishedConnector (val)
    -- upvalues: MarketplaceServiceEventConnector (val), InputTypeManager (val)
    local v1 = nil
    local v2 = getUpsellFlow(UserInputService:GetPlatform())

    if v2 == UpsellFlow.Web then
        v1 = Roact.createElement(BrowserPurchaseFinishedConnector)
    elseif v2 == UpsellFlow.Mobile then
        v1 = Roact.createElement(NativePurchaseFinishedConnector)
    end

    local v3 = (UserInputService:GetPlatform()) ~= Enum.Platform.XBoxOne
    local createElement = Roact.createElement
    local v4 = {
        MarketPlaceServiceEventConnector = Roact.createElement(MarketplaceServiceEventConnector),
    }
    v4.InputTypeManager = v3 and Roact.createElement(InputTypeManager) or nil
    v4.UpsellFinishedConnector = v1

    return createElement(
        "Folder",
        {},
        v4
    )
end