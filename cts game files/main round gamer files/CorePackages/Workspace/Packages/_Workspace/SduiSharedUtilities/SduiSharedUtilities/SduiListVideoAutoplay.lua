-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiListVideoAutoplay
-- Decompile time: 1.69 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local PageContext = require(Parent.AppPageShell).PageContext
local ScrollDetector = require(Parent.ScrollTelemetry).ScrollDetector
local ViewportVideoAutoplaySync = (require(Parent.VideoUtils)).ViewportVideoAutoplaySync
local useFeedVideoScrollCallbacks = require(SduiSharedUtilities.hooks.useFeedVideoScrollCallbacks)

return function(a1)
    -- Line: 20
    -- upvalues: React (val), PageContext (val), useFeedVideoScrollCallbacks (val), ViewportVideoAutoplaySync (val)
    -- upvalues: ScrollDetector (val)
    -- types: a1: table
    local verticalScrollingFrameRef = React.useContext(PageContext).verticalScrollingFrameRef
    local viewportVideoAutoplayController = a1.viewportVideoAutoplayController
    local v1, v2 = useFeedVideoScrollCallbacks(viewportVideoAutoplayController)

    return React.createElement(
        React.Fragment,
        nil,
        {
            ViewportVideoAutoplaySync = React.createElement(
                ViewportVideoAutoplaySync,
                {
                    viewportAutoplayController = viewportVideoAutoplayController,
                    scrollingFrameRef = verticalScrollingFrameRef,
                }
            ),
            ScrollDetector = React.createElement(
                ScrollDetector,
                {
                    scrollingFrameRef = verticalScrollingFrameRef,
                    onScrollStart = v1,
                    onScrollSettled = v2,
                }
            ),
        }
    )
end