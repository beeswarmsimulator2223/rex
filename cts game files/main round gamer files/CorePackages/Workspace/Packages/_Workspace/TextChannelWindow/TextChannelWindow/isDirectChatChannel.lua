-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.isDirectChatChannel
-- Decompile time: 0.68 ms

local SharedFlags = require(script:FindFirstAncestor("TextChannelWindow").Parent.SharedFlags)
local FFlagExpChatWhisperSetDirectChatRequester = SharedFlags.FFlagExpChatWhisperSetDirectChatRequester
local FFlagExpChatIgnoreWhisperNameForDirectChat = SharedFlags.FFlagExpChatIgnoreWhisperNameForDirectChat

return function(a1)
    -- Line: 16
    -- upvalues: FFlagExpChatWhisperSetDirectChatRequester (val), FFlagExpChatIgnoreWhisperNameForDirectChat (val)
    -- types: a1: userdata
    if FFlagExpChatWhisperSetDirectChatRequester and FFlagExpChatIgnoreWhisperNameForDirectChat then
        return a1.DirectChatRequester ~= nil
    end

    if string.sub(a1.Name, 1, 10) == "RBXWhisper" then
        return true
    end

    return a1.DirectChatRequester ~= nil
end