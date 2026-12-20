-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.ResponseIndicator
-- Decompile time: 1.52 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local Foundation = dependencies.Foundation
local IconSize = Foundation.Enums.IconSize

return function() -- Line: 8; upvalues: UIBlox (val), Roact (val), Foundation (val), IconSize (val)
    return UIBlox.Style.withStyle(function(a1)
        -- Line: 9
        -- upvalues: Roact (upval), Foundation (upval), IconSize (upval)
        return Roact.createElement(
            "ImageButton",
            {
                AutoButtonColor = false,
                BackgroundTransparency = 1,
                BackgroundColor3 = a1.Theme.TextEmphasis.Color,
                Size = UDim2.fromScale(1, 1),
            },
            {
                visibleFrame = Roact.createElement(
                    "Frame",
                    {
                        ZIndex = 10,
                        BackgroundTransparency = a1.Theme.BackgroundUIContrast.Transparency,
                        BackgroundColor3 = a1.Theme.BackgroundUIContrast.Color,
                        Size = UDim2.fromOffset(120, 120),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                    },
                    {
                        corner = Roact.createElement("UICorner"),
                        spinner = Roact.createElement(
                            Foundation.Loading,
                            {
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                size = IconSize.Large,
                            }
                        ),
                    }
                ),
            }
        )
    end)
end