-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.AlertView.AlertView
-- Decompile time: 1.68 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local FitFrameVertical = require(script.Parent.Parent.FitFrameVertical)
local v1 = Roact.Component:extend("AlertView")
v1.defaultProps = {
    Visible = false,
    contentPaddingLeft = 12,
    contentPaddingRight = 12,
    contentPaddingTop = 12,
    contentPaddingBottom = 12,
    width = UDim.new(0.5, 0),
}

function v1.render(a1) -- Line: 18; upvalues: UIBlox (val), Roact (val), FitFrameVertical (val)
    return UIBlox.Style.withStyle(function(a1_2)
        -- Line: 19
        -- upvalues: Roact (upval), FitFrameVertical (upval), a1 (val)
        return Roact.createElement(
            FitFrameVertical,
            {
                Visible = a1.props.Visible,
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = a1_2.Theme.BackgroundUIDefault.Color,
                Position = UDim2.new(0.5, 0, 0.5, 0),
                width = a1.props.width,
            },
            {
                InnerFrame = Roact.createElement(
                    FitFrameVertical,
                    {
                        BackgroundTransparency = 1,
                        margin = {
                            top = a1.props.contentPaddingTop,
                            bottom = a1.props.contentPaddingBottom,
                            left = a1.props.contentPaddingLeft,
                            right = a1.props.contentPaddingRight,
                        },
                        width = UDim.new(1, 0),
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    },
                    a1.props[Roact.Children]
                ),
            }
        )
    end)
end

return v1