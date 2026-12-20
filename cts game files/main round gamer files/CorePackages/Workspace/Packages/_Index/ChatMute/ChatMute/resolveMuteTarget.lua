-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatMute.ChatMute.resolveMuteTarget
-- Decompile time: 0.26 ms

local resolvePlayerTarget = require(script.Parent.resolvePlayerTarget)
return function(a1, a2) -- Line: 5; upvalues: resolvePlayerTarget (val); types: a1: string?, a2: string
    return resolvePlayerTarget(a1, a2, "CoreScripts.TextChat.Mute.Success")
end