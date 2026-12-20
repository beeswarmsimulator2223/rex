-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationCommon.IconButton
-- Decompile time: 6.26 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local IconSize = Foundation.Enums.IconSize
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local FFlagCoreUiMigrateUIBloxToFoundation = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagCoreUiMigrateUIBloxToFoundation
local Connection = script.Parent.Parent.Connection
local WithLayoutValues = (require(Connection.LayoutValues)).WithLayoutValues
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local v1 = Roact.PureComponent:extend("IconButton")
v1.validateProps = t.strictInterface({
    size = t.UDim2,
    position = t.UDim2,
    backgroundColor = t.Color3,
    icon = t.union(t.string, t.table),
    showBackground = t.boolean,
    onActivated = t.optional(t.callback),
})

function v1.init(a1) -- Line: 32
    a1.state = {isHovered = false, isPressed = false}
end

function v1.render(a1)
    -- Line: 39
    -- upvalues: WithLayoutValues (val), withFoundationOrUIBloxStyle (val), FFlagCoreUiMigrateUIBloxToFoundation (val)
    -- upvalues: Roact (val), Foundation (val), IconSize (val), ImageSetLabel (val)
    return WithLayoutValues(function(a1_2)
        -- Line: 40
        -- upvalues: withFoundationOrUIBloxStyle (upval), a1 (val), FFlagCoreUiMigrateUIBloxToFoundation (upval)
        -- upvalues: Roact (upval), Foundation (upval), IconSize (upval), ImageSetLabel (upval)
        return withFoundationOrUIBloxStyle(
            function(a1) -- Line: 41
                return {
                    Theme = {
                        BackgroundOnHover = {
                            Color = a1.Color.State.Hover.Color3,
                            Transparency = a1.Color.State.Hover.Transparency,
                        },
                        BackgroundOnPress = {
                            Color = a1.Color.State.Press.Color3,
                            Transparency = a1.Color.State.Press.Transparency,
                        },
                        IconEmphasis = {
                            Color = a1.Color.Content.Emphasis.Color3,
                            Transparency = a1.Color.Content.Emphasis.Transparency,
                        },
                    },
                }
            end,
            function(a1_3)
                -- Line: 58
                -- upvalues: a1 (upval), FFlagCoreUiMigrateUIBloxToFoundation (upval), Roact (upval), a1_2 (val)
                -- upvalues: Foundation (upval), IconSize (upval), ImageSetLabel (upval)
                local v1
                local BackgroundOnPress = {Transparency = 1, Color = Color3.new(1, 1, 1)}

                if a1.props.onActivated then
                    if a1.state.isPressed then
                        BackgroundOnPress = a1_3.Theme.BackgroundOnPress
                    elseif a1.state.isHovered then
                        BackgroundOnPress = a1_3.Theme.BackgroundOnHover
                    end
                end

                if not FFlagCoreUiMigrateUIBloxToFoundation then
                    v1 = Roact.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            ZIndex = 2,
                            Position = UDim2.new(0.5, 0, 0.5, 0),
                            Size = UDim2.new(0, a1_2.DropDownIconSize, 0, a1_2.DropDownIconSize),
                            Image = a1.props.icon,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                        }
                    )
                else
                    local icon = a1.props.icon
                    v1 = if typeof(icon) ~= "string" then
                        Roact.createElement(
                            Foundation.Image,
                            {
                                BackgroundTransparency = 1,
                                ZIndex = 2,
                                Image = icon.Image,
                                imageRect = {offset = icon.ImageRectOffset, size = icon.ImageRectSize},
                                Size = UDim2.new(0, a1_2.DropDownIconSize, 0, a1_2.DropDownIconSize),
                                imageStyle = {
                                    Color3 = a1_3.Theme.IconEmphasis.Color,
                                    Transparency = a1_3.Theme.IconEmphasis.Transparency,
                                },
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.new(0.5, 0, 0.5, 0),
                            }
                        )
                    else
                        Roact.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                ZIndex = 2,
                                Position = UDim2.new(0.5, 0, 0.5, 0),
                                Size = UDim2.new(0, a1_2.DropDownIconSize, 0, a1_2.DropDownIconSize),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                            },
                            {
                                Icon = Roact.createElement(
                                    Foundation.Icon,
                                    {
                                        name = icon,
                                        size = IconSize.Medium,
                                        style = {
                                            Color3 = a1_3.Theme.IconEmphasis.Color,
                                            Transparency = a1_3.Theme.IconEmphasis.Transparency,
                                        },
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                        Position = UDim2.new(0.5, 0, 0.5, 0),
                                    }
                                ),
                            }
                        )
                end

                local createElement_5 = Roact.createElement
                local v2 = {
                    Text = "",
                    BorderSizePixel = 0,
                    BackgroundTransparency = a1.props.showBackground and a1_2.IconButtonBackgroundTransparency or 1,
                    BackgroundColor3 = a1.props.backgroundColor,
                    Position = a1.props.position,
                    Size = a1.props.size,
                }
                v2[Roact.Event.Activated] = a1.props.onActivated

                v2[Roact.Event.MouseButton1Down] = function() -- Line: 130; upvalues: a1 (upval)
                    a1:setState({isPressed = true})
                end

                v2[Roact.Event.MouseButton1Up] = function() -- Line: 135; upvalues: a1 (upval)
                    a1:setState({isPressed = false})
                end

                v2[Roact.Event.MouseEnter] = function() -- Line: 141; upvalues: a1 (upval)
                    a1:setState({isHovered = true})
                end

                v2[Roact.Event.MouseLeave] = function() -- Line: 147; upvalues: a1 (upval)
                    a1:setState({isHovered = false, isPressed = false})
                end

                return createElement_5(
                    "TextButton",
                    v2,
                    {
                        HoverBackground = Roact.createElement(
                            "Frame",
                            {
                                ZIndex = 1,
                                BorderSizePixel = 0,
                                Size = UDim2.new(1, 0, 1, 0),
                                BackgroundTransparency = BackgroundOnPress.Transparency,
                                BackgroundColor3 = BackgroundOnPress.Color,
                            }
                        ),
                        ImageButton = v1,
                    }
                )
            end
        )
    end)
end

return v1