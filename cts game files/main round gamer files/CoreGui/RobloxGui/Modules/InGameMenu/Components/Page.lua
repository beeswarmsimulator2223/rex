-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Page
-- Decompile time: 4.50 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local UIBlox = InGameMenuDependencies.UIBlox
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
local Parent = script.Parent.Parent
local NavigateUp = require(Parent.Thunks.NavigateUp)
local Assets = require(Parent.Resources.Assets)
local Constants = require(Parent.Resources.Constants)
local ZonePortal = require(Parent.Components.ZonePortal)
local Direction = require(Parent.Enums.Direction)
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local Image = Foundation.Image
local ThemedTextLabel = require(script.Parent.ThemedTextLabel)

local function renderWithSelectionCursor(a1, a2)
    -- Line: 37
    -- upvalues: withFoundationOrUIBloxStyle (val), FFlagCoreUiMigrateUIBloxToFoundation (val), Roact (val), Image (val)
    -- upvalues: Assets (val), CursorType (val), ImageSetButton (val), ThemedTextLabel (val), Constants (val)
    -- upvalues: ZonePortal (val), Direction (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 38
            return {
                Theme = {
                    IconEmphasis = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                    BackgroundContrast = {
                        Color = a1.Color.Surface.Surface_100.Color3,
                        Transparency = a1.Color.Surface.Surface_100.Transparency,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 51
            -- upvalues: a1 (val), FFlagCoreUiMigrateUIBloxToFoundation (upval), Roact (upval), Image (upval)
            -- upvalues: Assets (upval), a2 (val), CursorType (upval), ImageSetButton (upval), ThemedTextLabel (upval)
            -- upvalues: Constants (upval), ZonePortal (upval), Direction (upval)
            local v1, v2
            local v3 = {ExtraChildren = a1.titleChildren}

            if not FFlagCoreUiMigrateUIBloxToFoundation then
                local createElement_2 = Roact.createElement
                local v4 = ImageSetButton
                v2 = {
                    BackgroundTransparency = 1,
                    Image = Assets.Images.NavigateBack,
                    AnchorPoint = Vector2.new(0, 0.5),
                    ImageColor3 = a1_2.Theme.IconEmphasis.Color,
                    ImageTransparency = a1_2.Theme.IconEmphasis.Transparency,
                    Position = UDim2.new(0, 4, 0.5, 0),
                    Size = UDim2.new(0, 36, 0, 36),
                    NextSelectionDown = a1.NextSelectionDown,
                }
                v2[Roact.Event.Activated] = a1.navigateUp
                v2[Roact.Ref] = a1.buttonRef
                v2.SelectionImageObject = a2(CursorType.RoundedRect)
                v1 = createElement_2(v4, v2)
            else
                v1 = Roact.createElement(
                    Image,
                    {
                        tag = "content-emphasis anchor-center-left size-900",
                        Image = Assets.Images.NavigateBack,
                        backgroundStyle = {Transparency = 1},
                        Position = UDim2.new(0, 4, 0.5, 0),
                        selection = {
                            NextSelectionDown = a1.NextSelectionDown,
                            SelectionImageObject = a2(CursorType.RoundedRect),
                        },
                        onActivated = a1.navigateUp,
                        ref = a1.buttonRef,
                    }
                )
            end

            v3.BackButton = v1
            local createElement_3 = Roact.createElement
            v2 = {
                AutoButtonColor = false,
                Text = "",
                BorderSizePixel = 0,
                Selectable = false,
                BackgroundColor3 = a1_2.Theme.BackgroundContrast.Color,
                BackgroundTransparency = a1_2.Theme.BackgroundContrast.Transparency,
                Position = a1.position,
                Size = UDim2.new(1, 0, 1, 0),
            }
            local visible = a1.visible and not a1.pageIsModal
            v2.Visible = visible
            v2.ZIndex = a1.zIndex

            return createElement_3(
                "TextButton",
                v2,
                {
                    PageTitle = Roact.createElement(
                        ThemedTextLabel,
                        {
                            fontKey = "Header1",
                            themeKey = "TextEmphasis",
                            AnchorPoint = Vector2.new(0.5, 0),
                            Position = UDim2.new(0.5, 0, 0, 28),
                            Size = UDim2.new(1, -48, 0, 28),
                            Text = a1.pageTitle,
                        },
                        v3
                    ),
                    PageContainer = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            AnchorPoint = Vector2.new(0, 1),
                            Position = UDim2.new(0, Constants.Zone.ContentOffset, 1, 0),
                            Size = UDim2.new(1, -Constants.Zone.ContentOffset, 1, -68),
                        },
                        a1[Roact.Children]
                    ),
                    ZonePortal = Roact.createElement(
                        ZonePortal,
                        {targetZone = 0, direction = Direction.Left}
                    ),
                }
            )
        end
    )
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 123; upvalues: NavigateUp (val)
        return {
            navigateUp = function() -- Line: 125; upvalues: a1 (val), NavigateUp (upval)
                a1(NavigateUp)
            end,
        }
    end
)(function(a1) -- Line: 117; upvalues: withCursorMigration (val), renderWithSelectionCursor (val)
    return withCursorMigration(function(a1_2) -- Line: 118; upvalues: renderWithSelectionCursor (upval), a1 (val)
        return renderWithSelectionCursor(a1, a1_2)
    end)
end)