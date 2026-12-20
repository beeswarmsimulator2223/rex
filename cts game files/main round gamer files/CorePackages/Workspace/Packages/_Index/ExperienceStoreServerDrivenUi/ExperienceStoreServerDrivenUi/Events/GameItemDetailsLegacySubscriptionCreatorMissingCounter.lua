-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Events.GameItemDetailsLegacySubscriptionCreatorMissingCounter
-- Decompile time: 0.58 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local FIntGameItemDetailsTelemetryThrottleHundredthsPercent = require(ExperienceStoreServerDrivenUi.Flags.FIntGameItemDetailsTelemetryThrottleHundredthsPercent)

return {
    eventName = "GameItemDetails_LegacySubscription_CreatorMissing",
    description = "Counter incremented when the game item details experiment's control group opens SubscriptionPurchase for a subscription whose creator isn't hydrated on the entry surface, so the page shows a blank provider name. The creator comes from the universe's creatorType and creatorId plus the creator store. A rise means the entry surface stopped hydrating the universe or its creator.",
    links = "",
    backends = {LoggingProtocol.TelemetryBackends.Counter},
    lastUpdated = {2026, 11, 18},
    throttlingPercentage = FIntGameItemDetailsTelemetryThrottleHundredthsPercent,
}