-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.FlyoutAlternateEntryPoint
-- Decompile time: 1.84 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local React = require(Parent.React)
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local LoadableImage = require(Parent.UIBlox).App.Loading.LoadableImage
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local getStandardSizeAvatarHeadShotRbxthumb = require(Parent.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local FFlagFlyoutAlternateEntryPointUseProfileFrameThumbnail = require(FlyoutSidePanel.Flags.FFlagFlyoutAlternateEntryPointUseProfileFrameThumbnail)

return function()
    -- Line: 16
    -- upvalues: useTokens (val), useSelector (val), React (val), getStandardSizeAvatarHeadShotRbxthumb (val)
    -- upvalues: FFlagFlyoutAlternateEntryPointUseProfileFrameThumbnail (val), Foundation (val), BuilderIcons (val)
    -- upvalues: LoadableImage (val)
    local v1 = useTokens()
    local u4 = useSelector(function(a1) -- Line: 18
        return a1.Users[a1.LocalUserId]
    end)

    return React.createElement(
        Foundation.Icon,
        {
            tag = "position-center-center anchor-center-center content-emphasis align-y-center",
            name = BuilderIcons.Icon.ThreeHorizontalBarsWrappingRight,
            size = v1.Size.Size_800,
        },
        {
            UserAvatar = React.createElement(
                LoadableImage,
                {
                    useShimmerAnimationWhileLoading = true,
                    shouldHandleReloads = true,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, v1.Size.Size_50, 0.5, 0),
                    Size = UDim2.new(0, v1.Size.Size_400, 0, v1.Size.Size_400),
                    BackgroundColor3 = v1.Color.Common.Shimmer.Color3,
                    BackgroundTransparency = v1.Color.Common.Shimmer.Transparency,
                    Image = React.useMemo(
                        function()
                            -- Line: 21
                            -- upvalues: u4 (val), getStandardSizeAvatarHeadShotRbxthumb (upval)
                            -- upvalues: FFlagFlyoutAlternateEntryPointUseProfileFrameThumbnail (upval)
                            if u4 and u4.id then
                                return getStandardSizeAvatarHeadShotRbxthumb(u4.id, FFlagFlyoutAlternateEntryPointUseProfileFrameThumbnail)
                            end

                            return nil
                        end,
                        {u4}
                    ),
                    cornerRadius = UDim.new(0.5, 0),
                }
            ),
        }
    )
end