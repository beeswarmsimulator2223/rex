-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.getFFlagExpChatUseChatMuteStore
-- Decompile time: 0.41 ms

local Parent = (script:FindFirstAncestor("TextChannelWindow")).Parent
local SharedFlags = require(Parent.SharedFlags)

return function() -- Line: 5; upvalues: SharedFlags (val)
    return SharedFlags.FFlagExpChatUseChatMuteStore
end