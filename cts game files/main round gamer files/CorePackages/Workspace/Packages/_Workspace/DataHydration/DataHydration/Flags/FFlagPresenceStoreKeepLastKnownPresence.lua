-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Flags.FFlagPresenceStoreKeepLastKnownPresence
-- Decompile time: 0.34 ms

return game:DefineFastFlag("PresenceStoreKeepLastKnownPresence", false)
    and require(script.Parent.FFlagPresenceStoreRefetchOnClear)