-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.PlayerLabelV2
-- Decompile time: 7.66 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local Cryo = InGameMenuDependencies.Cryo
local t = InGameMenuDependencies.t
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Foundation = require(CorePackages.Packages.Foundation)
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
local Parent = script.Parent.Parent
local FFlagLuaMenuPerfImprovements = require(Parent.Flags.FFlagLuaMenuPerfImprovements)
local GetFFlagLuaAppEnableOpenTypeSupport = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagLuaAppEnableOpenTypeSupport
local GetFFlagLuaAppEnableOpenTypeIGMFix = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagLuaAppEnableOpenTypeIGMFix
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Image = Foundation.Image
local u75 = {}
u75.AnchorPoint = Vector2.new(0, 1)
u75.Position = UDim2.new(0, 24, 1, 1)
u75.Size = UDim2.new(0, 56, 0, 56)
local validatePropsWithForwardRef = (require(CorePackages.Workspace.Packages.RoactUtils)).validatePropsWithForwardRef
local u104 = Roact.PureComponent:extend("PlayerLabelV2")
local strictInterface = t.strictInterface
local v1 = {
    userId = t.number,
    username = t.string,
    displayName = t.string,
    isOnline = t.boolean,
    isSelected = t.boolean,
    LayoutOrder = t.integer,
    Visible = t.optional(t.boolean),
    onActivated = t.optional(t.callback),
}
v1[Roact.Children] = (t.optional(t.table))
v1[Roact.Change.AbsolutePosition] = (t.optional(t.callback))
v1[Roact.Ref] = (t.optional(t.union(t.callback, t.table)))
u104.validateProps = strictInterface(validatePropsWithForwardRef(v1))
u104.defaultProps = {Visible = true}

if FFlagLuaMenuPerfImprovements then
    function u104.init(a1) -- Line: 78
        function a1.onActivated() -- Line: 79; upvalues: a1 (val)
            a1.props.onActivated(a1.props.userId)
        end
    end
end

function u104:renderButtons() -- Line: 85; upvalues: Roact (val), Cryo (val)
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

function u104:renderWithSelectionCursor(a2)
    -- Line: 100
    -- upvalues: withFoundationOrUIBloxStyle (val), FFlagLuaMenuPerfImprovements (val), Roact (val), CursorType (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), Cryo (val), u75 (val), ImageSetLabel (val)
    -- upvalues: ThemedTextLabel (val), GetFFlagLuaAppEnableOpenTypeSupport (val)
    -- upvalues: GetFFlagLuaAppEnableOpenTypeIGMFix (val), OpenTypeSupport (val)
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
        function(a1) -- Line: 110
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
                },
            }
        end,
        function(a1)
            -- Line: 117
            -- upvalues: self (val), FFlagLuaMenuPerfImprovements (upval), Roact (upval), props (val), a2 (val)
            -- upvalues: CursorType (upval), FFlagCoreUiMigrateUIBloxToFoundation (upval), Image (upval), Cryo (upval)
            -- upvalues: u75 (upval), ImageSetLabel (upval), ThemedTextLabel (upval), displayName (val)
            -- upvalues: GetFFlagLuaAppEnableOpenTypeSupport (upval), GetFFlagLuaAppEnableOpenTypeIGMFix (upval)
            -- upvalues: OpenTypeSupport (upval)
            local v1, v2, v3
            local BackgroundContrast = a1.Theme.BackgroundContrast

            if self.props.isSelected then
                BackgroundContrast = a1.Theme.BackgroundOnHover
            end

            local onActivated = self.props.onActivated

            if FFlagLuaMenuPerfImprovements then
                onActivated = self.props.onActivated and self.onActivated or nil
            end

            local forwardRef = self.props.forwardRef
            local createElement = Roact.createElement
            local v4 = {
                BackgroundTransparency = BackgroundContrast.Transparency,
                BackgroundColor3 = BackgroundContrast.Color,
                BorderSizePixel = 0,
                LayoutOrder = props.LayoutOrder,
                Size = UDim2.new(1, 0, 0, 71),
                Visible = props.Visible,
                Text = "",
                AutoButtonColor = false,
                [Roact.Event.Activated] = onActivated,
            }
            v4[Roact.Change.AbsolutePosition] = self.props[Roact.Change.AbsolutePosition]
            v4[Roact.Ref] = forwardRef
            v4.SelectionImageObject = a2(CursorType.Square)
            local v5 = {}

            if not FFlagCoreUiMigrateUIBloxToFoundation then
                local createElement_3 = Roact.createElement
                local join_2 = Cryo.Dictionary.join
                v1 = {BackgroundTransparency = 1, ZIndex = 2}
                v2 = props.isOnline and Color3.fromRGB(255, 255, 255)
                    or Color3.fromRGB(115, 115, 115)
                v1.ImageColor3 = v2
                v1.Image = 0 < props.userId
                    and "rbxthumb://type=AvatarHeadShot&id=" .. props.userId .. "&w=60&h=60"
                    or ""
                v3 = createElement_3(ImageSetLabel, join_2(u75, v1))
            else
                local createElement_2 = Roact.createElement
                local join = Cryo.Dictionary.join
                v1 = {
                    ZIndex = 2,
                    Image = 0 < props.userId
                        and "rbxthumb://type=AvatarHeadShot&id=" .. props.userId .. "&w=60&h=60"
                        or "",
                }
                v2 = {Transparency = 0}
                local v6 = props.isOnline and Color3.fromRGB(255, 255, 255)
                    or Color3.fromRGB(115, 115, 115)
                v2.Color3 = v6
                v1.imageStyle = v2
                v3 = createElement_2(Image, join(u75, v1))
            end

            v5.PlayerIcon = v3
            v5.DisplayNameLabel = Roact.createElement(
                ThemedTextLabel,
                {
                    fontKey = "Header2",
                    themeKey = "TextEmphasis",
                    Position = UDim2.new(0, 104, 0, 14),
                    AnchorPoint = Vector2.new(0, 0),
                    Size = UDim2.new(0, 219, 0, 22),
                    Text = displayName,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            )
            local createElement_5 = Roact.createElement
            local v7 = {
                fontKey = "Header2",
                themeKey = "TextDefault",
                Position = UDim2.new(0, 104, 0, 36),
                Size = UDim2.new(0, 219, 0, 22),
                Text = "@" .. props.username,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
            v7.OpenTypeFeatures = if not GetFFlagLuaAppEnableOpenTypeSupport() then
                nil
            else
                if not GetFFlagLuaAppEnableOpenTypeIGMFix() then
                    nil
                else
                    OpenTypeSupport:getUserNameStylisticAlternative()
            v5.UsernameLabel = createElement_5(ThemedTextLabel, v7)
            v5.ButtonContainer = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -24, 0, 0),
                    Size = UDim2.new(0, 0, 1, 0),
                },
                self:renderButtons()
            )

            return createElement("TextButton", v4, v5)
        end
    )
end

function u104.render(a1) -- Line: 205; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 206; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 211; upvalues: Roact (val), u104 (val), Cryo (val)
    return Roact.createElement(
        u104,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)