-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagNotificationsComplianceShouldRestrictStream
-- Decompile time: 0.85 ms

game:DefineFastFlag("NotificationsComplianceShouldRestrictStream", false)
return function() -- Line: 3
    return game:GetFastFlag("NotificationsComplianceShouldRestrictStream")
end