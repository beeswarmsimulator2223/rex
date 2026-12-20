-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagDisplayChannelNameOnErrorPrompt
-- Decompile time: 0.22 ms

game:DefineFastFlag("DisplayChannelNameOnErrorPrompt", false)
return function() -- Line: 3
    return game:GetFastFlag("DisplayChannelNameOnErrorPrompt")
end