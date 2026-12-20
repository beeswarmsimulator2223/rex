-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiTileInsetImage
-- Decompile time: 13.79 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)

require(Parent.Foundation)

local LoadableImage = (require(Parent.UIBlox)).App.Loading.LoadableImage

return React.memo(function(a1) -- Line: 50; upvalues: React (val), LoadableImage (val); types: a1: table
    local cardCornerRadius = if not a1.isContained then 0 else a1.cardCornerRadius
    local createElement = React.createElement
    local v1 = {}
    local Tag = React.Tag
    v1[Tag] = if not a1.testId then nil else ("data-testid=%*"):format(a1.testId)
    v1.Size = UDim2.new(1, 0, 1, cardCornerRadius)
    v1.BorderSizePixel = 0
    v1.ClipsDescendants = true
    v1.BackgroundColor3 = if not a1.backgroundStyle then nil else a1.backgroundStyle.Color3
    v1.BackgroundTransparency = if not a1.backgroundStyle then
        1
    else
        a1.backgroundStyle.Transparency
    v1.ZIndex = -3

    return createElement(
        "Frame",
        v1,
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, a1.cardCornerRadius)}
            ),
            ThumbnailFrame = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, a1.imagePadding * -2, 1, a1.imagePadding * -2 - cardCornerRadius),
                    Position = UDim2.fromOffset(a1.imagePadding, a1.imagePadding),
                },
                {
                    Thumbnail = if a1.imageComponent then
                        a1.imageComponent
                    else
                        if not a1.image then
                            nil
                        else
                            React.createElement(
                                LoadableImage,
                                {
                                    BackgroundTransparency = 1,
                                    showFailedStateWhenLoadingFailed = true,
                                    useShimmerAnimationWhileLoading = true,
                                    Image = a1.image,
                                    Size = UDim2.new(1, 0, 1, 0),
                                    cornerRadius = UDim.new(0, a1.imageCornerRadius),
                                }
                            ),
                }
            ),
        }
    )
end)