-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.RBXVersionCommand
-- Decompile time: 0.95 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Version = require(ExpChatShared.Version)

require(script.Parent.types)

return {
    name = script.Name,
    alias = {"/version", "/v"},
    clientRun = function() -- Line: 8; upvalues: Version (val)
        return {
            key = "CoreScripts.TextChat.Version.Success",
            metadata = "Roblox.Version.Info.Success",
            args = {RBX_VERSION = string.format("%s (%s)", Version[1], Version[2])},
        }
    end,
}