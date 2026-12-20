-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Components.OnboardingModal
-- Decompile time: 5.53 ms

local CorePackages = game:GetService("CorePackages")
local UIBlox = require(CorePackages.Packages.UIBlox)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local Parent = script.Parent.Parent
local ThemedTextLabel = require(Parent.Components.PortedComponents.ThemedTextLabel)
local ModalDialog = require(Parent.Components.ModalDialog)
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local ShowOnboardingModalThunk = require(Parent.Thunks.ShowOnboardingModalThunk)
local withLocalization = require(CorePackages.Workspace.Packages.Localization).withLocalization
local v1 = Roact.PureComponent:extend("OnboardingModal")
local FFlagTopBarSignalizeScreenSize = require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeScreenSize
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local GetFFlagEnableSendImageFeedbackToBackend = require(RobloxGui.Modules.Flags.GetFFlagEnableSendImageFeedbackToBackend)

function v1.init(a1)
    -- Line: 40
    -- upvalues: ExperienceStateCaptureService (val), FFlagTopBarSignalizeScreenSize (val), Display (val), Signals (val)
    function a1.onDismiss() -- Line: 41; upvalues: a1 (val)
        a1.props.showOnboardingModal(false)
    end

    function a1.onCancel() -- Line: 45; upvalues: ExperienceStateCaptureService (upval)
        ExperienceStateCaptureService:ToggleCaptureMode()
    end

    if FFlagTopBarSignalizeScreenSize then
        local getViewportSize = (Display.GetDisplayStore(false)).getViewportSize
        a1.disposeScreenSize = Signals.createEffect(function(a1_2)
            -- Line: 52
            -- upvalues: a1 (val), getViewportSize (val)
            a1:setState({screenSize = getViewportSize(a1_2)})
        end)
    end
end

function v1.willUnmount(a1) -- Line: 60; upvalues: FFlagTopBarSignalizeScreenSize (val)
    if FFlagTopBarSignalizeScreenSize then
        a1.disposeScreenSize()
    end
end

function v1.render(a1)
    -- Line: 66
    -- upvalues: withLocalization (val), GetFFlagEnableSendImageFeedbackToBackend (val), Roact (val), ModalDialog (val)
    -- upvalues: FFlagTopBarSignalizeScreenSize (val), ButtonStack (val), ButtonType (val), ThemedTextLabel (val)
    return withLocalization({
        mainHeader = "CoreScripts.Feedback.Onboarding.MainHeader",
        cancel = "CoreScripts.Feedback.Onboarding.Cancel",
        start = "CoreScripts.Feedback.Onboarding.Start",
        instructionLabel = if not GetFFlagEnableSendImageFeedbackToBackend() then
            "CoreScripts.Feedback.Onboarding.Instructions"
        else
            "CoreScripts.Feedback.Onboarding.InstructionsWithImage",
    })(function(a1_2)
        -- Line: 74
        -- upvalues: Roact (upval), ModalDialog (upval), a1 (val), FFlagTopBarSignalizeScreenSize (upval)
        -- upvalues: ButtonStack (upval), ButtonType (upval), ThemedTextLabel (upval)
        local createElement = Roact.createElement
        local v1 = ModalDialog
        local v2 = {
            maxHeight = 200,
            maxWidth = 540,
            showCloseButton = true,
            visible = a1.props.visible,
        }
        local screenSize = if not FFlagTopBarSignalizeScreenSize then
            a1.props.screenSize
        else
            a1.state.screenSize
        v2.screenSize = screenSize
        v2.titleText = a1_2.mainHeader
        v2.actionButtons = Roact.createElement(
            ButtonStack,
            {
                buttonHeight = 36,
                buttons = {
                    {
                        buttonType = ButtonType.Secondary,
                        props = {onActivated = a1.onCancel, text = a1_2.cancel},
                    },
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            isDisabled = false,
                            onActivated = a1.onDismiss,
                            text = a1_2.start,
                        },
                    },
                },
            }
        )
        v2.contents = Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
            {
                Padding = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = UDim.new(0, 24),
                        PaddingRight = UDim.new(0, 24),
                        PaddingBottom = UDim.new(0, 24),
                    }
                ),
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                    }
                ),
                InstructionLabel = Roact.createElement(
                    ThemedTextLabel,
                    {
                        LayoutOrder = 1,
                        fontKey = "Body",
                        themeKey = "TextDefault",
                        TextWrapped = true,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 76, 0.5, 0),
                        Size = UDim2.new(1, 0, 0.4, 36),
                        Text = a1_2.instructionLabel,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }
                ),
            }
        )
        v2.onDismiss = a1.onDismiss

        return createElement(v1, v2)
    end)
end

return RoactRodux.connect(
    function(a1) -- Line: 133; upvalues: FFlagTopBarSignalizeScreenSize (val)
        return {
            screenSize = if not FFlagTopBarSignalizeScreenSize then a1.displayOptions.screenSize else nil,
            visible = a1.common.showOnboardingModal,
        }
    end,
    function(a1) -- Line: 138; upvalues: ShowOnboardingModalThunk (val)
        return {
            showOnboardingModal = function(a1_2) -- Line: 140; upvalues: a1 (val), ShowOnboardingModalThunk (upval)
                a1(ShowOnboardingModalThunk(a1_2))
            end,
        }
    end
)(v1)