-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagNotificationsForceEnableEDPDiscoverability
-- Decompile time: 0.49 ms

game:DefineFastFlag("NotificationsForceEnableEDPDiscoverability", false)
return function() -- Line: 3
    return game:GetFastFlag("NotificationsForceEnableEDPDiscoverability")
end