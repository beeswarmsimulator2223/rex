-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatImagePreviewList
-- Decompile time: 6.09 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)

local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Progress = Foundation.Progress
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: Foundation (val), React (val), Progress (val), ProgressShape (val), ProgressSize (val), Icon (val)
    -- upvalues: IconName (val), IconSize (val), IconButton (val), InputSize (val), ButtonVariant (val), View (val)
    -- types: a1: table
    local createElement_2, v1, v2, v3, v4, v5
    local v6 = Foundation.Hooks.useTokens()
    local v7 = {}
    local v8 = a1.testId or "ChatImagePreviewList"
    local v9 = nil
    local v10 = nil

    for i, j in a1.images, v9, v10 do
        v5 = j.uploadStatus == "uploading"
        v1 = j.uploadStatus == "failed"
        v2 = ("Image-%*"):format(i)
        createElement_2 = React.createElement
        v3 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Image = typeof(j.capture) ~= "Object" and j.uri or "",
        }
        v3.ImageContent = if typeof(j.capture) ~= "Object" then
            nil
        else
            Content.fromObject(j.capture)
        v3.LayoutOrder = i
        v3.ScaleType = Enum.ScaleType.Crop
        v3.Size = UDim2.fromOffset(v6.Size.Size_2400, v6.Size.Size_2400)
        v3[React.Tag] = (("data-testid=%*.Image.%*"):format(v8, i))
        v4 = {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v6.Size.Size_200)}
            ),
        }
        v4.FailedStroke = if not v1 then
            nil
        else
            React.createElement(
                "UIStroke",
                {
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Color = v6.Color.System.Alert.Color3,
                    Thickness = v6.Stroke.Thick,
                }
            )
        v4.Progress = if not v5 then
            nil
        else
            React.createElement(
                Progress,
                {
                    ZIndex = 2,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    shape = ProgressShape.Circle,
                    size = ProgressSize.Medium,
                    testId = ("%*.Progress.%*"):format(v8, i),
                }
            )
        v4.Error = if not v1 then
            nil
        else
            React.createElement(
                Icon,
                {
                    tag = "auto-xy",
                    ZIndex = 2,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    name = IconName.TriangleExclamation,
                    Position = UDim2.fromScale(0.5, 0.5),
                    size = IconSize.Medium,
                    style = v6.Color.System.Alert,
                    testId = ("%*.Error.%*"):format(v8, i),
                }
            )
        v4.Retry = if not v1 or a1.onRetry == nil then
            nil
        else
            React.createElement(
                IconButton,
                {
                    isCircular = true,
                    ZIndex = 3,
                    icon = IconName.ArrowSpinClockwise,
                    onActivated = function() -- Line: 88; upvalues: a1 (val), i (val)
                        a1.onRetry(i)
                    end,
                    Position = UDim2.new(0, 4, 1, -4),
                    AnchorPoint = Vector2.new(0, 1),
                    size = InputSize.Small,
                    variant = ButtonVariant.OverMedia,
                    testId = ("%*.Retry.%*"):format(v8, i),
                }
            )
        v4.Remove = if a1.onRemove == nil then
            nil
        else
            React.createElement(
                IconButton,
                {
                    isCircular = true,
                    ZIndex = 2,
                    AnchorPoint = Vector2.new(1, 0),
                    icon = IconName.X,
                    onActivated = function() -- Line: 104; upvalues: a1 (val), i (val)
                        a1.onRemove(i)
                    end,
                    Position = UDim2.new(1, -4, 0, 4),
                    size = InputSize.Small,
                    variant = ButtonVariant.OverMedia,
                    testId = ("%*.Remove.%*"):format(v8, i),
                }
            )
        v7[v2] = (createElement_2("ImageLabel", v3, v4))
    end

    return React.createElement(
        View,
        {
            LayoutOrder = a1.LayoutOrder,
            tag = {
                ["row wrap gap-small size-full-0 auto-y"] = true,
                ["align-x-right"] = a1.alignRight == true,
            },
            testId = v8,
        },
        {Images = React.createElement(React.Fragment, nil, v7)}
    )
end)