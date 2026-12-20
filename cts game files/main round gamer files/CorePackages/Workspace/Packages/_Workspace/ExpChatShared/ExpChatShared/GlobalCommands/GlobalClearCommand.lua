-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.GlobalCommands.GlobalClearCommand
-- Decompile time: 0.39 ms

require(script.Parent.types)

local RBXClearCommand = require(script.Parent.Parent.Commands.RBXClearCommand)

return {
    name = script.Name,
    alias = RBXClearCommand.alias,
    clientRun = RBXClearCommand.clientRun,
}