-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.url.CHAT_PLATFORM_BASE_URL
-- Decompile time: 0.83 ms

local Parent = (script:FindFirstAncestor("AppChatNetworking")).Parent
return (("https://apis.%*platform-chat-api"):format((require(Parent.Http)).Url.DOMAIN))