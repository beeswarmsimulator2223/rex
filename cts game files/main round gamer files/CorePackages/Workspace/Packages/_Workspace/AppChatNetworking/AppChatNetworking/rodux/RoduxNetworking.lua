-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.RoduxNetworking
-- Decompile time: 0.59 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
return (require(AppChatNetworking.Parent.RoduxNetworking)).config({
    keyPath = "ChatAppReducer.networkStatus",
    killRequestWithFilteredIds = true,
    networkImpl = (require(AppChatNetworking.url.HttpRequest)).default,
})