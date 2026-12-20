-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Flags.getFFlagDebugAppChat
-- Decompile time: 0.34 ms

game:DefineFastFlag("DebugAppChat", false)
return function() -- Line: 3
    return game:GetFastFlag("DebugAppChat")
end