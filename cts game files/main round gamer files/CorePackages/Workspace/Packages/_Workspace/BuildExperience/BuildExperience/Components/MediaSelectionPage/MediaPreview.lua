-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MediaSelectionPage.MediaPreview
-- Decompile time: 8.83 ms

local RunService = game:GetService("RunService")
local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Progress = Foundation.Progress
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize
local useTokens = Foundation.Hooks.useTokens

require(script.Parent.types)

return function(a1)
    -- Line: 36
    -- upvalues: useTokens (val), React (val), RunService (val), View (val), Skeleton (val), Foundation (val)
    -- upvalues: Icon (val), IconName (val), IconSize (val), IconButton (val), InputSize (val), Progress (val)
    -- upvalues: ProgressShape (val), ProgressSize (val), Image (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local u6, u7 = React.useState(true)
    local u11 = React.useRef(nil)
    local v3, u16 = React.useBinding(0)
    local v4 = if not a1.isIcon then 1.7777777777777777 else 1
    local v5 = {u6}
    local v6 = React.useCallback(
        function() -- Line: 44; upvalues: u7 (val), u6 (val)
            u7(not u6)
        end,
        v5
    )
    local useEffect = React.useEffect
    local v7 = {a1.mediaType}

    useEffect(
        function() -- Line: 48; upvalues: a1 (val), u11 (val), RunService (upval), u16 (val)
            if a1.mediaType ~= "video" or not u11.current then
                return nil
            end

            local u11_2 = RunService.RenderStepped:Connect(function() -- Line: 58; upvalues: u11 (upval), u16 (upval)
                local current = u11.current

                if current and 0 < current.TimeLength then
                    u16(100 * current.TimePosition / current.TimeLength)
                end
            end)

            return function() -- Line: 65; upvalues: u11_2 (val)
                u11_2:Disconnect()
            end
        end,
        v7
    )

    if a1.isLoading then
        return React.createElement(
            View,
            {
                Size = UDim2.fromScale(1, 1),
                LayoutOrder = a1.LayoutOrder,
                aspectRatio = {
                    AspectRatio = v4,
                    AspectType = Enum.AspectType.FitWithinMaxSize,
                    DominantAxis = Enum.DominantAxis.Width,
                },
            },
            {
                LoadingSkeleton = React.createElement(
                    Skeleton,
                    {
                        radius = Foundation.Enums.Radius.Medium,
                        Size = UDim2.fromScale(1, 1),
                    }
                ),
            }
        )
    end

    if not a1.assetSource and not a1.imageContent then
        return React.createElement(
            View,
            {
                tag = "align-x-center align-y-center radius-large clip bg-surface-200",
                Size = UDim2.fromScale(1, 1),
                LayoutOrder = a1.LayoutOrder,
                aspectRatio = {
                    AspectRatio = v4,
                    AspectType = Enum.AspectType.FitWithinMaxSize,
                    DominantAxis = Enum.DominantAxis.Width,
                },
            },
            {
                PlaceholderIcon = React.createElement(
                    Icon,
                    {
                        tag = "auto-xy content-default",
                        name = IconName.Image,
                        size = IconSize.XLarge,
                    }
                ),
            }
        )
    end

    if a1.mediaType ~= "video" then
        local createElement_10 = React.createElement
        v7 = {
            tag = "align-x-center align-y-center radius-large clip bg-surface-200",
            Size = UDim2.fromScale(1, 1),
            LayoutOrder = a1.LayoutOrder,
            aspectRatio = {
                AspectRatio = v4,
                AspectType = Enum.AspectType.FitWithinMaxSize,
                DominantAxis = Enum.DominantAxis.Width,
            },
        }
        v1 = {}
        local v8 = if not a1.imageContent then
            React.createElement(
                Image,
                {
                    tag = "size-full radius-large",
                    Image = a1.assetSource,
                    ScaleType = Enum.ScaleType.Crop,
                }
            )
        else
            React.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    ImageContent = a1.imageContent,
                    ScaleType = Enum.ScaleType.Crop,
                    Size = UDim2.fromScale(1, 1),
                },
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, 12)}
                    ),
                }
            )
        v1.PreviewImage = v8

        return createElement_10(View, v7, v1)
    end

    local createElement_5 = React.createElement
    v7 = {
        Size = UDim2.fromScale(1, 1),
        aspectRatio = {
            AspectRatio = v4,
            AspectType = Enum.AspectType.FitWithinMaxSize,
            DominantAxis = Enum.DominantAxis.Width,
        },
        LayoutOrder = a1.LayoutOrder,
    }
    v1 = {}
    local createElement_6 = React.createElement
    local v9 = {
        Looped = true,
        Volume = 0,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        Video = a1.assetSource,
        VideoContent = a1.imageContent,
        Playing = u6,
        ref = u11,
    }
    local v10 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 12)}
        ),
    }
    local createElement_8 = React.createElement
    local v11 = {
        Position = UDim2.new(0, 0, 1, -v2.Gap.XSmall),
        AnchorPoint = Vector2.new(0, 1),
    }
    local PauseSmall = if not u6 then IconName.PlaySmall else IconName.PauseSmall
    v11.icon = PauseSmall
    v11.size = InputSize.Small
    v11.onActivated = v6
    v10.PlayPauseButton = createElement_8(IconButton, v11)
    v1.Video = createElement_6("VideoFrame", v9, v10)
    v1.ProgressBar = React.createElement(
        Progress,
        {
            Position = UDim2.new(0, 0, 1, v2.Gap.Medium),
            value = v3,
            shape = ProgressShape.Bar,
            size = ProgressSize.Medium,
        }
    )

    return createElement_5(View, v7, v1)
end