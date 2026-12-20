-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.GameInviteDependencies
-- Decompile time: 0.72 ms

local Parent = script.Parent.Parent
local HttpRequest = require(Parent.HttpRequest)

return {
    networkImpl = HttpRequest.config({
        requestFunction = HttpRequest.requestFunctions.HttpRbxApi,
        maxRetryCount = game:DefineFastInt("GameInviteHttpRetryCount", 0),
    }),
}