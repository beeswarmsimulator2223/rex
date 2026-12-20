-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.isLocalUserInTextChannel
-- Decompile time: 0.47 ms

local findLocalTextSource = require(script.Parent.findLocalTextSource)
return function(a1, a2) -- Line: 6; upvalues: findLocalTextSource (val); types: a1: userdata?, a2: string
    return findLocalTextSource(a1, a2) ~= nil
end