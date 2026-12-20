-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.InviteFriendsPage.SearchBox
-- Decompile time: 8.21 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Foundation = require(CorePackages.Packages.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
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
local Assets = require(Parent.Resources.Assets)
local withLocalization = require(Parent.Localization.withLocalization)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Image = Foundation.Image
local v1 = Roact.PureComponent:extend("SearchBox")
v1.validateProps = t.strictInterface({
    Size = t.UDim2,
    Position = t.UDim2,
    AnchorPoint = t.Vector2,
    searchUpdated = t.callback,
    searchCleared = t.callback,
    itemRef = t.optional(t.table),
})

function v1.init(a1) -- Line: 51
    a1.state = {searchText = ""}
end

function v1.renderWithSelectionCursor(a1, a2)
    -- Line: 57
    -- upvalues: withLocalization (val), withFoundationOrUIBloxStyle (val), Roact (val), CursorType (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), Assets (val), ImageSetLabel (val)
    -- upvalues: normalizeFontFace (val), ThemedTextLabel (val)
    return withLocalization({searchPlaceholder = "CoreScripts.InGameMenu.InviteFriends.Search"})(function(a1_2)
        -- Line: 60
        -- upvalues: withFoundationOrUIBloxStyle (upval), a1 (val), Roact (upval), a2 (val), CursorType (upval)
        -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Image (upval), Assets (upval), ImageSetLabel (upval)
        -- upvalues: normalizeFontFace (upval), ThemedTextLabel (upval)
        return withFoundationOrUIBloxStyle(
            function(a1) -- Line: 61
                return {
                    Tokens = a1,
                    Theme = {
                        TextEmphasis = {
                            Color = a1.Color.Content.Emphasis.Color3,
                            Transparency = a1.Color.Content.Emphasis.Transparency,
                        },
                        IconEmphasis = {
                            Color = a1.Color.Content.Emphasis.Color3,
                            Transparency = a1.Color.Content.Emphasis.Transparency,
                        },
                        BackgroundUIContrast = {
                            Color = a1.Color.OverMedia.OverMedia_0.Color3,
                            Transparency = a1.Color.OverMedia.OverMedia_0.Transparency,
                        },
                        Divider = {
                            Color = a1.Color.Stroke.Emphasis.Color3,
                            Transparency = a1.Color.Stroke.Emphasis.Transparency,
                        },
                    },
                    Font = {
                        BaseSize = 1,
                        Body = {
                            Font = a1.Typography.BodyLarge.Font,
                            RelativeSize = a1.Typography.BodyLarge.FontSize,
                        },
                    },
                }
            end,
            function(a1_3)
                -- Line: 90
                -- upvalues: a1 (upval), Roact (upval), a2 (upval), CursorType (upval)
                -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Image (upval), Assets (upval)
                -- upvalues: ImageSetLabel (upval), normalizeFontFace (upval), ThemedTextLabel (upval), a1_2 (val)
                local TextEmphasis = a1_3.Theme.TextEmphasis
                local Body = a1_3.Font.Body
                local v1 = a1.state.searchText ~= ""
                local v2 = 49

                if v1 then
                    v2 = v2 + 46
                end

                local createElement = Roact.createElement
                local v3 = {
                    Size = UDim2.fromOffset(32, 32),
                    Position = UDim2.new(1, -7, 0.5, 0),
                    AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundTransparency = 1,
                    Visible = v1,
                    SelectionImageObject = a2(CursorType.SmallPill),
                    Selectable = true,
                }

                v3[Roact.Event.Activated] = function() -- Line: 111; upvalues: a1 (upval)
                    a1:setState({searchText = ""})
                    a1.props.searchCleared()
                end

                local v4 = {
                    UIPadding = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, 7),
                            PaddingRight = UDim.new(0, 7),
                            PaddingTop = UDim.new(0, 7),
                            PaddingBottom = UDim.new(0, 7),
                        }
                    ),
                }
                local v5 = if not FFlagCoreUiMigrateUIBloxToFoundation then
                    Roact.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            Selectable = false,
                            Size = UDim2.fromScale(1, 1),
                            Image = Assets.Images.ClearIcon,
                            ImageColor3 = a1_3.Theme.IconEmphasis.Color,
                        }
                    )
                else
                    Roact.createElement(
                        Image,
                        {
                            Size = UDim2.fromScale(1, 1),
                            Image = Assets.Images.ClearIcon.Image,
                            imageRect = {
                                offset = Assets.Images.ClearIcon.ImageRectOffset,
                                size = Assets.Images.ClearIcon.ImageRectSize,
                            },
                            imageStyle = {Transparency = 0, Color3 = a1_3.Theme.IconEmphasis.Color},
                        }
                    )
                v4.ClearImage = v5
                local v6 = createElement("TextButton", v3, v4)
                local createElement_5 = Roact.createElement
                v3 = ImageSetLabel
                v4 = {
                    BackgroundTransparency = 1,
                    Size = a1.props.Size,
                    Position = a1.props.Position,
                    AnchorPoint = a1.props.AnchorPoint,
                    Image = Assets.Images.RoundedRect.Image,
                    ImageColor3 = a1_3.Theme.BackgroundUIContrast.Color,
                    ImageTransparency = a1_3.Theme.BackgroundUIContrast.Transparency,
                    ScaleType = Assets.Images.RoundedRect.ScaleType,
                    SliceCenter = Assets.Images.RoundedRect.SliceCenter,
                }
                v5 = {
                    Border = Roact.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 1, 0),
                            Image = Assets.Images.RoundedRectBorder.Image,
                            SliceCenter = Assets.Images.RoundedRectBorder.SliceCenter,
                            ScaleType = Assets.Images.RoundedRectBorder.ScaleType,
                            ImageColor3 = a1_3.Theme.Divider.Color,
                            ImageTransparency = a1_3.Theme.Divider.Transparency,
                        }
                    ),
                }
                local v7 = if not FFlagCoreUiMigrateUIBloxToFoundation then
                    Roact.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.new(0, 16, 0, 16),
                            Position = UDim2.new(0, 22, 0.5, 0),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Image = Assets.Images.SearchIcon,
                            ImageColor3 = a1_3.Theme.IconEmphasis.Color,
                        }
                    )
                else
                    Roact.createElement(
                        Image,
                        {
                            Size = UDim2.new(0, 16, 0, 16),
                            Position = UDim2.new(0, 22, 0.5, 0),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Image = Assets.Images.SearchIcon.Image,
                            imageRect = {
                                offset = Assets.Images.SearchIcon.ImageRectOffset,
                                size = Assets.Images.SearchIcon.ImageRectSize,
                            },
                            imageStyle = {Transparency = 0, Color3 = a1_3.Theme.IconEmphasis.Color},
                        }
                    )
                v5.SearchIcon = v7
                local createElement_9 = Roact.createElement
                local v8 = {
                    Size = UDim2.new(1, -v2, 1, 0),
                    Position = UDim2.new(0, 44, 0, 0),
                    PlaceholderText = "",
                    Text = a1.state.searchText,
                    ClearTextOnFocus = false,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    TextColor3 = TextEmphasis.Color,
                    TextTransparency = TextEmphasis.Transparency,
                    FontFace = normalizeFontFace(a1_3.Tokens.Typography.BodyLarge.Font),
                    TextSize = Body.RelativeSize * a1_3.Font.BaseSize,
                    TextWrapped = false,
                    SelectionImageObject = a2(CursorType.InputFields),
                }

                v8[Roact.Change.Text] = function(a1_2) -- Line: 204; upvalues: a1 (upval)
                    if a1.state.searchText ~= a1_2.Text then
                        a1:setState({searchText = a1_2.Text})
                        a1.props.searchUpdated(a1_2.Text)
                    end
                end

                v8[Roact.Ref] = a1.props.itemRef
                v5.TextBox = createElement_9("TextBox", v8)
                local createElement_10 = Roact.createElement
                v8 = {
                    themeKey = "TextEmphasis",
                    fontKey = "Body",
                    TextTransparency = 0.5,
                    ZIndex = 2,
                    Text = a1_2.searchPlaceholder,
                    Size = UDim2.new(1, -44, 1, 0),
                    Position = UDim2.new(0, 44, 0, 0),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Visible = a1.state.searchText == "",
                }
                v5.PlaceholderText = createElement_10(ThemedTextLabel, v8)
                v5.ClearButton = v6

                return createElement_5(v3, v4, v5)
            end
        )
    end)
end

function v1.render(a1) -- Line: 234; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 235; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

return v1