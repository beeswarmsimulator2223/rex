-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.utils.reportEvent
-- Decompile time: 3.65 ms

return function(a1, a2) -- Line: 1; types: a2: table?
    a1:sendEventDeferred("StreamNotification", "StreamNotificationClientEvent", a2)
end