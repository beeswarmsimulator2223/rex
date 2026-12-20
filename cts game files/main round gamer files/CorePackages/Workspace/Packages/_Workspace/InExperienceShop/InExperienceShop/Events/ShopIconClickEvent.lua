-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Events.ShopIconClickEvent
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
return {
    eventName = "InExperienceShop_GlobalIconClick",
    throttlingPercentage = 10000,
    description = "EventIngest event fired when the in-experience shop global top-bar icon is clicked.",
    links = "",
    backends = {(require(Parent.LoggingProtocol)).TelemetryBackends.EventIngest},
    lastUpdated = {2026, 7, 6},
}