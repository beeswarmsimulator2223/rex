-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Pages.Dialog.LeavePrompt
-- Decompile time: 6.26 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local ContextActionService = game:GetService("ContextActionService")
local RobloxGui = (game:GetService("CoreGui")):WaitForChild("RobloxGui")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local GameIcon = require(Parent_2.GameIcon)
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local ThemedTextLabel = require(Parent_2.ThemedTextLabel)
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local FocusHandler = require(Parent_2.Connection.FocusHandler)
local ZonePortal = require(Parent_2.ZonePortal)
local Direction = require(Parent.Enums.Direction)
local GetFFlagEnableVRFTUXExperience = require(RobloxGui.Modules.FTUX.Flags.GetFFlagEnableVRFTUXExperience)
local IsFTUXExperience = require(RobloxGui.Modules.FTUX.Utility.IsFTUXExperience)
local PlatformEnum = require(RobloxGui.Modules.FTUX.Enums.PlatformEnum)
local v1 = Roact.PureComponent:extend("LeavePrompt")
v1.validateProps = t.strictInterface({
    titleText = t.string,
    bodyText = t.string,
    confirmText = t.string,
    cancelText = t.string,
    onConfirm = t.callback,
    onCancel = t.callback,
    canGamepadCaptureFocus = t.boolean,
    canKeyboardCaptureFocus = t.boolean,
})
v1.defaultProps = {canGamepadCaptureFocus = false, canKeyboardCaptureFocus = false}

function v1.init(a1) -- Line: 58; upvalues: Roact (val)
    a1.leaveButtonRef = Roact.createRef()
end

function v1.render(a1)
    -- Line: 62
    -- upvalues: withFoundationOrUIBloxStyle (val), Roact (val), GameIcon (val), ThemedTextLabel (val)
    -- upvalues: GetFFlagEnableVRFTUXExperience (val), IsFTUXExperience (val), PlatformEnum (val), Button (val)
    -- upvalues: ButtonType (val), FocusHandler (val), GuiService (val), ZonePortal (val), Direction (val)
    -- upvalues: ContextActionService (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 63
            return {
                Theme = {
                    BackgroundDefault = {
                        Color = a1.Color.Surface.Surface_0.Color3,
                        Transparency = a1.Color.Surface.Surface_0.Transparency,
                    },
                },
                Font = {
                    BaseSize = 1,
                    Header1 = {
                        Font = a1.Typography.HeadingSmall.Font,
                        RelativeSize = a1.Typography.HeadingSmall.FontSize,
                    },
                    Body = {
                        Font = a1.Typography.BodyLarge.Font,
                        RelativeSize = a1.Typography.BodyLarge.FontSize,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 74
            -- upvalues: Roact (upval), GameIcon (upval), ThemedTextLabel (upval), a1 (val)
            -- upvalues: GetFFlagEnableVRFTUXExperience (upval), IsFTUXExperience (upval), PlatformEnum (upval)
            -- upvalues: Button (upval), ButtonType (upval), FocusHandler (upval), GuiService (upval)
            -- upvalues: ZonePortal (upval), Direction (upval), ContextActionService (upval)
            local Font = a1_2.Font
            local v1 = {
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, 24),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
            }
            v1.GameThumbnail = Roact.createElement(
                GameIcon,
                {iconSize = 100, layoutOrder = 1, gameId = game.GameId}
            )
            v1.TitleText = Roact.createElement(
                ThemedTextLabel,
                {
                    fontKey = "Header1",
                    themeKey = "TextEmphasis",
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, 0, Font.Header1.RelativeSize * Font.BaseSize + 4),
                    Text = a1.props.titleText,
                }
            )
            local createElement_4 = Roact.createElement
            local v2 = {fontKey = "Body", themeKey = "TextDefault", LayoutOrder = 3, TextWrapped = true}
            local v3 = if not GetFFlagEnableVRFTUXExperience() then
                UDim2.fromOffset(353, 2 * (Font.Body.RelativeSize * Font.BaseSize + 4))
            else
                if not IsFTUXExperience(PlatformEnum.QuestVR) then
                    UDim2.fromOffset(353, 2 * (Font.Body.RelativeSize * Font.BaseSize + 4))
                else
                    UDim2.fromOffset(353, 4 * (Font.Body.RelativeSize * Font.BaseSize + 4))
            v2.Size = v3
            v2.Text = a1.props.bodyText
            v1.BodyText = createElement_4(ThemedTextLabel, v2)
            v1.ButtonGroup = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 4, Size = UDim2.fromOffset(353, 84)},
                {
                    ConfirmButton = Roact.createElement(
                        Button,
                        {
                            layoutOrder = 4,
                            buttonType = ButtonType.PrimarySystem,
                            position = UDim2.fromOffset(0, 0),
                            size = UDim2.fromOffset(353, 36),
                            onActivated = a1.props.onConfirm,
                            text = a1.props.confirmText,
                            buttonRef = a1.leaveButtonRef,
                        }
                    ),
                    CancelButton = Roact.createElement(
                        Button,
                        {
                            layoutOrder = 5,
                            buttonType = ButtonType.Secondary,
                            position = UDim2.fromOffset(0, 48),
                            size = UDim2.fromOffset(353, 36),
                            onActivated = a1.props.onCancel,
                            text = a1.props.cancelText,
                        }
                    ),
                }
            )

            return Roact.createElement(
                "ImageButton",
                {
                    AutoButtonColor = false,
                    Selectable = false,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = a1_2.Theme.BackgroundDefault.Color,
                    BackgroundTransparency = a1_2.Theme.BackgroundDefault.Transparency,
                },
                {
                    Content = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Selectable = false,
                            Size = UDim2.fromScale(1, 1),
                        },
                        v1
                    ),
                    FocusHandler = Roact.createElement(
                        FocusHandler,
                        {
                            isFocused = a1.props.canGamepadCaptureFocus,
                            didFocus = function() -- Line: 141; upvalues: GuiService (upval), a1 (upval)
                                GuiService.SelectedCoreObject = a1.leaveButtonRef.current
                            end,
                        }
                    ),
                    ZonePortal = Roact.createElement(
                        ZonePortal,
                        {targetZone = 0, direction = Direction.Left}
                    ),
                    KeyboardFocusHandler = Roact.createElement(
                        FocusHandler,
                        {
                            isFocused = a1.props.canKeyboardCaptureFocus,
                            didFocus = function() -- Line: 152; upvalues: ContextActionService (upval), a1 (upval)
                                local v1 = ContextActionService
                                local Return = Enum.KeyCode.Return

                                v1:BindCoreAction(
                                    "LeavePromptConfirm",
                                    function(a1_2, a2) -- Line: 153; upvalues: a1 (upval)
                                        if a2 ~= Enum.UserInputState.End then
                                            return Enum.ContextActionResult.Pass
                                        end

                                        a1.props.onConfirm()

                                        return Enum.ContextActionResult.Sink
                                    end,
                                    false,
                                    Return
                                )
                            end,
                            didBlur = function() -- Line: 162; upvalues: ContextActionService (upval)
                                ContextActionService:UnbindCoreAction("LeavePromptConfirm")
                            end,
                        }
                    )
                        or nil,
                }
            )
        end
    )
end

return v1