-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.RBXClearCommand
-- Decompile time: 0.91 ms

require(script.Parent.types)
return {
    name = script.Name,
    alias = {"/clear", "/cls"},
    clientRun = function(a1, a2, a3, a4) -- Line: 6
        if a4 and a4.messagesStore then
            a4.messagesStore.clearWindowMessages()
            return {key = "", metadata = "Roblox.Clear.Info.Success"}
        end

        return {
            key = "CoreScripts.TextChat.MessageStatus.Warning.Unknown",
            metadata = "Roblox.Clear.Error.ContextNotAvailable",
            args = {},
        }
    end,
}