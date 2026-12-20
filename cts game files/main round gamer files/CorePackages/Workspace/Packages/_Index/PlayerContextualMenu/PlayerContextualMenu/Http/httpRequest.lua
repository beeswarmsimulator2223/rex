-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Http.httpRequest
-- Decompile time: 0.35 ms

local Parent = (script:FindFirstAncestor("PlayerContextualMenu")).Parent
local HttpRequest = require(Parent.HttpRequest)

return HttpRequest.config({maxRetryCount = 0, requestFunction = HttpRequest.requestFunctions.HttpRbxApi})