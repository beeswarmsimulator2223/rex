-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.Blocking.ActionModal
-- Decompile time: 2.44 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local v1 = Roact.PureComponent:extend("ActionModal")
v1.defaultProps = {screenSize = Vector2.new(1000, 1000)}
v1.validateProps = t.interface({
    block = t.callback,
    blockText = t.string,
    blockAndReport = t.callback,
    blockAndReportText = t.string,
    cancel = t.callback,
    cancelText = t.string,
    body = t.string,
    title = t.string,
    screenSize = t.optional(t.Vector2),
})

function v1.render(a1)
    -- Line: 33
    -- upvalues: withFoundationOrUIBloxStyle (val), Roact (val), InteractiveAlert (val), ButtonType (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 34
            return {
                Theme = {
                    Overlay = {
                        Color = a1.Color.Common.Scrim.Color3,
                        Transparency = a1.Color.Common.Scrim.Transparency,
                    },
                },
            }
        end,
        function(a1_2) -- Line: 43; upvalues: Roact (upval), a1 (val), InteractiveAlert (upval), ButtonType (upval)
            local createElement = Roact.createElement
            local v1 = {
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = a1_2.Theme.Overlay.Transparency,
                BackgroundColor3 = a1_2.Theme.Overlay.Color,
                Active = true,
                AutoButtonColor = false,
                Selectable = false,
                Visible = a1.props.Visible,
            }
            v1[Roact.Event.Activated] = a1.props.cancel

            return createElement(
                "ImageButton",
                v1,
                {
                    AlertModal = Roact.createElement(
                        InteractiveAlert,
                        {
                            richText = true,
                            isRoactGamepadEnabled = false,
                            screenSize = a1.props.screenSize,
                            title = a1.props.title,
                            bodyText = a1.props.body,
                            buttonStackInfo = {
                                buttons = {
                                    {
                                        buttonType = ButtonType.Secondary,
                                        props = {
                                            text = a1.props.cancelText,
                                            onActivated = a1.props.cancel,
                                        },
                                    },
                                    {
                                        buttonType = ButtonType.Alert,
                                        props = {
                                            text = a1.props.blockAndReportText,
                                            onActivated = a1.props.blockAndReport,
                                        },
                                    },
                                    {
                                        buttonType = ButtonType.Alert,
                                        props = {
                                            text = a1.props.blockText,
                                            onActivated = a1.props.block,
                                        },
                                    },
                                },
                            },
                        }
                    ),
                }
            )
        end
    )
end

return v1