-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Flags.getFFlagEnableStandaloneAppChat
-- Decompile time: 0.52 ms

game:DefineFastFlag("EnableStandaloneAppChat", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableStandaloneAppChat")
end