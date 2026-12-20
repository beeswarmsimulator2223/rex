-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.FFlagEnableVoiceChatStorybookFix
-- Decompile time: 0.26 ms

game:DefineFastFlag("EnableVoiceChatStorybookFix", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableVoiceChatStorybookFix")
end