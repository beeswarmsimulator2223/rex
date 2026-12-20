-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ThemedButton
-- Decompile time: 6.72 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent
local Assets = require(Parent.Resources.Assets)
local divideTransparency = require(Parent.Utility.divideTransparency)
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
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
local v1 = Roact.PureComponent:extend("ThemedButton")
v1.validateProps = t.strictInterface({
    normalThemeKey = t.string,
    hoverThemeKey = t.string,
    imageProps = t.strictInterface({
        Image = t.union(t.string, t.table),
        ScaleType = t.enum(Enum.ScaleType),
        SliceCenter = t.Rect,
    }),
    enabled = t.optional(t.boolean),
    renderChildren = t.callback,
    onActivated = t.callback,
    AnchorPoint = t.optional(t.Vector2),
    LayoutOrder = t.optional(t.integer),
    Position = t.optional(t.UDim2),
    Size = t.optional(t.UDim2),
    Visible = t.optional(t.boolean),
    ButtonRef = t.optional(t.union(t.callback, t.table)),
})
v1.defaultProps = {enabled = true, imageProps = Assets.Images.RoundedRect}

function v1.init(a1) -- Line: 74
    a1:setState({hover = false, press = false})
end

function v1:renderWithSelectionCursor(a2)
    -- Line: 81
    -- upvalues: withFoundationOrUIBloxStyle (val), divideTransparency (val), Roact (val), ImageSetButton (val)
    -- upvalues: CursorType (val)
    local props = self.props
    local normalThemeKey = props.normalThemeKey

    if props.enabled and self.state.hover then
        normalThemeKey = props.hoverThemeKey
    end

    return (withFoundationOrUIBloxStyle(
        function(a1) -- Line: 89
            return {
                Theme = {
                    BackgroundDefault = {
                        Color = a1.Color.Surface.Surface_0.Color3,
                        Transparency = a1.Color.Surface.Surface_0.Transparency,
                    },
                    BackgroundContrast = {
                        Color = a1.Color.Surface.Surface_100.Color3,
                        Transparency = a1.Color.Surface.Surface_100.Transparency,
                    },
                    BackgroundMuted = {
                        Color = a1.Color.Surface.Surface_200.Color3,
                        Transparency = a1.Color.Surface.Surface_200.Transparency,
                    },
                    BackgroundUIDefault = {
                        Color = a1.Color.Surface.Surface_300.Color3,
                        Transparency = a1.Color.Surface.Surface_300.Transparency,
                    },
                    BackgroundUIContrast = {
                        Color = a1.Color.OverMedia.OverMedia_0.Color3,
                        Transparency = a1.Color.OverMedia.OverMedia_0.Transparency,
                    },
                    BackgroundOnHover = {
                        Color = a1.Color.State.Hover.Color3,
                        Transparency = a1.Color.State.Hover.Transparency,
                    },
                    BackgroundOnPress = {
                        Color = a1.Color.State.Press.Color3,
                        Transparency = a1.Color.State.Press.Transparency,
                    },
                    UIDefault = {
                        Color = a1.Color.Shift.Shift_200.Color3,
                        Transparency = a1.Color.Shift.Shift_200.Transparency,
                    },
                    UIMuted = {
                        Color = a1.Color.Shift.Shift_100.Color3,
                        Transparency = a1.Color.Shift.Shift_100.Transparency,
                    },
                    UIEmphasis = {
                        Color = a1.Color.Shift.Shift_400.Color3,
                        Transparency = a1.Color.Shift.Shift_400.Transparency,
                    },
                    ContextualPrimaryDefault = {
                        Color = a1.Color.ActionEmphasis.Background.Color3,
                        Transparency = a1.Color.ActionEmphasis.Background.Transparency,
                    },
                    ContextualPrimaryContent = {
                        Color = a1.Color.ActionEmphasis.Foreground.Color3,
                        Transparency = a1.Color.ActionEmphasis.Foreground.Transparency,
                    },
                    SystemPrimaryDefault = {
                        Color = a1.Color.ActionSubEmphasis.Background.Color3,
                        Transparency = a1.Color.ActionSubEmphasis.Background.Transparency,
                    },
                    SystemPrimaryContent = {
                        Color = a1.Color.ActionSubEmphasis.Foreground.Color3,
                        Transparency = a1.Color.ActionSubEmphasis.Foreground.Transparency,
                    },
                    IconDefault = {
                        Color = a1.Color.Content.Default.Color3,
                        Transparency = a1.Color.Content.Default.Transparency,
                    },
                    IconEmphasis = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                    IconOnHover = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                    TextEmphasis = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                    TextDefault = {
                        Color = a1.Color.Content.Default.Color3,
                        Transparency = a1.Color.Content.Default.Transparency,
                    },
                    TextMuted = {
                        Color = a1.Color.Content.Muted.Color3,
                        Transparency = a1.Color.Content.Muted.Transparency,
                    },
                    TextLink = {
                        Color = a1.Color.Content.Link.Color3,
                        Transparency = a1.Color.Content.Link.Transparency,
                    },
                    Divider = {
                        Color = a1.Color.Stroke.Emphasis.Color3,
                        Transparency = a1.Color.Stroke.Emphasis.Transparency,
                    },
                    Overlay = {
                        Color = a1.Color.Common.Scrim.Color3,
                        Transparency = a1.Color.Common.Scrim.Transparency,
                    },
                    DropShadow = {
                        Color = a1.Color.Common.Shadow.Color3,
                        Transparency = a1.Color.Common.Shadow.Transparency,
                    },
                    NavigationBar = {
                        Color = a1.Color.Common.NavigationBar.Color3,
                        Transparency = a1.Color.Common.NavigationBar.Transparency,
                    },
                    PlaceHolder = {
                        Color = a1.Color.Common.Shimmer.Color3,
                        Transparency = a1.Color.Common.Shimmer.Transparency,
                    },
                    OnlineStatus = {
                        Color = a1.Color.System.Success.Color3,
                        Transparency = a1.Color.System.Success.Transparency,
                    },
                    OfflineStatus = {
                        Color = a1.Color.System.Neutral.Color3,
                        Transparency = a1.Color.System.Neutral.Transparency,
                    },
                    Success = {
                        Color = a1.Color.System.Success.Color3,
                        Transparency = a1.Color.System.Success.Transparency,
                    },
                    Alert = {
                        Color = a1.Color.System.Alert.Color3,
                        Transparency = a1.Color.System.Alert.Transparency,
                    },
                    Badge = {
                        Color = a1.Color.System.Contrast.Color3,
                        Transparency = a1.Color.System.Contrast.Transparency,
                    },
                    BadgeContent = {
                        Color = a1.Inverse.Content.Emphasis.Color3,
                        Transparency = a1.Inverse.Content.Emphasis.Transparency,
                    },
                    SecondaryDefault = {
                        Color = a1.Color.Extended.White.White_70.Color3,
                        Transparency = a1.Color.Extended.White.White_70.Transparency,
                    },
                    SecondaryOnHover = {
                        Color = a1.Color.Extended.White.White_100.Color3,
                        Transparency = a1.Color.Extended.White.White_100.Transparency,
                    },
                },
            }
        end,
        function(a1)
            -- Line: 230
            -- upvalues: normalThemeKey (ref), divideTransparency (upval), self (val), props (val), Roact (upval)
            -- upvalues: ImageSetButton (upval), a2 (val), CursorType (upval)
            local v1 = a1.Theme[normalThemeKey]
            local v2 = "theme key " .. normalThemeKey .. " is nil"

            assert(v1 ~= nil, v2)

            local v3 = divideTransparency(v1.Transparency, if not self.state.press then 1 else 2)

            if not props.enabled then
                v3 = 0.5
            end

            local createElement = Roact.createElement
            v2 = ImageSetButton
            local v4 = {
                Visible = props.Visible,
                BackgroundTransparency = 1,
                ImageColor3 = v1.Color,
                Position = props.Position,
                Size = props.Size,
                AnchorPoint = props.AnchorPoint,
                ImageTransparency = v3,
                LayoutOrder = props.LayoutOrder,
                ScaleType = props.imageProps.ScaleType,
                SliceCenter = props.imageProps.SliceCenter,
                Image = props.imageProps.Image,
                SelectionImageObject = a2(CursorType.RoundedRectNoInset),
            }

            v4[Roact.Event.Activated] = function() -- Line: 250; upvalues: props (upval)
                if props.enabled then
                    props.onActivated()
                end
            end

            v4[Roact.Event.MouseEnter] = function() -- Line: 255; upvalues: self (upval)
                self:setState({hover = true})
            end

            v4[Roact.Event.MouseLeave] = function() -- Line: 260; upvalues: self (upval)
                self:setState({hover = false, press = false})
            end

            v4[Roact.Event.InputBegan] = function(a1, a2) -- Line: 266; upvalues: self (upval)
                if a2.UserInputType == Enum.UserInputType.MouseButton1
                    or a2.UserInputType == Enum.UserInputType.Touch then
                    self:setState({press = true})
                end
            end

            v4[Roact.Event.InputEnded] = function(a1, a2) -- Line: 276; upvalues: self (upval)
                if a2.UserInputType == Enum.UserInputType.MouseButton1
                    or a2.UserInputType == Enum.UserInputType.Touch then
                    self:setState({press = false})
                end
            end

            v4[Roact.Ref] = self.props.ButtonRef

            return createElement(v2, v4, props.renderChildren(v3, props.enabled and self.state.hover, props.enabled and self.state.press))
        end
    ))
end

function v1.render(a1) -- Line: 291; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 292; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

return v1