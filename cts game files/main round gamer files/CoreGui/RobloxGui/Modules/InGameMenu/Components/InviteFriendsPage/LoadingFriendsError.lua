-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.InviteFriendsPage.LoadingFriendsError
-- Decompile time: 5.96 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local GetTextSize = require(CorePackages.Workspace.Packages.Style).GetTextSize
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Parent = script.Parent.Parent.Parent
local withLocalization = require(Parent.Localization.withLocalization)
local Assets = require(Parent.Resources.Assets)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local FocusHandler = require(Parent.Components.Connection.FocusHandler)
local RootedConnection = require(Parent.Components.Connection.RootedConnection)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Image = (require(CorePackages.Packages.Foundation)).Image
local FFlagCoreUiMigrateUIBloxToFoundation = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagCoreUiMigrateUIBloxToFoundation
local v1 = Roact.PureComponent:extend("LoadingFriendsError")
v1.validateProps = t.strictInterface({onRetry = t.callback, canCaptureFocus = t.boolean})

function v1.init(a1) -- Line: 43; upvalues: Roact (val)
    a1.buttonRef = Roact.createRef()
end

function v1.render(a1)
    -- Line: 47
    -- upvalues: withFoundationOrUIBloxStyle (val), withLocalization (val), GetTextSize (val), Roact (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), Assets (val), ImageSetLabel (val)
    -- upvalues: ThemedTextLabel (val), RootedConnection (val), FocusHandler (val), GuiService (val), Button (val)
    -- upvalues: ButtonType (val)
    local props = a1.props
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 50
            return {
                Tokens = a1,
                Font = {
                    BaseSize = 1,
                    Body = {
                        Font = a1.Typography.BodyLarge.Font,
                        RelativeSize = a1.Typography.BodyLarge.FontSize,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 61
            -- upvalues: withLocalization (upval), GetTextSize (upval), Roact (upval)
            -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Image (upval), Assets (upval)
            -- upvalues: ImageSetLabel (upval), ThemedTextLabel (upval), RootedConnection (upval), FocusHandler (upval)
            -- upvalues: props (val), GuiService (upval), a1 (val), Button (upval), ButtonType (upval)
            return withLocalization({errorOccured = "CoreScripts.InGameMenu.InviteFriends.ErrorOccured"})(function(a1_3)
                -- Line: 64
                -- upvalues: a1_2 (val), GetTextSize (upval), Roact (upval)
                -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Image (upval), Assets (upval)
                -- upvalues: ImageSetLabel (upval), ThemedTextLabel (upval), RootedConnection (upval)
                -- upvalues: FocusHandler (upval), props (upval), GuiService (upval), a1 (upval), Button (upval)
                -- upvalues: ButtonType (upval)
                local v1 = a1_2.Font.Body.RelativeSize * a1_2.Font.BaseSize
                local Y = GetTextSize(
                    a1_3.errorOccured,
                    v1,
                    a1_2.Tokens.Typography.BodyLarge.Font,
                    Vector2.new(304, (1 / 0)),
                    {addTemporaryPadding = false}
                ).Y
                local createElement = Roact.createElement
                local v2 = {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 304, 1, 0),
                    Position = UDim2.new(0.5, 0, 0, 0),
                    AnchorPoint = Vector2.new(0.5, 0),
                }
                local v3 = {
                    Layout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                }
                local v4 = if not FFlagCoreUiMigrateUIBloxToFoundation then
                    Roact.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            ImageTransparency = 0.5,
                            LayoutOrder = 1,
                            Image = Assets.Images.Friends,
                            Size = UDim2.new(0, 64, 0, 64),
                        }
                    )
                else
                    Roact.createElement(
                        Image,
                        {
                            LayoutOrder = 1,
                            Image = Assets.Images.Friends.Image,
                            imageRect = {
                                offset = Assets.Images.Friends.ImageRectOffset,
                                size = Assets.Images.Friends.ImageRectSize,
                            },
                            Size = UDim2.new(0, 64, 0, 64),
                            imageStyle = {Transparency = 0.5, Color3 = Color3.new(1, 1, 1)},
                        }
                    )
                v3.Icon = v4
                v3.TextContainer = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.new(1, 0, 0, Y + 36),
                    },
                    {
                        Text = Roact.createElement(
                            ThemedTextLabel,
                            {
                                fontKey = "Body",
                                themeKey = "TextEmphasis",
                                TextWrapped = true,
                                Text = a1_3.errorOccured,
                                Position = UDim2.new(0, 0, 0, 10),
                                Size = UDim2.new(1, 0, 1, -36),
                                TextXAlignment = Enum.TextXAlignment.Center,
                            }
                        ),
                    }
                )
                v3.RootedConnection = Roact.createElement(
                    RootedConnection,
                    {
                        render = function(a1_2)
                            -- Line: 125
                            -- upvalues: Roact (upval), FocusHandler (upval), props (upval), GuiService (upval)
                            -- upvalues: a1 (upval), Button (upval), ButtonType (upval), Assets (upval)
                            local createElement = Roact.createElement
                            local v1 = FocusHandler
                            local v2 = {
                                isFocused = props.canCaptureFocus and a1_2,
                                didFocus = function() -- Line: 129; upvalues: GuiService (upval), a1 (upval)
                                    GuiService.SelectedCoreObject = a1.buttonRef:getValue()
                                end,
                            }
                            local v3 = {}
                            local v4 = a1_2
                                and Roact.createElement(
                                    Button,
                                    {
                                        layoutOrder = 3,
                                        buttonType = ButtonType.Secondary,
                                        size = UDim2.new(1, 0, 0, 48),
                                        icon = Assets.Images.RetryIcon,
                                        onActivated = props.onRetry,
                                        buttonRef = a1.buttonRef,
                                    }
                                )
                                or nil
                            v3.RetryButton = v4

                            return createElement(v1, v2, v3)
                        end,
                    }
                )

                return createElement("Frame", v2, v3)
            end)
        end
    )
end

return v1