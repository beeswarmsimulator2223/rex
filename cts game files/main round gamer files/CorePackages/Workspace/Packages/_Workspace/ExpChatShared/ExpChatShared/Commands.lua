-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands
-- Decompile time: 3.05 ms

local RBXConsoleCommand = require(script.RBXConsoleCommand)
local RBXHelpCommand = require(script.RBXHelpCommand)
local RBXMuteCommand = require(script.RBXMuteCommand)
local RBXUnmuteCommand = require(script.RBXUnmuteCommand)
local RBXVersionCommand = require(script.RBXVersionCommand)
local RBXEmoteCommand = require(script.RBXEmoteCommand)
local RBXTeamCommand = require(script.RBXTeamCommand)
local RBXWhisperCommand = (require(script.Whisper)).RBXWhisperCommand
local RBXClearCommand = require(script.RBXClearCommand)
local RBXOnlineCommand = require(script.RBXOnlineCommand)
local EngineFeature = game:GetEngineFeature("ExpChatLocalUserCountEnabled")
local u51 = game:DefineFastFlag("ExpChatEnableVirtualLocalOnlineCommand", false)

require(script.types)

return {
    enabledCommands = {
        RBXConsoleCommand,
        RBXHelpCommand,
        RBXMuteCommand,
        RBXUnmuteCommand,
        RBXVersionCommand,
        RBXEmoteCommand,
        RBXTeamCommand,
        RBXWhisperCommand,
        RBXClearCommand,
    },
    getVirtualLocalEnabledCommands = function() -- Line: 33; upvalues: EngineFeature (val), u51 (val), RBXOnlineCommand (val)
        local v1 = {}

        if EngineFeature and u51 then
            table.insert(v1, RBXOnlineCommand)
        end

        return v1
    end,
    autoCastCommand = require(script.autoCastCommand),
    RBXClearCommand = RBXClearCommand,
    RBXConsoleCommand = RBXConsoleCommand,
    RBXEmoteCommand = RBXEmoteCommand,
    RBXHelpCommand = RBXHelpCommand,
    RBXMuteCommand = RBXMuteCommand,
    RBXTeamCommand = RBXTeamCommand,
    RBXUnmuteCommand = RBXUnmuteCommand,
    RBXVersionCommand = RBXVersionCommand,
    Whisper = require(script.Whisper),
}