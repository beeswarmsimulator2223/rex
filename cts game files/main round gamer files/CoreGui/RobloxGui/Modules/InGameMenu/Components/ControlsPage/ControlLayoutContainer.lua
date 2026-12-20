-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ControlsPage.ControlLayoutContainer
-- Decompile time: 7.54 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local UIBlox = InGameMenuDependencies.UIBlox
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
local Parent = script.Parent.Parent.Parent
local GlobalConfig = require(Parent.GlobalConfig)
local ThemedTextLabel = require(script.Parent.Parent.ThemedTextLabel)
local Divider = require(script.Parent.Parent.Divider)
local NavigateBack = require(Parent.Actions.NavigateBack)
local withLocalization = require(Parent.Localization.withLocalization)
local Assets = require(Parent.Resources.Assets)
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Image = Foundation.Image
local strictInterface = t.strictInterface
local v1 = {titleText = t.string}
v1[Roact.Children] = (t.optional(t.table))
v1.onClosed = t.callback
v1.closeButtonRef = t.optional(t.table)
local u97 = strictInterface(v1)

local function ControlLayoutContainerWithSelectionCursor(a1, a2)
    -- Line: 53
    -- upvalues: GlobalConfig (val), u97 (val), withLocalization (val), withFoundationOrUIBloxStyle (val), Roact (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), Assets (val), CursorType (val)
    -- upvalues: ImageSetButton (val), ThemedTextLabel (val), Divider (val), ImageSetLabel (val)
    if GlobalConfig.propValidation then
        assert((u97(a1)))
    end

    return withLocalization({titleText = a1.titleText})(function(a1_2)
        -- Line: 60
        -- upvalues: withFoundationOrUIBloxStyle (upval), Roact (upval), a1 (val)
        -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Image (upval), Assets (upval), a2 (val)
        -- upvalues: CursorType (upval), ImageSetButton (upval), ThemedTextLabel (upval), Divider (upval)
        -- upvalues: ImageSetLabel (upval)
        return withFoundationOrUIBloxStyle(
            function(a1) -- Line: 61
                return {
                    Theme = {
                        Overlay = {
                            Color = a1.Color.Common.Scrim.Color3,
                            Transparency = a1.Color.Common.Scrim.Transparency,
                        },
                    },
                }
            end,
            function(a1_3)
                -- Line: 70
                -- upvalues: Roact (upval), a1 (upval), FFlagCoreUiMigrateUIBloxToFoundation (upval), Image (upval)
                -- upvalues: Assets (upval), a2 (upval), CursorType (upval), ImageSetButton (upval)
                -- upvalues: ThemedTextLabel (upval), a1_2 (val), Divider (upval), ImageSetLabel (upval)
                local v1
                local createElement = Roact.createElement
                local v2 = {
                    BackgroundTransparency = 0,
                    Active = true,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = a1_3.Theme.Overlay.Color,
                }
                local v3 = {
                    PageContent = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            ClipsDescendants = true,
                            Size = UDim2.new(1, 0, 1, -132),
                            Position = UDim2.new(0, 0, 0, 132),
                        },
                        a1[Roact.Children]
                    ),
                }
                local createElement_3 = Roact.createElement
                local v4 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 132)}
                local v5 = {}
                local createElement_4 = Roact.createElement
                local v6 = {PaddingLeft = UDim.new(0, 95), PaddingRight = UDim.new(0, 95)}
                v5.Padding = createElement_4("UIPadding", v6)

                if not FFlagCoreUiMigrateUIBloxToFoundation then
                    local createElement_6 = Roact.createElement
                    local v7 = ImageSetButton
                    v6 = {
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 0, 0, 100),
                        Size = UDim2.new(0, 36, 0, 36),
                        Image = Assets.Images.CloseModal,
                        BackgroundTransparency = 1,
                        SelectionImageObject = a2(CursorType.RoundedRect),
                    }
                    v6[Roact.Event.Activated] = a1.onClosed
                    v6[Roact.Ref] = a1.closeButtonRef
                    v1 = createElement_6(v7, v6)
                else
                    v1 = Roact.createElement(
                        Image,
                        {
                            AnchorPoint = Vector2.new(0, 0.5),
                            Position = UDim2.new(0, 0, 0, 100),
                            Size = UDim2.new(0, 36, 0, 36),
                            backgroundStyle = {Transparency = 1},
                            Image = Assets.Images.CloseModal,
                            selection = {SelectionImageObject = a2(CursorType.RoundedRect)},
                            onActivated = a1.onClosed,
                            ref = a1.closeButtonRef,
                        }
                    )
                end

                v5.CloseButton = v1
                v5.HeaderTextLabel = Roact.createElement(
                    ThemedTextLabel,
                    {
                        fontKey = "Header1",
                        themeKey = "TextEmphasis",
                        Size = UDim2.new(0, 250, 0, 28),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0, 100),
                        Text = a1_2.titleText,
                    }
                )
                v5.HeaderDivider = Roact.createElement(
                    Divider,
                    {
                        Size = UDim2.new(1, 0, 0, 2),
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.new(0.5, 0, 1, 0),
                    }
                )
                v3.HeaderContainer = createElement_3("Frame", v4, v5)
                local v8 = if not FFlagCoreUiMigrateUIBloxToFoundation then
                    Roact.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            Image = Assets.Images.RadialGlow,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.new(0.5, 0, 0.5, 0),
                            SizeConstraint = Enum.SizeConstraint.RelativeXX,
                            Size = UDim2.new(1, 0, 1, 0),
                        }
                    )
                else
                    Roact.createElement(
                        Image,
                        {
                            Image = Assets.Images.RadialGlow,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.new(0.5, 0, 0.5, 0),
                            backgroundStyle = {Transparency = 1},
                            SizeConstraint = Enum.SizeConstraint.RelativeXX,
                            Size = UDim2.new(1, 0, 1, 0),
                        }
                    )
                v3.RadialGlowBig = v8
                v8 = if not FFlagCoreUiMigrateUIBloxToFoundation then
                    Roact.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            Image = Assets.Images.RadialGlow,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.new(0.5, 0, 1, 0),
                            SizeConstraint = Enum.SizeConstraint.RelativeXX,
                            Size = UDim2.new(1, 0, 0.6, 0),
                        }
                    )
                else
                    Roact.createElement(
                        Image,
                        {
                            Image = Assets.Images.RadialGlow,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.new(0.5, 0, 1, 0),
                            backgroundStyle = {Transparency = 1},
                            SizeConstraint = Enum.SizeConstraint.RelativeXX,
                            Size = UDim2.new(1, 0, 0.6, 0),
                        }
                    )
                v3.RadialGlowSquashed = v8

                return createElement("Frame", v2, v3)
            end
        )
    end)
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 188; upvalues: NavigateBack (val)
        return {
            onClosed = function() -- Line: 190; upvalues: a1 (val), NavigateBack (upval)
                a1(NavigateBack())
            end,
        }
    end
)(function(a1) -- Line: 182; upvalues: withCursorMigration (val), ControlLayoutContainerWithSelectionCursor (val)
    return withCursorMigration(function(a1_2)
        -- Line: 183
        -- upvalues: ControlLayoutContainerWithSelectionCursor (upval), a1 (val)
        return ControlLayoutContainerWithSelectionCursor(a1, a1_2)
    end)
end)