-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.Checkbox
-- Decompile time: 3.19 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local v1 = Roact.PureComponent:extend("Checkbox")
v1.defaultProps = {activated = false}

function v1.render(a1) -- Line: 17; upvalues: UIBlox (val), Roact (val), ImageSetLabel (val), Images (val)
    return UIBlox.Style.withStyle(function(a1_2)
        -- Line: 18
        -- upvalues: Roact (upval), ImageSetLabel (upval), a1 (val), Images (upval)
        local createElement = Roact.createElement
        local v1 = {BackgroundTransparency = 1, Size = UDim2.new(0, 64, 1, 0)}
        local v2 = {
            layout = Roact.createElement(
                "UIListLayout",
                {
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            ),
        }
        local createElement_3 = Roact.createElement
        local v3 = {BackgroundTransparency = 1, Size = UDim2.new(0, 20, 0, 20)}
        local v4 = if not a1.props.activated then
            Images["squircles/hollow"]
        else
            Images["squircles/fill"]
        v3.Image = v4
        local Color3 = if not a1.props.activated then
            a1_2.Theme.IconEmphasis.Color
        else
            a1_2.Tokens.Color.System.Emphasis.Color3
        v3.ImageColor3 = Color3
        v3.ImageTransparency = if not a1.props.activated then
            a1_2.Theme.IconEmphasis.Transparency
        else
            0
        v4 = {
            FillImage = if not a1.props.activated then
                nil
            else
                Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.fromOffset(16, 16),
                        Image = Images["icons/status/success_small"],
                    }
                ),
        }
        v2.image = createElement_3(ImageSetLabel, v3, v4)

        return createElement("Frame", v1, v2)
    end)
end

return v1