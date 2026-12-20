-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NotificationsOrchestrator.NotificationsOrchestrator.Stores.GetNotificationsStore
-- Decompile time: 0.50 ms

local NotificationsOrchestrator = script:FindFirstAncestor("NotificationsOrchestrator")
return (require(NotificationsOrchestrator.Parent.Signals)).createComputed((require(NotificationsOrchestrator.Internal.createNotificationsStore)))