-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.MusicChip
-- Decompile time: 1.44 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local MusicNote = BuilderIcons.Icon.MusicNote
local useMusicInfo = require(MomentsCreationFlow.Hooks.useMusicInfo)

return function(a1)
    -- Line: 23
    -- upvalues: useMusicInfo (val), React (val), View (val), Icon (val), MusicNote (val), Foundation (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "align-x-center align-y-center auto-x bg-over-media-0 gap-medium padding-x-medium padding-y-xsmall radius-circle row size-0-800",
            LayoutOrder = 1,
            onActivated = a1.onActivated,
        },
        {
            Icon = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = MusicNote,
                    size = Foundation.Enums.IconSize.Small,
                }
            ),
            MusicTitle = React.createElement(
                Text,
                {
                    tag = "auto-xy content-action-standard text-align-x-left text-align-y-center text-caption-medium text-truncate-split",
                    LayoutOrder = 2,
                    sizeConstraint = {MaxSize = Vector2.new(100, (1 / 0))},
                    Text = (useMusicInfo(a1.musicAssetId)).Title,
                }
            ),
        }
    )
end