-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.MusicChip
-- Decompile time: 3.36 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local MusicNote = BuilderIcons.Icon.MusicNote
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local useMusicInfo = require(MomentsCreation.Hooks.useMusicInfo)

return function(a1)
    -- Line: 32
    -- upvalues: useMusicInfo (val), useTokens (val), React (val), View (val), Icon (val), MusicNote (val)
    -- upvalues: Foundation (val), Text (val), IconName (val), IconSize (val)
    -- types: a1: table
    local v1 = useMusicInfo(a1.musicAssetId)
    local v2 = useTokens()
    local v3 = {
        ["row align-x-center align-y-center gap-medium size-0-800 auto-x padding-y-xsmall radius-circle bg-over-media-0"] = true,
        ["padding-x-medium"] = a1.onRemove == nil,
        ["padding-left-medium padding-right-small"] = a1.onRemove ~= nil,
    }
    local createElement = React.createElement
    local v4 = {LayoutOrder = 1, tag = v3, onActivated = a1.onActivated}
    local v5 = {
        Icon = React.createElement(
            Icon,
            {
                LayoutOrder = 1,
                name = MusicNote,
                size = Foundation.Enums.IconSize.Small,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v6 = {
        tag = "auto-xy text-caption-medium text-align-x-left text-align-y-center text-truncate-split content-action-standard",
        LayoutOrder = 2,
        sizeConstraint = {MaxSize = Vector2.new(100, (1 / 0))},
    }
    v6.Text = v1 and v1.Title or ""
    v5.MusicTitle = createElement_3(Text, v6)
    v5.RemoveButton = if not a1.onRemove then
        nil
    else
        React.createElement(
            View,
            {
                LayoutOrder = 3,
                tag = "align-x-center align-y-center size-500-500 radius-circle",
                testId = "music-chip-remove-button",
                backgroundStyle = {Color3 = Color3.new(0, 0, 0)},
                onActivated = a1.onRemove,
                stroke = {
                    Color = v2.Color.Stroke.Default.Color3,
                    Transparency = v2.Color.Stroke.Default.Transparency,
                    Thickness = v2.Stroke.Standard,
                },
            },
            {
                RemoveIcon = React.createElement(
                    Icon,
                    {
                        testId = "music-chip-remove-button-icon",
                        name = IconName.X,
                        size = IconSize.XSmall,
                        style = v2.Color.Content.Emphasis,
                    }
                ),
            }
        )

    return createElement(View, v4, v5)
end