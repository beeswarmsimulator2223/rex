-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.PlayerLabel
-- Decompile time: 9.78 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local Cryo = InGameMenuDependencies.Cryo
local t = InGameMenuDependencies.t
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Parent = script.Parent.Parent
local FFlagLuaMenuPerfImprovements = require(Parent.Flags.FFlagLuaMenuPerfImprovements)
local Assets = require(Parent.Resources.Assets)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Foundation = require(CorePackages.Packages.Foundation)
local Image = Foundation.Image
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local withCursorMigration = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.withSelectionCursorProvider
else
    Foundation.UNSTABLE.withCursorMigration
local CursorType = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.CursorKind
else
    Foundation.Enums.CursorType
local OpenTypeSupport = UIBlox.Utility.OpenTypeSupport
local u64 = {}
u64.AnchorPoint = Vector2.new(0, 0.5)
u64.Position = UDim2.new(0, 24, 0.5, 0)
u64.Size = UDim2.new(0, 44, 0, 44)
local validatePropsWithForwardRef = (require(CorePackages.Workspace.Packages.RoactUtils)).validatePropsWithForwardRef
local GetFFlagLuaAppEnableOpenTypeSupport = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagLuaAppEnableOpenTypeSupport
local GetFFlagLuaAppEnableOpenTypeIGMFix = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagLuaAppEnableOpenTypeIGMFix
local u107 = Roact.PureComponent:extend("PlayerLabel")
local strictInterface = t.strictInterface
local v1 = {
    userId = t.number,
    username = t.string,
    isOnline = t.boolean,
    isSelected = t.boolean,
    LayoutOrder = t.integer,
    Visible = t.optional(t.boolean),
    onActivated = t.optional(t.callback),
}
v1[Roact.Children] = (t.optional(t.table))
v1[Roact.Change.AbsolutePosition] = (t.optional(t.callback))
v1[Roact.Ref] = (t.optional(t.union(t.callback, t.table)))
u107.validateProps = strictInterface(validatePropsWithForwardRef(v1))
u107.defaultProps = {Visible = true}

if FFlagLuaMenuPerfImprovements then
    function u107.init(a1) -- Line: 82
        function a1.onActivated() -- Line: 83; upvalues: a1 (val)
            a1.props.onActivated(a1.props.userId)
        end
    end
end

function u107:renderButtons() -- Line: 89; upvalues: Roact (val), Cryo (val)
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
                    Padding = UDim.new(0, 12),
                }
            ),
        }
    ))
end

