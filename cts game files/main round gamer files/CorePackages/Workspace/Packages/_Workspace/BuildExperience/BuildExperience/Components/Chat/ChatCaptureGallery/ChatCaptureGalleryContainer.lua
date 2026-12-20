-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatCaptureGallery.ChatCaptureGalleryContainer
-- Decompile time: 1.91 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local ChatCaptureGalleryView = require(script.Parent.ChatCaptureGalleryView)
local useChatCaptureGalleryViewModel = require(script.Parent.useChatCaptureGalleryViewModel)

return function(a1)
    -- Line: 10
    -- upvalues: useChatCaptureGalleryViewModel (val), React (val), ChatCaptureGalleryView (val)
    return React.createElement(ChatCaptureGalleryView, (useChatCaptureGalleryViewModel(a1)))
end