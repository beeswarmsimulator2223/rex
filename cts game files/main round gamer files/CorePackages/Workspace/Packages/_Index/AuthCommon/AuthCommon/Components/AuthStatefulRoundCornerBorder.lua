-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.AuthStatefulRoundCornerBorder
-- Decompile time: 3.80 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local withStyle = UIBlox.Style.withStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local GetImageData = require(Parent.RobloxAppAssets).GetImageData
local u21 = {Hover = "Hover", Focused = "Focused", Error = "Error", Default = "Default"}
local v1 = Roact.PureComponent:extend("AuthStatefulRoundCornerBorder")
v1.defaultProps = {borderState = u21.Default}

function v1.render(a1)
    -- Line: 27
    -- upvalues: withStyle (val), Roact (val), u21 (val), ImageSetLabel (val), GetImageData (val)
    return withStyle(function(a1_2)
        -- Line: 28
        -- upvalues: a1 (val), Roact (upval), u21 (upval), ImageSetLabel (upval), GetImageData (upval)
        local size = a1.props.size
        local borderState = a1.props.borderState
        local layoutOrder = a1.props.layoutOrder
        local v1 = a1.props[Roact.Children] or {}
        local Color = a1_2.Theme.UIDefault.Color
        local Transparency = a1_2.Theme.UIDefault.Transparency

        if borderState == u21.Focused then
            Color = a1_2.Theme.IconEmphasis.Color
            Transparency = a1_2.Theme.IconEmphasis.Transparency
        elseif borderState == u21.Hover then
            Color = a1_2.Theme.IconDefault.Color
            Transparency = a1_2.Theme.IconDefault.Transparency
        elseif borderState == u21.Error then
            Color = a1_2.Theme.Alert.Color
            Transparency = a1_2.Theme.Alert.Transparency
        end

        if a1.props.borderColorOverride ~= nil then
            Color = a1.props.borderColorOverride
        end

        if a1.props.borderTransparencyOverride ~= nil then
            Transparency = a1.props.borderTransparencyOverride
        end

        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                Size = size,
                LayoutOrder = layoutOrder,
            },
            {
                Boundary = Roact.createElement(
                    ImageSetLabel,
                    {
                        ZIndex = 2,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = Rect.new(9, 9, 9, 9),
                        Image = GetImageData("LuaApp/buttons/buttonStroke") or "LuaApp/buttons/buttonStroke",
                        ImageColor3 = Color,
                        ImageTransparency = Transparency,
                    }
                ),
                ContentWrapper = Roact.createElement(
                    "Frame",
                    {ZIndex = 1, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                    v1
                ),
            }
        )
    end)
end

v1.BorderState = u21

return v1