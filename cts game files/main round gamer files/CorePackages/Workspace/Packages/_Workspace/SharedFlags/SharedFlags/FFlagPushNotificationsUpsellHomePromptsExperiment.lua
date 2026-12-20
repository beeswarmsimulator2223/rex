-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagPushNotificationsUpsellHomePromptsExperiment
-- Decompile time: 0.68 ms

local FFlagPushNotificationsUpsellPassClientAttributesToPrompts_2 = require(script.Parent.FFlagPushNotificationsUpsellPassClientAttributesToPrompts)
return game:DefineFastFlag("PushNotificationsUpsellHomePromptsExperiment", false)
    and FFlagPushNotificationsUpsellPassClientAttributesToPrompts_2