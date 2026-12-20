-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentTile.ChatAttachmentTile
-- Decompile time: 8.39 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ChatAttachmentTileStatus = require(script.Parent.ChatAttachmentTileStatus)

require(BuildExperience.Chat.chatTypes)

local FFlagBuildChatAttachmentTileShiftBackground = require(BuildExperience.Flags.FFlagBuildChatAttachmentTileShiftBackground)
local FoundationProvider = Foundation.FoundationProvider
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Progress = Foundation.Progress
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local ColorMode = Foundation.Enums.ColorMode
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens

local function ColorModeScope(a1)
    -- Line: 65
    -- upvalues: usePreferences (val), React (val), View (val), FoundationProvider (val)
    -- types: a1: table
    local v1 = usePreferences()
    return React.createElement(
        View,
        {Size = UDim2.fromScale(1, 1), ZIndex = a1.ZIndex},
        {
            Provider = React.createElement(
                FoundationProvider,
                {
                    colorMode = a1.colorMode,
                    preferences = {
                        preferredTextSize = v1.preferredTextSize,
                        preferredTransparency = v1.preferredTransparency,
                        reducedMotion = v1.reducedMotion,
                    },
                },
                a1.children
            ),
        }
    )
end

local function PendingOverlay(a1)
    -- Line: 85
    -- upvalues: useTokens (val), React (val), ChatAttachmentTileStatus (val), View (val), ColorModeScope (val)
    -- upvalues: ColorMode (val), Icon (val), IconName (val), IconSize (val), Progress (val), ProgressShape (val)
    -- upvalues: ProgressSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = React.useBinding(0)
    local v3 = a1.status == ChatAttachmentTileStatus.Error
    local createElement = React.createElement
    local v4 = {
        tag = "size-full radius-medium",
        ZIndex = 2,
        backgroundStyle = v1.Color.Common.Scrim,
        onActivated = if not v3 then nil else a1.onRetry,
        testId = ("%*.Scrim"):format(a1.testId),
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {colorMode = ColorMode.Dark}
    local v7 = {}
    local createElement_3 = React.createElement
    local v8 = {
        tag = "position-center-center anchor-center-center auto-xy",
        testId = ("%*.Status"):format(a1.testId),
    }
    local v9 = {}
    local v10 = if not v3 then
        React.createElement(
            View,
            {tag = "auto-xy clip", GroupTransparency = v2},
            {
                Progress = React.createElement(
                    Progress,
                    {
                        shape = ProgressShape.Circle,
                        size = ProgressSize.Small,
                        testId = ("%*.Progress"):format(a1.testId),
                    }
                ),
            }
        )
    else
        React.createElement(
            Icon,
            {
                name = IconName.TriangleExclamation,
                size = IconSize.Small,
                testId = ("%*.ErrorIcon"):format(a1.testId),
            }
        )
    v9.Indicator = v10
    v7.Status = createElement_3(View, v8, v9)
    v5.DarkMode = createElement_2(ColorModeScope, v6, v7)

    return createElement(View, v4, v5)
end

return function(a1)
    -- Line: 127
    -- upvalues: useTokens (val), ChatAttachmentTileStatus (val), React (val), IconButton (val), IconName (val)
    -- upvalues: InputSize (val), ButtonVariant (val), View (val), FFlagBuildChatAttachmentTileShiftBackground (val)
    -- upvalues: PendingOverlay (val), ColorModeScope (val), ColorMode (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()

    if not (0 < a1.aspectRatio) or not (a1.aspectRatio < (1 / 0)) then
        error((("ChatAttachmentTile needs a positive, finite aspectRatio, got %*"):format(a1.aspectRatio)))
    end

    local v3 = a1.testId or "ChatAttachmentTile"
    local tile = a1.tile
    local status = tile.status or ChatAttachmentTileStatus.Ready
    local v4 = status == ChatAttachmentTileStatus.Ready
    local Size_2000 = v2.Size.Size_2000
    local XSmall = v2.Padding.XSmall
    local isMedia = a1.isMedia or not v4

    if tile.onRemove == nil then
        v1 = nil
    else
        local createElement = React.createElement
        local v5 = {
            isCircular = true,
            ZIndex = 4,
            AnchorPoint = Vector2.new(1, 0),
            icon = IconName.X,
            onActivated = tile.onRemove,
            Position = UDim2.new(1, -XSmall, 0, XSmall),
            size = InputSize.XSmall,
        }
        local OverMedia = if not isMedia then ButtonVariant.Utility else ButtonVariant.OverMedia
        v5.variant = OverMedia
        v5.testId = ("%*.Remove"):format(v3)
        v1 = createElement(IconButton, v5)
    end

    local createElement_2 = React.createElement
    local v6 = {LayoutOrder = tile.LayoutOrder}
    v6.Size = UDim2.fromOffset(math.round(Size_2000 * a1.aspectRatio / 2) * 2, Size_2000)
    v6.tag = {
        ["radius-medium clip"] = true,
        ["bg-shift-100"] = FFlagBuildChatAttachmentTileShiftBackground,
        ["bg-surface-100"] = not FFlagBuildChatAttachmentTileShiftBackground,
    }
    v6.testId = v3
    local v7 = {Content = React.createElement(React.Fragment, nil, a1.children)}
    v7.Pending = if not v4 then
        React.createElement(
            PendingOverlay,
            {status = status, onRetry = tile.onRetry, testId = v3}
        )
    else
        nil
    v7.Press = if not v4 or tile.onActivated == nil then
        nil
    else
        React.createElement(
            View,
            {
                tag = "size-full radius-medium",
                ZIndex = 3,
                onActivated = tile.onActivated,
                testId = ("%*.Press"):format(v3),
            }
        )
    v7.Remove = if not isMedia or v1 == nil then
        v1
    else
        React.createElement(
            ColorModeScope,
            {ZIndex = 4, colorMode = ColorMode.Light},
            {Remove = v1}
        )

    return createElement_2(View, v6, v7)
end