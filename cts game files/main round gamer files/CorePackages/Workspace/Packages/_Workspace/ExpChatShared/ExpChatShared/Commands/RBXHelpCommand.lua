-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.RBXHelpCommand
-- Decompile time: 1.67 ms

require(script.Parent.types)

local EngineFeature = game:GetEngineFeature("ExpChatLocalUserCountEnabled")
local u15 = game:DefineFastFlag("ExpChatEnableVirtualLocalOnlineCommand", false)

return {
    name = script.Name,
    alias = {"/help", "/?"},
    clientRun = function() -- Line: 9; upvalues: EngineFeature (val), u15 (val)
        if EngineFeature and u15 then
            return {
                metadata = "Roblox.Help.Info",
                key = {
                    "CoreScripts.TextChat.Help.FirstLine",
                    "CoreScripts.TextChat.Clear.Help.Description",
                    "InGame.UnknownNamespace.GameChat_ChatCommandsTeller_MuteCommand",
                    "CoreScripts.TextChat.Online.Help.Description3",
                    "InGame.UnknownNamespace.GameChat_ChatCommandsTeller_TeamCommand",
                    "InGame.UnknownNamespace.GameChat_ChatCommandsTeller_UnMuteCommand",
                    "InGame.UnknownNamespace.GameChat_ChatCommandsTeller_WhisperCommand",
                },
            }
        end

        return {
            metadata = "Roblox.Help.Info",
            key = {
                "CoreScripts.TextChat.Help.FirstLine",
                "InGame.UnknownNamespace.GameChat_ChatCommandsTeller_WhisperCommand",
                "InGame.UnknownNamespace.GameChat_ChatCommandsTeller_TeamCommand",
                "InGame.UnknownNamespace.GameChat_ChatCommandsTeller_MuteCommand",
                "InGame.UnknownNamespace.GameChat_ChatCommandsTeller_UnMuteCommand",
                "CoreScripts.TextChat.Clear.Help.Description",
            },
        }
    end,
}