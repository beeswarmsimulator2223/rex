-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.MobileGameJoinCard.JoinCardBannerVideo.JoinCardBannerVideoContainer
-- Decompile time: 0.70 ms

local Parent = (script:FindFirstAncestor("GameJoinCard")).Parent
local React = require(Parent.React)
local JoinCardBannerVideoView = require(script.Parent.JoinCardBannerVideoView)
local useJoinCardBannerVideoViewModel = require(script.Parent.useJoinCardBannerVideoViewModel)

return function(a1)
    -- Line: 10
    -- upvalues: useJoinCardBannerVideoViewModel (val), React (val), JoinCardBannerVideoView (val)
    return React.createElement(JoinCardBannerVideoView, (useJoinCardBannerVideoViewModel(a1)))
end