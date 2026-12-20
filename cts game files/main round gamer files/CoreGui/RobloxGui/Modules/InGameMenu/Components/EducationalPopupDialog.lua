-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.EducationalPopupDialog
-- Decompile time: 3.94 ms

local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local EducationalModal = InGameMenuDependencies.UIBlox.App.Dialog.Modal.EducationalModal
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local v1 = Roact.PureComponent:extend("EducationalPopupDialog")
v1.validateProps = t.strictInterface({
    bodyContents = t.array(
        t.strictInterface({
            icon = t.optional(t.union(t.string, t.table)),
            text = t.string,
            layoutOrder = t.optional(t.integer),
            isSystemMenuIcon = t.optional(t.boolean),
        })
    ),
    cancelText = t.string,
    confirmText = t.string,
    titleText = t.optional(t.string),
    titleBackgroundImageProps = t.strictInterface({
        image = t.string,
        imageHeight = t.number,
        text = t.optional(t.string),
    }),
    screenSize = t.Vector2,
    onDismiss = t.callback,
    onCancel = t.callback,
    onConfirm = t.callback,
    blurBackground = t.boolean,
    visible = t.boolean,
})
v1.defaultProps = {blurBackground = false}

function v1.render(a1)
    -- Line: 47
    -- upvalues: withFoundationOrUIBloxStyle (val), Roact (val), CoreGui (val), EducationalModal (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 48
            return {
                Theme = {
                    Overlay = {
                        Color = a1.Color.Common.Scrim.Color3,
                        Transparency = a1.Color.Common.Scrim.Transparency,
                    },
                },
            }
        end,
        function(a1_2) -- Line: 54; upvalues: Roact (upval), CoreGui (upval), a1 (val), EducationalModal (upval)
            return Roact.createElement(
                Roact.Portal,
                {target = CoreGui},
                {
                    InGameMenuEducationalPopupDialog = Roact.createElement(
                        "ScreenGui",
                        {
                            IgnoreGuiInset = true,
                            OnTopOfCoreBlur = a1.props.blurBackground,
                            Enabled = a1.props.visible,
                            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                        },
                        {
                            Overlay = Roact.createElement(
                                "TextButton",
                                {
                                    AutoButtonColor = false,
                                    BorderSizePixel = 0,
                                    Text = "",
                                    BackgroundColor3 = a1_2.Theme.Overlay.Color,
                                    BackgroundTransparency = a1_2.Theme.Overlay.Transparency,
                                    Size = UDim2.fromScale(1, 1),
                                }
                            ),
                            Popup = Roact.createElement(
                                EducationalModal,
                                {
                                    bodyContents = a1.props.bodyContents,
                                    cancelText = a1.props.cancelText,
                                    confirmText = a1.props.confirmText,
                                    titleText = a1.props.titleText,
                                    titleBackgroundImageProps = a1.props.titleBackgroundImageProps,
                                    screenSize = a1.props.screenSize,
                                    onDismiss = a1.props.onDismiss,
                                    onCancel = a1.props.onCancel,
                                    onConfirm = a1.props.onConfirm,
                                }
                            ),
                        }
                    ),
                }
            )
        end
    )
end

function v1.bindActions(a1) -- Line: 89; upvalues: ContextActionService (val)
    local Escape = Enum.KeyCode.Escape
    ContextActionService:BindCoreAction(
        "EducationalPopupConfirm",
        function(a1_2, a2, a3) -- Line: 90; upvalues: a1 (val)
            if a2 == Enum.UserInputState.Begin then
                a1.props.onDismiss()
            end
        end,
        false,
        Escape
    )
end

function v1.unbindActions(a1) -- Line: 99; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("EducationalPopupConfirm")
end

function v1:updateBlur() -- Line: 103; upvalues: RunService (val)
    RunService:SetRobloxGuiFocused(self.props.blurBackground and self.props.visible and not game:GetService("VRService").VREnabled)
end

function v1.didMount(a1) -- Line: 110
    a1:updateBlur()

    if a1.props.visible then
        a1:bindActions()
    end
end

function v1.didUpdate(a1) -- Line: 118
    a1:updateBlur()

    if a1.props.visible then
        a1:bindActions()
        return
    end

    a1:unbindActions()
end

function v1.willUnmount(a1) -- Line: 128; upvalues: RunService (val)
    if a1.props.blurBackground then
        RunService:SetRobloxGuiFocused(false)
    end

    a1:unbindActions()
end

return v1