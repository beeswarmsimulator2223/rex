-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.GlobalCommands
-- Decompile time: 1.45 ms

local GlobalHelpCommand = require(script.GlobalHelpCommand)
local GlobalClearCommand = require(script.GlobalClearCommand)
local GlobalMuteCommand = require(script.GlobalMuteCommand)
local GlobalUnmuteCommand = require(script.GlobalUnmuteCommand)
local GlobalOnlineCommand = require(script.GlobalOnlineCommand)
local EngineFeature = game:GetEngineFeature("ExpChatGlobalUserCountEnabled")
local u30 = game:DefineFastFlag("ExpChatEnableGlobalOnlineCommand", false)

require(script.types)

return {
    getGlobalEnabledCommands = function()
        -- Line: 13
        -- upvalues: GlobalClearCommand (val), GlobalHelpCommand (val), GlobalMuteCommand (val)
        -- upvalues: GlobalUnmuteCommand (val), EngineFeature (val), u30 (val), GlobalOnlineCommand (val)
        local v1 = {}
        table.insert(v1, GlobalClearCommand)
        table.insert(v1, GlobalHelpCommand)
        table.insert(v1, GlobalMuteCommand)
        table.insert(v1, GlobalUnmuteCommand)

        if EngineFeature and u30 then
            table.insert(v1, GlobalOnlineCommand)
        end

        return v1
    end,
    GlobalHelpCommand = GlobalHelpCommand,
    GlobalClearCommand = GlobalClearCommand,
    GlobalMuteCommand = GlobalMuteCommand,
    GlobalUnmuteCommand = GlobalUnmuteCommand,
    GlobalOnlineCommand = GlobalOnlineCommand,
}