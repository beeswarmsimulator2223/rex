-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Components.CapturePreviewTile
-- Decompile time: 9.95 ms

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local Loading = Foundation.Loading
local IconSize = Foundation.Enums.IconSize
local BuilderIcons = require(Parent.BuilderIcons)
local IconVariant = BuilderIcons.IconVariant

require(CoreScriptsPlayerFeedback.CaptureTypes)

return (React.memo(function(a1)
    -- Line: 28
    -- upvalues: React (val), Loading (val), IconSize (val), Icon (val), BuilderIcons (val), IconVariant (val)
    -- types: a1: table
    local createElement_9, v1
    local v2, u5 = React.useState(false)
    local v3, u10 = React.useState(false)
    local v4 = a1.status == "uploading"
    local v5 = false

    if a1.status == "failed" then
        v5 = a1.failureReason ~= Enum.UploadCaptureResult.CaptureModerated
    end

    local TouchEnabled = game:GetService("UserInputService").TouchEnabled
    local createElement = React.createElement
    local v6 = {
        BackgroundColor3 = Color3.fromRGB(30, 30, 30),
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Image = "",
        LayoutOrder = a1.layoutOrder,
        Size = UDim2.new(0, 80, 0, 80),
    }

    v6[React.Event.MouseEnter] = function() -- Line: 43; upvalues: u5 (val)
        u5(true)
    end

    v6[React.Event.MouseLeave] = function() -- Line: 46; upvalues: u5 (val)
        u5(false)
    end

    v6[React.Event.SelectionGained] = function() -- Line: 49; upvalues: u10 (val)
        u10(true)
    end

    v6[React.Event.SelectionLost] = function() -- Line: 52; upvalues: u10 (val)
        u10(false)
    end

    local v7 = {
        Corner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 8)}
        ),
    }
    v7.FailedStroke = if not v5 then
        nil
    else
        React.createElement(
            "UIStroke",
            {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Color = Color3.fromRGB(220, 50, 50),
            }
        )
    local createElement_4 = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 1,
        ImageContent = Content.fromObject(a1.capture),
        ScaleType = Enum.ScaleType.Crop,
        Size = UDim2.fromScale(1, 1),
    }
    v7.Thumbnail = createElement_4(
        "ImageLabel",
        v8,
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 8)}
            ),
        }
    )
    v7.UploadingOverlay = if not v4 then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 0.45,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                ZIndex = 2,
                BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                Size = UDim2.fromScale(1, 1),
            },
            {
                Corner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, 8)}
                ),
                Spinner = React.createElement(
                    Loading,
                    {
                        ZIndex = 3,
                        size = IconSize.Medium,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                    }
                ),
            }
        )

    if v2 or TouchEnabled then
        createElement_9 = React.createElement
        v8 = {
            AnchorPoint = Vector2.new(1, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(1, -2, 0, 2),
            Size = UDim2.new(0, 20, 0, 20),
            ZIndex = 4,
        }
        v8[React.Event.Activated] = a1.onRemove
        v1 = createElement_9(
            "ImageButton",
            v8,
            {
                CircleXIcon = React.createElement(
                    Icon,
                    {
                        name = BuilderIcons.Icon.CircleX,
                        size = IconSize.Medium,
                        variant = IconVariant.Filled,
                    }
                ),
            }
        )
    elseif not v3 then
        v1 = nil
    else
        createElement_9 = React.createElement
        v8 = {
            AnchorPoint = Vector2.new(1, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(1, -2, 0, 2),
            Size = UDim2.new(0, 20, 0, 20),
            ZIndex = 4,
        }
        v8[React.Event.Activated] = a1.onRemove
        v1 = createElement_9(
            "ImageButton",
            v8,
            {
                CircleXIcon = React.createElement(
                    Icon,
                    {
                        name = BuilderIcons.Icon.CircleX,
                        size = IconSize.Medium,
                        variant = IconVariant.Filled,
                    }
                ),
            }
        )
    end

    v7.RemoveButton = v1

    return createElement("ImageButton", v6, v7)
end))