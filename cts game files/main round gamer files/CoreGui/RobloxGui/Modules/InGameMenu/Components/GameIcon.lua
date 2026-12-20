-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameIcon
-- Decompile time: 5.90 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Images = UIBlox.App.ImageSet.Images
local AssetImage = require(Parent.Components.AssetImage)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Image = (require(CorePackages.Packages.Foundation)).Image
local FFlagCoreUiMigrateUIBloxToFoundation = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagCoreUiMigrateUIBloxToFoundation
local getGameIconRequestSize = require(Parent.Components.getGameIconRequestSize)
local v1 = Roact.PureComponent:extend("GameIcon")
v1.validateProps = t.strictInterface({
    gameId = t.number,
    iconSize = t.numberMin(0),
    layoutOrder = t.optional(t.number),
    cornerRadius = t.optional(t.UDim),
    Position = t.optional(t.UDim2),
    AnchorPoint = t.optional(t.Vector2),
})

function v1.render(a1)
    -- Line: 38
    -- upvalues: getGameIconRequestSize (val), withFoundationOrUIBloxStyle (val), Roact (val), AssetImage (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), ImageSetLabel (val), Images (val)
    local iconSize = a1.props.iconSize
    local v1 = getGameIconRequestSize(iconSize)
    local gameId = a1.props.gameId
    local cornerRadius = a1.props.cornerRadius
    local v2 = ("rbxthumb://type=GameIcon&id=%d&w=%d&h=%d"):format(gameId, v1, v1)

    if gameId == 0 then
        local u23 = 44

        if iconSize <= 44 then
            u23 = iconSize
        end

        return (withFoundationOrUIBloxStyle(
            function(a1) -- Line: 54
                return {
                    Theme = {
                        PlaceHolder = {
                            Color = a1.Color.Common.Shimmer.Color3,
                            Transparency = a1.Color.Common.Shimmer.Transparency,
                        },
                        UIDefault = {
                            Color = a1.Color.Shift.Shift_200.Color3,
                            Transparency = a1.Color.Shift.Shift_200.Transparency,
                        },
                    },
                }
            end,
            function(a1_2)
                -- Line: 61
                -- upvalues: Roact (upval), AssetImage (upval), iconSize (val), a1 (val)
                -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Image (upval), u23 (ref), cornerRadius (val)
                -- upvalues: ImageSetLabel (upval), Images (upval)
                local v1
                local createElement = Roact.createElement
                local Label = AssetImage.Label
                local v2 = {
                    imageKey = "RoundedRect",
                    Size = UDim2.fromOffset(iconSize, iconSize),
                    ImageColor3 = a1_2.Theme.PlaceHolder.Color,
                    ImageTransparency = a1_2.Theme.PlaceHolder.Transparency,
                    LayoutOrder = a1.props.layoutOrder,
                    Position = a1.props.Position,
                    AnchorPoint = a1.props.AnchorPoint,
                }
                local v3 = {}

                if not FFlagCoreUiMigrateUIBloxToFoundation then
                    local createElement_3 = Roact.createElement
                    local v4 = {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(u23, u23),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Image = Images["icons/imageUnavailable"],
                        ImageColor3 = a1_2.Theme.UIDefault.Color,
                        ImageTransparency = a1_2.Theme.UIDefault.Transparency,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                    }
                    local v5 = {}
                    local v6 = cornerRadius
                        and cornerRadius ~= UDim.new(0, 0)
                            and Roact.createElement(
                                "UICorner",
                                {CornerRadius = cornerRadius}
                            )
                        or nil
                    v5.UICorner = v6
                    v1 = createElement_3(ImageSetLabel, v4, v5)
                else
                    v1 = Roact.createElement(
                        Image,
                        {
                            Image = "icons/imageUnavailable",
                            Size = UDim2.fromOffset(u23, u23),
                            Position = UDim2.fromScale(0.5, 0.5),
                            imageStyle = {
                                Color3 = a1_2.Theme.UIDefault.Color,
                                Transparency = a1_2.Theme.UIDefault.Transparency,
                            },
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            cornerRadius = cornerRadius,
                        }
                    )
                end

                v3.PlaceholderIcon = v1

                return createElement(Label, v2, v3)
            end
        ))
    end

    local createElement = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        Image = v2,
        Size = UDim2.fromOffset(iconSize, iconSize),
        LayoutOrder = a1.props.layoutOrder,
        Position = a1.props.Position,
        AnchorPoint = a1.props.AnchorPoint,
    }
    local v4 = {}
    local v5 = cornerRadius
        and cornerRadius ~= UDim.new(0, 0)
            and Roact.createElement(
                "UICorner",
                {CornerRadius = cornerRadius}
            )
        or nil
    v4.UICorner = v5

    return createElement("ImageLabel", v3, v4)
end

return v1