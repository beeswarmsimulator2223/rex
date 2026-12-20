-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.FeedMuteToggle.FeedMuteToggleView
-- Decompile time: 1.78 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(script.Parent.getFeedMuteVariant)

local IconButton = Foundation.IconButton
local InputSize = Foundation.Enums.InputSize
local View = Foundation.View

return function(a1)
    -- Line: 21
    -- upvalues: React (val), IconButton (val), BuilderIcons (val), InputSize (val), View (val)
    -- types: a1: table
    local v1 = a1.placement == "PlayButton"
    local createElement = React.createElement
    local v2 = {}
    local SpeakerSlash = if not a1.isMuted then
        BuilderIcons.Icon.Speaker
    else
        BuilderIcons.Icon.SpeakerSlash
    v2.icon = SpeakerSlash
    v2.isCircular = v1
    local Large = if not v1 then InputSize.Medium else InputSize.Large
    v2.size = Large
    v2.onActivated = a1.onActivated
    v2.LayoutOrder = a1.LayoutOrder
    v2.testId = if not v1 then "--moments-feed-mute-toggle-under-more" else "--moments-feed-mute-toggle"
    local v3 = createElement(IconButton, v2)

    if not v1 then
        return v3
    end

    return React.createElement(
        View,
        {tag = "auto-xy radius-circle bg-over-media-0"},
        {Button = v3}
    )
end