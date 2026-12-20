-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Components.HelpModal
-- Decompile time: 4.24 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local Parent = script.Parent.Parent
local ThemedTextLabel = require(Parent.Components.PortedComponents.ThemedTextLabel)
local ModalDialog = require(Parent.Components.ModalDialog)
local ShowHelpModalThunk = require(Parent.Thunks.ShowHelpModalThunk)
local withLocalization = require(CorePackages.Workspace.Packages.Localization).withLocalization
local v1 = Roact.PureComponent:extend("HelpModal")
local FFlagTopBarSignalizeScreenSize = require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeScreenSize
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local GetFFlagEnableSendImageFeedbackToBackend = require(RobloxGui.Modules.Flags.GetFFlagEnableSendImageFeedbackToBackend)

function v1.init(a1) -- Line: 37; upvalues: FFlagTopBarSignalizeScreenSize (val), Display (val), Signals (val)
    function a1.onDismiss() -- Line: 38; upvalues: a1 (val)
        a1.props.showHelpModal(false)
    end

    if FFlagTopBarSignalizeScreenSize then
        local getViewportSize = (Display.GetDisplayStore(false)).getViewportSize
        a1.disposeScreenSize = Signals.createEffect(function(a1_2)
            -- Line: 45
            -- upvalues: a1 (val), getViewportSize (val)
            a1:setState({screenSize = getViewportSize(a1_2)})
        end)
    end
end

function v1.willUnmount(a1) -- Line: 53; upvalues: FFlagTopBarSignalizeScreenSize (val)
    if FFlagTopBarSignalizeScreenSize then
        a1.disposeScreenSize()
    end
end

function v1.render(a1)
    -- Line: 59
    -- upvalues: withLocalization (val), GetFFlagEnableSendImageFeedbackToBackend (val), Roact (val), ModalDialog (val)
    -- upvalues: FFlagTopBarSignalizeScreenSize (val), ThemedTextLabel (val)
    return withLocalization({
        mainHeader = "CoreScripts.Feedback.Help.MainHeader",
        instructionLabel = if not GetFFlagEnableSendImageFeedbackToBackend() then
            "CoreScripts.Feedback.Help.Instructions"
        else
            "CoreScripts.Feedback.Help.InstructionsWithImage",
    })(function(a1_2)
        -- Line: 65
        -- upvalues: Roact (upval), ModalDialog (upval), a1 (val), FFlagTopBarSignalizeScreenSize (upval)
        -- upvalues: ThemedTextLabel (upval)
        local createElement = Roact.createElement
        local v1 = ModalDialog
        local v2 = {
            maxHeight = 130,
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
        v2.contents = Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
            {
                Padding = Roact.createElement(
                    "UIPadding",
                    {PaddingLeft = UDim.new(0, 24), PaddingRight = UDim.new(0, 24)}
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
    function(a1) -- Line: 103; upvalues: FFlagTopBarSignalizeScreenSize (val)
        return {
            screenSize = if not FFlagTopBarSignalizeScreenSize then a1.displayOptions.screenSize else nil,
            visible = a1.common.showHelpModal,
        }
    end,
    function(a1) -- Line: 108; upvalues: ShowHelpModalThunk (val)
        return {
            showHelpModal = function(a1_2) -- Line: 110; upvalues: a1 (val), ShowHelpModalThunk (upval)
                a1(ShowHelpModalThunk(a1_2))
            end,
        }
    end
)(v1)