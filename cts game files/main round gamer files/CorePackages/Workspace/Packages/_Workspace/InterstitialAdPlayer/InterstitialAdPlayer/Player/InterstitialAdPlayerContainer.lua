-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Player.InterstitialAdPlayerContainer
-- Decompile time: 1.05 ms

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local React = require(Parent.React)
local InterstitialAdPlayerView = require(InterstitialAdPlayer.Player.InterstitialAdPlayerView)
local useInterstitialAdPlayerViewModel = require(InterstitialAdPlayer.Player.useInterstitialAdPlayerViewModel)

return function(a1)
    -- Line: 11
    -- upvalues: useInterstitialAdPlayerViewModel (val), React (val), InterstitialAdPlayerView (val)
    return React.createElement(InterstitialAdPlayerView, (useInterstitialAdPlayerViewModel(a1)))
end