-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Telemetry.reportPurchasePromptNonCollectiblePurchase
-- Decompile time: 1.86 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local u9 = {
    eventName = "PurchasePromptNonCollectiblePurchase",
    description = "Counts confirmed asset and bundle purchases sent to MarketplaceService:PerformPurchase without a collectible item id, so the engine buys them through the legacy economy endpoint.",
    links = "https://roblox.atlassian.net/browse/CLI-220689",
}
u9.backends = {LoggingProtocol.TelemetryBackends.Counter}
u9.lastUpdated = {2026, 10, 1}
local u17 = {}

for i, j in Enum.AvatarAssetType:GetEnumItems() do
    u17[j.Value] = true
end

return function(a1, a2) -- Line: 25; upvalues: u17 (val), LoggingProtocol (val), u9 (val); types: a2: table
    if a1 ~= Enum.InfoType.Asset then
        if a1 == Enum.InfoType.Bundle then
            LoggingProtocol.default:logRobloxTelemetryCounter(
                u9,
                1,
                {infoType = "Bundle"}
            )
        end

        return
    end

    if not u17[a2.assetTypeId] then
        return
    end

    LoggingProtocol.default:logRobloxTelemetryCounter(
        u9,
        1,
        {
            infoType = "Asset",
            assetTypeId = tostring(a2.assetTypeId),
            productType = a2.productType or "",
        }
    )
end