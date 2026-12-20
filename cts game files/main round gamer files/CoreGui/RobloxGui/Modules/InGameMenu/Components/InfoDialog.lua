-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.InfoDialog
-- Decompile time: 6.86 ms

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local GetTextSize = require(CorePackages.Workspace.Packages.Style).GetTextSize
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Parent_2 = script.Parent.Parent
local Assets = require(Parent_2.Resources.Assets)
local ThemedTextLabel = require(script.Parent.ThemedTextLabel)
local Divider = require(script.Parent.Divider)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local v1 = Roact.PureComponent:extend("InfoDialog")
v1.validateProps = t.strictInterface({
    bodyText = t.string,
    dismissText = t.string,
    titleText = t.string,
    iconImage = t.union(t.string, t.table),
    onDismiss = t.callback,
    visible = t.boolean,
    buttonRef = t.optional(t.table),
})

function v1.render(a1)
    -- Line: 41
    -- upvalues: withFoundationOrUIBloxStyle (val), GetTextSize (val), Roact (val), ImageSetLabel (val), Assets (val)
    -- upvalues: ThemedTextLabel (val), Divider (val), Button (val), ButtonType (val)
    local props = a1.props
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 44
            return {
                Tokens = a1,
                Theme = {
                    Overlay = {
                        Color = a1.Color.Common.Scrim.Color3,
                        Transparency = a1.Color.Common.Scrim.Transparency,
                    },
                    BackgroundUIDefault = {
                        Color = a1.Color.Surface.Surface_300.Color3,
                        Transparency = a1.Color.Surface.Surface_300.Transparency,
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
        function(a1_2)
            -- Line: 65
            -- upvalues: props (val), GetTextSize (upval), Roact (upval), ImageSetLabel (upval), Assets (upval)
            -- upvalues: a1 (val), ThemedTextLabel (upval), Divider (upval), Button (upval), ButtonType (upval)
            local v1 = a1_2.Font.Body.RelativeSize * a1_2.Font.BaseSize
            local bodyText = props.bodyText
            local v2 = math.max(
                (GetTextSize(
                    bodyText,
                    v1,
                    a1_2.Tokens.Typography.BodyLarge.Font,
                    Vector2.new(264, (1 / 0)),
                    {addTemporaryPadding = false}
                )).Y,
                v1 * 2
            )
                + 48
            local createElement = Roact.createElement
            local v3 = {
                BackgroundTransparency = 1,
                ZIndex = 8,
                Size = UDim2.new(1, 0, 1, 0),
                Visible = props.visible,
            }
            local v4 = {
                Overlay = Roact.createElement(
                    "TextButton",
                    {
                        AutoButtonColor = false,
                        BorderSizePixel = 0,
                        Text = "",
                        BackgroundColor3 = a1_2.Theme.Overlay.Color,
                        BackgroundTransparency = a1_2.Theme.Overlay.Transparency,
                        Size = UDim2.new(1, 0, 1, 0),
                    }
                ),
            }
            local createElement_3 = Roact.createElement
            local v5 = ImageSetLabel
            local v6 = {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = Assets.Images.RoundedRect.Image,
                ImageColor3 = a1_2.Theme.BackgroundUIDefault.Color,
                ImageTransparency = a1_2.Theme.BackgroundUIDefault.Transparency,
                Position = UDim2.new(0.5, 0, 0.5, 0),
                ScaleType = Assets.Images.RoundedRect.ScaleType,
                Size = UDim2.new(0, 312, 0, v2 + 49 + 36 + 36 + 24 + 10),
                SliceCenter = Assets.Images.RoundedRect.SliceCenter,
            }
            local v7 = {
                Padding = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, 10),
                        PaddingBottom = UDim.new(0, 24),
                        PaddingLeft = UDim.new(0, 24),
                        PaddingRight = UDim.new(0, 24),
                    }
                ),
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                Icon = Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Size = UDim2.new(0, 36, 0, 36),
                        Image = a1.props.iconImage,
                    }
                ),
                Title = Roact.createElement(
                    ThemedTextLabel,
                    {
                        fontKey = "Header1",
                        themeKey = "TextEmphasis",
                        LayoutOrder = 2,
                        Size = UDim2.new(1, 0, 0, 48),
                        Text = props.titleText,
                    }
                ),
                Divider = Roact.createElement(
                    Divider,
                    {LayoutOrder = 3}
                ),
                BodyTextContainer = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 4,
                        Size = UDim2.new(1, 0, 0, v2),
                    },
                    {
                        BodyText = Roact.createElement(
                            ThemedTextLabel,
                            {
                                TextWrapped = true,
                                Size = UDim2.new(1, 0, 1, 0),
                                Text = props.bodyText,
                            }
                        ),
                    }
                ),
            }
            local createElement_10 = Roact.createElement
            local v8 = Button
            local v9 = {
                buttonType = ButtonType.PrimarySystem,
                layoutOrder = 5,
                size = UDim2.new(1, 0, 0, 36),
                onActivated = props.onDismiss,
                text = props.dismissText,
            }
            v9[Roact.Ref] = a1.props.buttonRef
            v7.ConfirmButton = createElement_10(v8, v9)
            v4.DialogMainFrame = createElement_3(v5, v6, v7)

            return createElement("Frame", v3, v4)
        end
    )
end

function v1.bindActions(a1) -- Line: 160; upvalues: ContextActionService (val)
    local Escape = Enum.KeyCode.Escape
    ContextActionService:BindCoreAction(
        "InGameMenuModalDismiss",
        function(a1_2, a2, a3) -- Line: 161; upvalues: a1 (val)
            if a2 == Enum.UserInputState.Begin then
                a1.props.onDismiss()
            end
        end,
        false,
        Escape
    )
end

function v1.unbindActions(a1) -- Line: 170; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("InGameMenuModalDismiss")
end

function v1.didMount(a1) -- Line: 174
    if a1.props.visible then
        a1:bindActions()
    end
end

function v1.didUpdate(a1) -- Line: 180
    if a1.props.visible then
        a1:bindActions()
        return
    end

    a1:unbindActions()
end

function v1.willUnmount(a1) -- Line: 188
    a1:unbindActions()
end

return v1