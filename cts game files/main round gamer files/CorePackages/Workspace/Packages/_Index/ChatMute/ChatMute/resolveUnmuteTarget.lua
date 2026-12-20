-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatMute.ChatMute.resolveUnmuteTarget
-- Decompile time: 0.41 ms

local resolvePlayerTarget = require(script.Parent.resolvePlayerTarget)
return function(a1, a2) -- Line: 5; upvalues: resolvePlayerTarget (val); types: a1: string?, a2: string
    return resolvePlayerTarget(a1, a2, "CoreScripts.TextChat.Unmute.Success")
end