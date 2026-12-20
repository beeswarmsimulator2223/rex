-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.PlayerCell
-- Decompile time: 12.45 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local React = require(CorePackages.Packages.React)
local VerifiedBadges = require(CorePackages.Workspace.Packages.VerifiedBadges)
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local Cryo = InGameMenuDependencies.Cryo
local t = InGameMenuDependencies.t
local Cell = UIBlox.App.Table.Cell
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Foundation = require(CorePackages.Packages.Foundation)
local Image = Foundation.Image
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local LoadableImage = UIBlox.App.Loading.LoadableImage
local LoadingStrategy = UIBlox.App.Loading.Enum.LoadingStrategy
local Images = UIBlox.App.ImageSet.Images
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local withCursorMigration = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.withSelectionCursorProvider
else
    Foundation.UNSTABLE.withCursorMigration
local Parent = script.Parent.Parent
local Assets = require(Parent.Resources.Assets)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local u79 = UDim.new(0, 24)
local v1 = Roact.PureComponent:extend("PlayerCell")
local strictInterface = t.strictInterface
local v2 = {
    userId = t.number,
    username = t.string,
    displayName = t.optional(t.string),
    hasVerifiedBadge = t.optional(t.boolean),
    isOnline = t.optional(t.boolean),
    isSelected = t.optional(t.boolean),
    LayoutOrder = t.union(t.integer, t.table),
    Visible = t.optional(t.boolean),
    loadingStrategy = t.optional(LoadingStrategy.isEnumValue),
    onActivated = t.optional(t.callback),
    memoKey = t.optional(t.number),
}
v2[Roact.Children] = (t.optional(t.table))
v2[Roact.Change.AbsolutePosition] = (t.optional(t.callback))
v2.forwardRef = t.optional(t.union(t.callback, t.table))
v2.UserInputService = t.optional(t.union(t.Instance, t.table))
v1.validateProps = strictInterface(v2)
v1.defaultProps = {Visible = true, UserInputService = UserInputService}

function v1.init(a1) -- Line: 71
    function a1.onActivated() -- Line: 72; upvalues: a1 (val)
        if a1.props.onActivated and a1.props.userId then
            a1.props.onActivated(a1.props.userId)
        end
    end
end

function v1:renderButtons() -- Line: 79; upvalues: Roact (val), Cryo (val)
    return (Cryo.Dictionary.join(
        self.props[Roact.Children] or {},
        {
            List = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 5),
                }
            ),
        }
    ))
end

