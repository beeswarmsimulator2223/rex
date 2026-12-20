-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.mountClientApp.SystemMessages.ChatEnabledSystemMessage
-- Decompile time: 1.23 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local displaySystemMessage = require(ExpChat.displaySystemMessage)
local u15 = if not ExpChatShared.Flags.FFlagExpChatUseUpdatedUserCountStrings then
    "CoreScripts.TextChat.ChatWindow.ChatEnabled.ChatWithOnlinePlayers.V3"
else
    "CoreScripts.TextChat.ChatWindow.ChatEnabled.ChatWithOnlinePlayers.BelowThreshold"

return function(a1) -- Line: 21; upvalues: u15 (val), displaySystemMessage (val); types: a1: table
    local translator = a1.translator
    local defaultSystemTextChannel = a1.defaultSystemTextChannel
    local displayVirtualSystemMessage = a1.displayVirtualSystemMessage

    return function()
        -- Line: 26
        -- upvalues: displayVirtualSystemMessage (val), u15 (upval), displaySystemMessage (upval), translator (val)
        -- upvalues: defaultSystemTextChannel (val)
        if displayVirtualSystemMessage then
            displayVirtualSystemMessage(u15, nil, "👋 Say hi to everyone playing now!")
            return
        end

        displaySystemMessage(u15, nil, "Roblox.ChatEnabled.Info", translator, defaultSystemTextChannel, "👋 Say hi to everyone playing now!")
    end
end