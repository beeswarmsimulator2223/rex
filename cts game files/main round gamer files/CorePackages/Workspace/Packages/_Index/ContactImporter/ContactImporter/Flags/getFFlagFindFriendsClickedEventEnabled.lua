-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Flags.getFFlagFindFriendsClickedEventEnabled
-- Decompile time: 0.32 ms

game:DefineFastFlag("FindFriendsClickedEventEnabled", false)
return function() -- Line: 3
    return game:GetFastFlag("FindFriendsClickedEventEnabled")
end