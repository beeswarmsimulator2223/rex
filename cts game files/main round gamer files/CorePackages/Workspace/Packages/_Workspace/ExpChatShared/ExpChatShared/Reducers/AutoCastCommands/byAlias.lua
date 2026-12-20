-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Reducers.AutoCastCommands.byAlias
-- Decompile time: 1.71 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Commands = ExpChatShared.Commands
local RBXWhisperCommand = require(Commands.Whisper.RBXWhisperCommand)
local RBXTeamCommand = require(Commands.RBXTeamCommand)
local Actions = ExpChatShared.Actions
local CommandAliasChanged = require(Actions.CommandAliasChanged)
local v1 = {
    RBXWhisperCommand = {
        primaryAlias = RBXWhisperCommand.alias[1],
        secondaryAlias = RBXWhisperCommand.alias[2],
    },
    RBXTeamCommand = {primaryAlias = RBXTeamCommand.alias[1], secondaryAlias = RBXTeamCommand.alias[2]},
}
local createReducer = Rodux.createReducer
local v2 = {}

v2[CommandAliasChanged.name] = function(a1, a2) -- Line: 25; upvalues: Dictionary (val)
    local join = Dictionary.join
    local v1 = {}
    v1[a2.name] = {primaryAlias = a2.primaryAlias, secondaryAlias = a2.secondaryAlias}

    return join(a1, v1)
end

return createReducer(v1, v2)