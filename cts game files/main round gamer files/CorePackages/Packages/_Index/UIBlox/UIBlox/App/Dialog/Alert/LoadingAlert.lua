-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Alert.LoadingAlert
-- Decompile time: 3.48 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Alert = require(Parent_3.Alert)
local AlertType = require(Parent_3.Enum.AlertType)
local FitFrameOnAxis = (require(Parent_2.FitFrame)).FitFrameOnAxis
local Foundation = require(Parent_2.Foundation)
local Loading = Foundation.Loading
local IconSize = Foundation.Enums.IconSize
local ImageSetComponent = require(Parent.Core.ImageSet.ImageSetComponent)
local withStyle = require(Parent.Core.Style.withStyle)
local v1 = Roact.PureComponent:extend("LoadingAlert")
v1.validateProps = t.strictInterface({
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    screenSize = t.Vector2,
    onMounted = t.optional(t.callback),
    titleIcon = t.optional(t.union(t.table, t.string)),
    title = t.string,
})

function v1.init(a1) -- Line: 45; upvalues: Roact (val), Loading (val), IconSize (val)
    function a1.renderMiddleContent() -- Line: 46; upvalues: Roact (upval), Loading (upval), IconSize (upval)
        return Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 48)},
            {
                Spinner = Roact.createElement(
                    Loading,
                    {
                        size = IconSize.Large,
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                    }
                ),
            }
        )
    end
end

function v1.render(a1)
    -- Line: 60
    -- upvalues: withStyle (val), Roact (val), Alert (val), AlertType (val), FitFrameOnAxis (val)
    -- upvalues: ImageSetComponent (val)
    return withStyle(function(a1_2)
        -- Line: 61
        -- upvalues: Roact (upval), Alert (upval), a1 (val), AlertType (upval), FitFrameOnAxis (upval)
        -- upvalues: ImageSetComponent (upval)
        local Theme = a1_2.Theme
        local createElement = Roact.createElement
        local v1 = Alert
        local v2 = {
            maxWidth = 400,
            minWidth = 272,
            anchorPoint = a1.props.anchorPoint,
            alertType = AlertType.Loading,
        }
        v2.margin = {top = 0, bottom = 24, left = 24, right = 24}
        v2.middleContent = a1.renderMiddleContent
        v2.onMounted = a1.props.onMounted
        v2.position = a1.props.position
        v2.screenSize = a1.props.screenSize
        v2.title = a1.props.title
        v2.titleContent = a1.props.titleIcon
            and function()
                -- Line: 81
                -- upvalues: Roact (upval), FitFrameOnAxis (upval), ImageSetComponent (upval), a1 (upval), Theme (val)
                return Roact.createElement(
                    FitFrameOnAxis,
                    {
                        BackgroundTransparency = 1,
                        contentPadding = UDim.new(0, 8),
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        margin = {top = 12, bottom = 0, left = 0, right = 0},
                        minimumSize = UDim2.new(1, 0, 0, 0),
                    },
                    {
                        Icon = Roact.createElement(
                            ImageSetComponent.Label,
                            {
                                BackgroundTransparency = 1,
                                Image = a1.props.titleIcon,
                                ImageColor3 = Theme.IconEmphasis.Color,
                                ImageTransparency = Theme.IconEmphasis.Transparency,
                                Size = UDim2.new(0, 48, 0, 48),
                            }
                        ),
                    }
                )
            end
            or nil

        return createElement(v1, v2)
    end)
end

return v1