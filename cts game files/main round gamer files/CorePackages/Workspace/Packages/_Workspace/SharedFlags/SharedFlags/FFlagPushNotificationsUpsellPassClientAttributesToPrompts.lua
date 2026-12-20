-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagPushNotificationsUpsellPassClientAttributesToPrompts
-- Decompile time: 0.47 ms

local GetFFlagEnablePushNotificationsUpsellModal = require(script.Parent.GetFFlagEnablePushNotificationsUpsellModal)
return game:DefineFastFlag("PushNotificationsUpsellPassClientAttributesToPrompts", false)
    and GetFFlagEnablePushNotificationsUpsellModal()