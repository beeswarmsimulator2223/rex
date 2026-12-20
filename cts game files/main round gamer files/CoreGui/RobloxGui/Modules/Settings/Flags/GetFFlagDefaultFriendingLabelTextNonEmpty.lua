-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.GetFFlagDefaultFriendingLabelTextNonEmpty
-- Decompile time: 0.29 ms

game:DefineFastFlag("DefaultFriendingLabelTextNonEmpty", false)
return function() -- Line: 3
    return game:GetFastFlag("DefaultFriendingLabelTextNonEmpty")
end