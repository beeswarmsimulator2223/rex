-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetNotificationsExperienceDetailsVariant
-- Decompile time: 1.62 ms

game:DefineFastString("ExperienceDetailsLayer", "PlayerApp.GameDetailsPage")
game:DefineFastString("NotificationsOptInImprovementsFieldName", "enable_edp_notifications_opt_in")

return {getNotificationsVariantFieldName = game:GetFastString("NotificationsOptInImprovementsFieldName")}