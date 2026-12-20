-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.enablePushNotifications
-- Decompile time: 0.84 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local HttpService = game:GetService("HttpService")
local Parent = VirtualEvents.Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1) -- Line: 8; upvalues: UrlBuilder (val), HttpService (val)
    return a1(
        UrlBuilder.fromString("apis:virtual-events/v1/notifications/preferences")(),
        "POST",
        {postBody = HttpService:JSONEncode({isEnabled = true})}
    )
end