function v1:renderWithSelectionCursor(a2)
    -- Line: 94
    -- upvalues: withFoundationOrUIBloxStyle (val), Roact (val), u79 (val), LoadableImage (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), ImageSetLabel (val), Images (val)
    -- upvalues: Assets (val), Cell (val), VerifiedBadges (val), ThemedTextLabel (val)
    local displayName
    local props = self.props

    if props.displayName == "" then
        displayName = props.username
    else
        displayName = props.displayName

        if not displayName then
            displayName = props.username
        end
    end

    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 104
            return {
                Theme = {
                    BackgroundContrast = {
                        Color = a1.Color.Surface.Surface_100.Color3,
                        Transparency = a1.Color.Surface.Surface_100.Transparency,
                    },
                    BackgroundOnHover = {
                        Color = a1.Color.State.Hover.Color3,
                        Transparency = a1.Color.State.Hover.Transparency,
                    },
                    OnlineStatus = {
                        Color = a1.Color.System.Success.Color3,
                        Transparency = a1.Color.System.Success.Transparency,
                    },
                },
            }
        end,
        function(a1)
            -- Line: 112
            -- upvalues: self (val), Roact (upval), u79 (upval), LoadableImage (upval), props (val)
            -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Image (upval), ImageSetLabel (upval)
            -- upvalues: Images (upval), Assets (upval), Cell (upval), VerifiedBadges (upval), ThemedTextLabel (upval)
            -- upvalues: displayName (val)
            local v1
            local BackgroundContrast = a1.Theme.BackgroundContrast
            local v2 = 1.1

            if self.props.isSelected then
                BackgroundContrast = a1.Theme.BackgroundOnHover
                v2 = 0.23
            end

            local Color = BackgroundContrast.Color
            local v3 = {
                Corner = Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, 3)}
                ),
            }
            v3.Border = Roact.createElement(
                "UIStroke",
                {
                    Transparency = 0,
                    Thickness = 2,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Color = Color3.new(Color.R * v2, Color.G * v2, Color.B * v2),
                }
            )
            local v4 = {
                BorderRadius = Roact.createElement(
                    "UICorner",
                    {CornerRadius = u79}
                ),
            }
            local createElement_4 = Roact.createElement
            local v5 = {
                BackgroundTransparency = 1,
                ZIndex = 2,
                LayoutOrder = 1,
                useShimmerAnimationWhileLoading = true,
                loadingStrategy = self.props.loadingStrategy,
                Size = UDim2.fromScale(1, 1),
            }
            local v6 = props.isOnline and Color3.fromRGB(255, 255, 255)
                or Color3.fromRGB(115, 115, 115)
            v5.ImageColor3 = v6
            v5.Image = 0 < props.userId
                and "rbxthumb://type=AvatarHeadShot&id=" .. props.userId .. "&w=60&h=60"
                or ""

            function v5.renderOnFailed()
                -- Line: 152
                -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Roact (upval), Image (upval), u79 (upval)
                -- upvalues: ImageSetLabel (upval), Images (upval)
                if FFlagCoreUiMigrateUIBloxToFoundation then
                    return Roact.createElement(
                        Image,
                        {
                            Image = "icons/common/user",
                            ZIndex = 2,
                            LayoutOrder = 1,
                            Size = UDim2.fromScale(1, 1),
                            cornerRadius = u79,
                        }
                    )
                end

                return Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        ZIndex = 2,
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(1, 1),
                        Image = Images["icons/common/user"],
                    },
                    {
                        Corner = Roact.createElement(
                            "UICorner",
                            {CornerRadius = u79}
                        ),
                    }
                )
            end

            v5.cornerRadius = u79
            v4.PlayerIcon = createElement_4(LoadableImage, v5)

            if not self.props.isOnline then
                v1 = nil
            else
                if not FFlagCoreUiMigrateUIBloxToFoundation then
                    local createElement_6 = Roact.createElement
                    v5 = {
                        ZIndex = 3,
                        AnchorPoint = Vector2.new(1, 1),
                        Image = Assets.Images.Circle,
                    }
                    v5.ImageColor3 = props.isOnline and a1.Theme.OnlineStatus.Color or nil
                    v5.Position = UDim2.new(1, -3, 1, -3)
                    v5.Size = UDim2.new(0, 6, 0, 6)
                    v1 = createElement_6(ImageSetLabel, v5, v3)
                else
                    local createElement_5 = Roact.createElement
                    v5 = {
                        ZIndex = 3,
                        AnchorPoint = Vector2.new(1, 1),
                        Image = Assets.Images.Circle,
                    }
                    v5.imageStyle = {
                        Transparency = 0,
                        Color3 = props.isOnline and a1.Theme.OnlineStatus.Color or nil,
                    }
                    v5.Position = UDim2.new(1, -3, 1, -3)
                    v5.Size = UDim2.new(0, 6, 0, 6)
                    v1 = createElement_5(Image, v5, v3)
                end

                if not v1 then
                    v1 = nil
                end
            end

            v4.OnlineIndicator = v1
            local createElement_7 = Roact.createElement
            local v7 = Cell
            v5 = {}
            v6 = self.props.isSelected
                and Roact.createElement(
                    "Frame",
                    {
                        Size = UDim2.new(1, 0, 1, 0),
                        BackgroundColor3 = Color,
                        BackgroundTransparency = BackgroundContrast.Transparency,
                    }
                )
                or nil
            v5.background = v6
            v5.onActivated = self.onActivated
            v5[Roact.Change.AbsolutePosition] = self.props[Roact.Change.AbsolutePosition]
            v5[Roact.Ref] = self.props.forwardRef or nil
            v5.layoutOrder = props.LayoutOrder
            v5.size = UDim2.new(1, 0, 0, 72)
            local createElement_9 = Roact.createElement
            local v8 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0, 0),
                Size = UDim2.new(1, -20, 0, 72),
                AutomaticSize = Enum.AutomaticSize.XY,
            }
            local v9 = {
                HeadListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
            }
            local v10 = if not FFlagCoreUiMigrateUIBloxToFoundation then
                Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        Image = Images["component_assets/userBG_dark"],
                        Size = UDim2.new(0, 48, 0, 48),
                    },
                    v4
                )
            else
                Roact.createElement(
                    Image,
                    {Image = "component_assets/userBG_dark", Size = UDim2.new(0, 48, 0, 48)},
                    v4
                )
            v9.AvatarBackground = v10
            local createElement_13 = Roact.createElement
            local v11 = {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(1, -68, 0, 72),
                Position = UDim2.fromOffset(48, 0),
                AnchorPoint = Vector2.new(0, 0.5),
            }
            local v12 = {
                NameListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
                NamePadding = Roact.createElement(
                    "UIPadding",
                    {PaddingLeft = UDim.new(0, 6)}
                ),
            }
            local createElement_16 = Roact.createElement
            local EmojiWrapper = VerifiedBadges.EmojiWrapper
            local v13 = {
                emoji = if not props.hasVerifiedBadge then "" else VerifiedBadges.emoji.verified,
                automaticSize = Enum.AutomaticSize.None,
                size = UDim2.new(1, -40, 0, 20),
            }
            local v14 = {}
            local createElement_17 = Roact.createElement
            local v15 = {
                fontKey = "CaptionHeader",
                themeKey = "TextEmphasis",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Text = displayName or props.username,
                Size = UDim2.new(1, 0, 0, 20),
                AutomaticSize = if not props.hasVerifiedBadge then
                    Enum.AutomaticSize.None
                else
                    Enum.AutomaticSize.XY,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
            v14.DisplayNameLabel = createElement_17(ThemedTextLabel, v15)
            v12.DisplayNameLabel = createElement_16(EmojiWrapper, v13, v14)
            v12.UsernameLabel = Roact.createElement(
                ThemedTextLabel,
                {
                    fontKey = "Footer",
                    themeKey = "TextDefault",
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Size = UDim2.new(1, 0, 0, 14),
                    Text = "@" .. props.username,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            )
            v9.NameContainer = createElement_13("Frame", v11, v12)
            v5.head = createElement_9("Frame", v8, v9)
            v5.tail = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, 0, 0, 0),
                    Size = UDim2.new(0, 0, 1, 0),
                },
                self:renderButtons()
            )

            return createElement_7(v7, v5)
        end
    )
end

function v1.render(a1) -- Line: 291; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 292; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

return React.memo(
    v1,
    function(a1, a2) -- Line: 297; upvalues: Roact (val)
        local v1 = false

        if a1.isSelected == a2.isSelected then
            v1 = false

            if a1.isOnline == a2.isOnline then
                v1 = false

                if a1[Roact.Change.AbsolutePosition] == a2[Roact.Change.AbsolutePosition] then
                    v1 = false

                    if a1.forwardRef == a2.forwardRef then
                        v1 = false

                        if a1.memoKey == a2.memoKey then
                            v1 = a1.loadingStrategy == a2.loadingStrategy
                        end
                    end
                end
            end
        end

        return v1
    end
)