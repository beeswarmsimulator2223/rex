-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.GlobalCommands.GlobalHelpCommand
-- Decompile time: 0.84 ms

require(script.Parent.types)

local u10 = game:DefineFastFlag("ExpChatEnableGlobalOnlineCommand", false)
local EngineFeature = game:GetEngineFeature("ExpChatGlobalUserCountEnabled")

return {
    name = script.Name,
    alias = {"/help"},
    clientRun = function() -- Line: 9; upvalues: EngineFeature (val), u10 (val)
        if EngineFeature and u10 then
            return {
                metadata = "Roblox.GlobalHelp.Info",
                key = {
                    "CoreScripts.TextChat.Help.FirstLine",
                    "CoreScripts.TextChat.Clear.Help.Description",
                    "CoreScripts.TextChat.ChatCommands.Mute.Description",
                    "CoreScripts.TextChat.Online.Help.Description3",
                    "CoreScripts.TextChat.ChatCommands.Unmute.Description",
                },
            }
        end

        return {
            metadata = "Roblox.GlobalHelp.Info",
            key = {
                "CoreScripts.TextChat.Help.FirstLine",
                "CoreScripts.TextChat.ChatCommands.Mute.Description",
                "CoreScripts.TextChat.ChatCommands.Unmute.Description",
                "CoreScripts.TextChat.Clear.Help.Description",
            },
        }
    end,
}