-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.RBXTeamCommand
-- Decompile time: 1.63 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local u11 = require(ExpChatShared.Logger):new("ExpChat/Command/Team")
local Actions = ExpChatShared.Actions
local ChatInputBarActivatedTeamMode = require(Actions.ChatInputBarActivatedTeamMode)

require(script.Parent.types)

return {
    name = script.Name,
    alias = {"/team", "/t", "%%"},
    clientRun = function(a1, a2, a3) -- Line: 12; upvalues: ChatInputBarActivatedTeamMode (val), u11 (val)
        if a1:getState().LocalTeam then
            a1:dispatch((ChatInputBarActivatedTeamMode()))
            return {key = "", metadata = "Roblox.Team.Info.Success"}
        end

        u11:debug("Could not team chat because not in team")

        return {
            key = "CoreScripts.TextChat.TeamChat.Error.NotOnTeam",
            metadata = "Roblox.Team.Error.CannotTeamChatIfNotInTeam",
        }
    end,
}