function u107:renderWithSelectionCursor(a2)
    -- Line: 104
    -- upvalues: withFoundationOrUIBloxStyle (val), FFlagLuaMenuPerfImprovements (val), Roact (val), CursorType (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), Cryo (val), u64 (val), Assets (val)
    -- upvalues: ImageSetLabel (val), ThemedTextLabel (val), GetFFlagLuaAppEnableOpenTypeSupport (val)
    -- upvalues: GetFFlagLuaAppEnableOpenTypeIGMFix (val), OpenTypeSupport (val)
    local props = self.props
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 107
            return {
                Theme = {
                    BackgroundContrast = {
                        Color = a1.Color.Surface.Surface_100.Color3,
                        Transparency = a1.Color.Surface.Surface_100.Transparency,
                    },
                    UIDefault = {
                        Color = a1.Color.Shift.Shift_200.Color3,
                        Transparency = a1.Color.Shift.Shift_200.Transparency,
                    },
                    OnlineStatus = {
                        Color = a1.Color.System.Success.Color3,
                        Transparency = a1.Color.System.Success.Transparency,
                    },
                },
            }
        end,
        function(a1)
            -- Line: 115
            -- upvalues: self (val), FFlagLuaMenuPerfImprovements (upval), Roact (upval), props (val), a2 (val)
            -- upvalues: CursorType (upval), FFlagCoreUiMigrateUIBloxToFoundation (upval), Image (upval), Cryo (upval)
            -- upvalues: u64 (upval), Assets (upval), ImageSetLabel (upval), ThemedTextLabel (upval)
            -- upvalues: GetFFlagLuaAppEnableOpenTypeSupport (upval), GetFFlagLuaAppEnableOpenTypeIGMFix (upval)
            -- upvalues: OpenTypeSupport (upval)
            local v1, v2
            local BackgroundContrast = a1.Theme.BackgroundContrast

            if self.props.isSelected then
                BackgroundContrast = {Transparency = 0, Color = Color3.fromRGB(48, 50, 52)}
            end

            local onActivated = self.props.onActivated

            if FFlagLuaMenuPerfImprovements then
                onActivated = self.props.onActivated and self.onActivated or nil
            end

            local forwardRef = self.props.forwardRef
            local createElement = Roact.createElement
            local v3 = {
                BackgroundTransparency = BackgroundContrast.Transparency,
                BackgroundColor3 = BackgroundContrast.Color,
                BorderSizePixel = 0,
                LayoutOrder = props.LayoutOrder,
                Size = UDim2.new(1, 0, 0, 70),
                Visible = props.Visible,
                Text = "",
                AutoButtonColor = false,
                [Roact.Event.Activated] = onActivated,
            }
            v3[Roact.Change.AbsolutePosition] = self.props[Roact.Change.AbsolutePosition]
            v3[Roact.Ref] = forwardRef
            v3.SelectionImageObject = a2(CursorType.Square)
            local v4 = {}
            local v5 = if not FFlagCoreUiMigrateUIBloxToFoundation then
                Roact.createElement(
                    ImageSetLabel,
                    Cryo.Dictionary.join(
                        u64,
                        {
                            BackgroundTransparency = 1,
                            ZIndex = 3,
                            Image = Assets.Images.CircleCutout,
                            ImageColor3 = BackgroundContrast.Color,
                        }
                    )
                )
            else
                Roact.createElement(
                    Image,
                    Cryo.Dictionary.join(
                        u64,
                        {
                            ZIndex = 3,
                            Image = Assets.Images.CircleCutout,
                            imageStyle = {Transparency = 0, Color3 = BackgroundContrast.Color},
                        }
                    )
                )
            v4.PlayerCutout = v5

            if not FFlagCoreUiMigrateUIBloxToFoundation then
                local createElement_5 = Roact.createElement
                local join_4 = Cryo.Dictionary.join
                v2 = {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Image = 0 < props.userId
                        and "rbxthumb://type=AvatarHeadShot&id=" .. props.userId .. "&w=48&h=48"
                        or "",
                }
                v5 = createElement_5(ImageSetLabel, join_4(u64, v2))
            else
                local createElement_4 = Roact.createElement
                local join_3 = Cryo.Dictionary.join
                v2 = {
                    ZIndex = 2,
                    Image = 0 < props.userId
                        and "rbxthumb://type=AvatarHeadShot&id=" .. props.userId .. "&w=48&h=48"
                        or "",
                }
                v5 = createElement_4(Image, join_3(u64, v2))
            end

            v4.PlayerIcon = v5
            v4.PlayerBackground = Roact.createElement(
                "Frame",
                Cryo.Dictionary.join(
                    u64,
                    {
                        BackgroundTransparency = 0,
                        BorderSizePixel = 0,
                        BackgroundColor3 = a1.Theme.UIDefault.Color,
                    }
                )
            )

            if not FFlagCoreUiMigrateUIBloxToFoundation then
                local createElement_8 = Roact.createElement
                v1 = {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Image = Assets.Images.Circle,
                }
                local Color_2 = props.isOnline and a1.Theme.OnlineStatus.Color
                    or a1.Theme.UIDefault.Color
                v1.ImageColor3 = Color_2
                v1.Position = UDim2.new(0, 80, 0.5, 0)
                v1.Size = UDim2.new(0, 16, 0, 16)
                v5 = createElement_8(ImageSetLabel, v1)
            else
                local createElement_7 = Roact.createElement
                v1 = {AnchorPoint = Vector2.new(0, 0.5), Image = Assets.Images.Circle}
                local v6 = {Transparency = 0}
                local Color = props.isOnline and a1.Theme.OnlineStatus.Color
                    or a1.Theme.UIDefault.Color
                v6.Color3 = Color
                v1.imageStyle = v6
                v1.Position = UDim2.new(0, 80, 0.5, 0)
                v1.Size = UDim2.new(0, 16, 0, 16)
                v5 = createElement_7(Image, v1)
            end

            v4.OnlineIndicator = v5
            local createElement_9 = Roact.createElement
            v1 = {fontKey = "Header2", themeKey = "TextEmphasis"}
            v1.AnchorPoint = Vector2.new(0, 0.5)
            v1.Position = UDim2.new(0, 100, 0.5, 0)
            v1.Size = UDim2.new(0, 219, 0, 22)
            v1.Text = props.username
            v1.TextXAlignment = Enum.TextXAlignment.Left
            v1.TextTruncate = Enum.TextTruncate.AtEnd
            v1.OpenTypeFeatures = if not GetFFlagLuaAppEnableOpenTypeSupport() then
                nil
            else
                if not GetFFlagLuaAppEnableOpenTypeIGMFix() then
                    nil
                else
                    OpenTypeSupport:getUserNameStylisticAlternative()
            v4.UsernameLabel = createElement_9(ThemedTextLabel, v1)
            v4.ButtonContainer = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -24, 0, 0),
                    Size = UDim2.new(0, 0, 1, 0),
                },
                self:renderButtons()
            )

            return createElement("TextButton", v3, v4)
        end
    )
end

function u107.render(a1) -- Line: 234; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 235; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 240; upvalues: Roact (val), u107 (val), Cryo (val)
    return Roact.createElement(
        u107,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)