-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.StudioEnvironment
-- Decompile time: 2.03 ms

local ContentProvider = game:GetService("ContentProvider")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")

require(InterstitialAdPlayer.Environment)

local StudioPlaceholderVideo = require(InterstitialAdPlayer.Components.StudioPlaceholderVideo)
require(InterstitialAdPlayer.types)

return {
    new = function(a1)
        -- Line: 19
        -- upvalues: RunService (val), UserInputService (val), ContentProvider (val), StudioPlaceholderVideo (val)
        -- types: a1: number
        local Heartbeat = RunService.Heartbeat
        local BindableEvent = Instance.new("BindableEvent")

        return {
            learnMoreUrl = "",
            heartbeat = Heartbeat,
            inputBegan = UserInputService.InputBegan,
            isTypingText = function() -- Line: 27; upvalues: UserInputService (upval)
                return UserInputService:GetFocusedTextBox() ~= nil
            end,
            leaveRequested = BindableEvent.Event,
            openBrowser = function(a1, a2) -- Line: 31; types: a1: string, a2: function
                return false
            end,
            closeBrowser = function() -- Line: 34
            end,
            openExternally = function(a1) -- Line: 35; types: a1: string
            end,
            preloadFonts = function(a1) -- Line: 37; upvalues: ContentProvider (upval); types: a1: table
                ContentProvider:PreloadAsync(a1)
            end,
            reportAd = function(a1, a2, a3, a4) -- Line: 41; types: a2: number, a3: string, a4: string
                return true
            end,
            reportAdAnalytics = function() -- Line: 45
            end,
            illegalContentReportingUrl = function(a1, a2) -- Line: 46; types: a1: string, a2: number
                return nil
            end,
            nowMs = function() -- Line: 49
                return DateTime.now().UnixTimestampMillis
            end,
            sink = function(a1, a2, a3) -- Line: 52
            end,
            VideoDisplay = StudioPlaceholderVideo.create(Heartbeat, a1),
        }
    end,
}