-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Networking.networkImpl
-- Decompile time: 0.85 ms

local Parent = (script:FindFirstAncestor("SocialTabsPage")).Parent
local HttpRequest = require(Parent.HttpRequest)

return HttpRequest.config({
    requestFunction = HttpRequest.requestFunctions.RequestInternal,
    maxRetryCount = game:DefineFastInt("SocialTabsPageHttpRetryCount", 3),
})