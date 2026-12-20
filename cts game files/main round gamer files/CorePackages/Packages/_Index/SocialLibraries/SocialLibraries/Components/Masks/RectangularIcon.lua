-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.Masks.RectangularIcon
-- Decompile time: 1.39 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local Roact = require(SocialLibraries.dependencies).Roact
local v1 = Roact.PureComponent:extend("MaskedIcon")
v1.defaultProps = {icon = "rbxasset://textures/ui/LuaChat/icons/share-game-thumbnail.png"}

function v1.render(a1) -- Line: 13; upvalues: Roact (val)
    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            layout = Roact.createElement(
                "UIListLayout",
                {
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            ),
            button = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    Image = a1.props.icon,
                    Size = UDim2.new(1, 0, 1, 0),
                },
                {
                    layout = Roact.createElement(
                        "UIListLayout",
                        {
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        }
                    ),
                    mask = Roact.createElement(
                        "ImageLabel",
                        {
                            BackgroundTransparency = 1,
                            Image = "rbxasset://textures/ui/LuaChat/graphic/gr-mask-game-icon-48x48.png",
                            Size = UDim2.new(1, 0, 1, 0),
                        }
                    ),
                }
            ),
        }
    )
end

return v1