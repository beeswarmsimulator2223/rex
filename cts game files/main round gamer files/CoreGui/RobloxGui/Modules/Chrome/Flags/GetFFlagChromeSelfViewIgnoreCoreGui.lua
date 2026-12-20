-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Flags.GetFFlagChromeSelfViewIgnoreCoreGui
-- Decompile time: 0.26 ms

game:DefineFastFlag("ChromeSelfViewIgnoreCoreGui", false)
return function() -- Line: 3
    return game:GetFastFlag("ChromeSelfViewIgnoreCoreGui")
end