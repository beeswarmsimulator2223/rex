-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Http.RoduxNetworking
-- Decompile time: 0.50 ms

return (require((script:FindFirstAncestor("PlayerContextualMenu")).Parent.LuaSocialLibrariesDeps)).RoduxNetworking.config({
    keyPath = "EventReceievers.NetworkStatus",
    networkImpl = require(script.Parent.httpRequest),
})