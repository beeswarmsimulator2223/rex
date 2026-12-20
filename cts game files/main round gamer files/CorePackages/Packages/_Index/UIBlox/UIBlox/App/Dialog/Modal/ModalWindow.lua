-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Modal.ModalWindow
-- Decompile time: 4.96 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local FitFrameVertical = (require(Parent_3.FitFrame)).FitFrameVertical
local Images = require(Parent.ImageSet.Images)
local withStyle = require(Parent_2.Core.Style.withStyle)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local getModalWindowWidth = require(Parent_4.getModalWindowWidth)
local u38 = Rect.new(8, 8, 9, 9)
local v1 = Roact.PureComponent:extend("ModalWindow")
local strictInterface = t.strictInterface
local v2 = {isFullHeight = t.boolean, screenSize = t.Vector2}
v2[Roact.Children] = t.table
v2.position = t.optional(t.UDim2)
v2.anchorPoint = t.optional(t.Vector2)
v2.distanceFromTop = t.optional(t.number)
v1.validateProps = strictInterface(v2)
v1.defaultProps = {distanceFromTop = 0}

function v1.init(a1) -- Line: 48; upvalues: Roact (val)
    local v1, v2 = Roact.createBinding(Vector2.new(0, 0))
    a1.contentSize = v1
    a1.changeContentSize = v2
end

function v1.isFullWidth(a1, a2) -- Line: 53
    return a2 < 540
end

function v1.render(a1)
    -- Line: 57
    -- upvalues: withStyle (val), getModalWindowWidth (val), Roact (val), ImageSetComponent (val), Images (val)
    -- upvalues: u38 (val), FitFrameVertical (val)
    return withStyle(function(a1_2)
        -- Line: 58
        -- upvalues: a1 (val), getModalWindowWidth (upval), Roact (upval), ImageSetComponent (upval), Images (upval)
        -- upvalues: u38 (upval), FitFrameVertical (upval)
        local v1, v2, v3
        local Theme = a1_2.Theme
        local screenSize = a1.props.screenSize
        local v4 = UDim.new(0, getModalWindowWidth(screenSize.X))

        if not a1:isFullWidth(screenSize.X) then
            v1 = Vector2.new(0.5, 0.5)
            v2 = "component_assets/circle_17"
            v3 = a1.props.position or UDim2.new(0.5, 0, 0.5, 0)
        else
            v1 = Vector2.new(0.5, 1)
            v2 = "component_assets/bullet_17"
            v3 = a1.props.position or UDim2.new(0.5, 0, 1, 0)
        end

        v1 = a1.props.anchorPoint or v1

        if a1.props.isFullHeight then
            local v5

            if not (0 < a1.props.distanceFromTop) then
                v5 = UDim.new(1, 0)

                if 540 <= screenSize.X and 700 <= screenSize.Y then
                    v5 = UDim.new(0.8, 0)
                end
            else
                v5 = UDim.new(1, -a1.props.distanceFromTop)
            end

            return Roact.createElement(
                ImageSetComponent.Button,
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    ClipsDescendants = true,
                    Selectable = false,
                    Position = v3,
                    Size = UDim2.new(v4, v5),
                    AnchorPoint = v1,
                    Image = Images[v2],
                    ImageColor3 = Theme.BackgroundUIDefault.Color,
                    ImageTransparency = Theme.BackgroundUIDefault.Transparency,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = u38,
                },
                {
                    BackgroundImage = Roact.createElement(
                        ImageSetComponent.Label,
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 1, 0),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.new(0.5, 0, 0.5, 0),
                        },
                        a1.props[Roact.Children]
                    ),
                }
            )
        end

        local createElement_3 = Roact.createElement
        local Button_2 = ImageSetComponent.Button
        local v6 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            ClipsDescendants = true,
            Selectable = false,
            Position = v3,
            Size = a1.contentSize:map(function(a1) -- Line: 112
                return UDim2.new(0, a1.X, 0, a1.Y)
            end),
            AnchorPoint = v1,
            Image = Images[v2],
            ImageColor3 = Theme.BackgroundUIDefault.Color,
            ImageTransparency = Theme.BackgroundUIDefault.Transparency,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = u38,
        }
        local v7 = {}
        local createElement_4 = Roact.createElement
        local v8 = FitFrameVertical
        local v9 = {
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            width = v4,
        }

        v9[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 133; upvalues: a1 (upval)
            a1.changeContentSize(a1_2.AbsoluteSize)
        end

        v7.BackgroundImage = createElement_4(v8, v9, a1.props[Roact.Children])

        return createElement_3(Button_2, v6, v7)
    end)
end

return v1