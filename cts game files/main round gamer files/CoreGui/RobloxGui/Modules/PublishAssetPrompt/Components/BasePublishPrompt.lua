-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.BasePublishPrompt
-- Decompile time: 20.88 ms

local CorePackages = game:GetService("CorePackages")
local PublishAssetPrompt = script:FindFirstAncestor("PublishAssetPrompt")
local FFlagUseSignalsForPublishAssetPrompt = require(PublishAssetPrompt.Flags.FFlagUseSignalsForPublishAssetPrompt)
local connectIECPromptWrapper = require(PublishAssetPrompt.connectIECPromptWrapper)
local CoreGui = game:GetService("CoreGui")
local ExperienceAuthService = game:GetService("ExperienceAuthService")
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local withStyle = UIBlox.Style.withStyle
local FullPageModal = UIBlox.App.Dialog.Modal.FullPageModal
local Overlay = UIBlox.App.Dialog.Overlay
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local GamepadUtils = require(CorePackages.Workspace.Packages.InputUi).Gamepad.GamepadUtils
local MouseIconOverrideService = require(CorePackages.Workspace.Packages.CoreScriptsCommon).MouseIconOverrideService
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local InputType = require(CorePackages.Workspace.Packages.InputType)
local getInputGroup = require(CorePackages.Workspace.Packages.InputType).getInputGroup
local Parent = script.Parent
local LabeledTextBox = require(Parent.Common.LabeledTextBox)
local CloseOpenPrompt = require(script.Parent.Parent.Actions.CloseOpenPrompt)
local SetPromptVisibility = require(script.Parent.Parent.Actions.SetPromptVisibility)
local LeaveCreationAlert = require(script.Parent.LeaveCreationAlert)
local Constants = require(script.Parent.Parent.Constants)
local Constants_2 = require(RobloxGui.Modules.TopBar.Constants)
local PreviewViewport = require(Parent.Common.PreviewViewport)
local ValidationErrorModal = require(Parent.ValidationErrorModal)
local PublishAssetAnalytics = (require(CorePackages.Workspace.Packages.PurchasePrompt)).PublishAssetAnalytics
local v1 = Roact.PureComponent:extend("BasePublishPrompt")
local u187 = UDim.new(1.5, 0)

local function isGamepadInput(a1) -- Line: 74; upvalues: getInputGroup (val), InputType (val)
    return getInputGroup(a1) == InputType.InputTypeConstants.Gamepad
end

v1.validateProps = t.strictInterface({
    screenSize = t.Vector2,
    nameLabel = t.string,
    defaultName = t.string,
    promptBody = t.any,
    titleText = t.string,
    showingPreviewView = t.boolean,
    closePreviewView = t.callback,
    isMakeupPreview = t.optional(t.boolean),
    asset = t.optional(t.union(t.instanceOf("Model"), t.instanceIsA("AnimationClip"))),
    onNameUpdated = t.callback,
    canSubmit = t.callback,
    onSubmit = t.callback,
    enableInputDelayed = t.optional(t.boolean),
    isDelayedInput = t.optional(t.boolean),
    delayInputSeconds = t.optional(t.number),
    priceInRobux = t.optional(t.number),
    showTopScrim = t.optional(t.boolean),
    guid = t.any,
    scopes = t.any,
    errorMessage = t.optional(t.string),
    promptVisible = t.optional(t.boolean),
    closePrompt = t.callback,
    SetPromptVisibility = t.callback,
})

function v1.init(a1)
    -- Line: 113
    -- upvalues: Roact (val), Signals (val), Display (val), UserInputService (val), getInputGroup (val), InputType (val)
    -- upvalues: PublishAssetAnalytics (val), ExperienceAuthService (val)
    a1.swipeScrollingFrameRef = Roact.createRef()
    a1.inputState = nil
    a1.inputObject = nil
    a1.connection = nil
    a1.disposeUiScaleEffect = Signals.createEffect(function(a1_2) -- Line: 118; upvalues: Display (upval), a1 (val)
        a1:setState({UiScale = (Display.GetDisplayStore(a1_2)).getUIScale(a1_2)})
    end)

    function a1.storeInput(a1_2, a2, a3) -- Line: 125; upvalues: a1 (val)
        a1.inputState = a2
        a1.inputObject = a3

        return Enum.ContextActionResult.Sink
    end

    a1:setState({
        showUnsavedDataWarning = false,
        isGamepad = (getInputGroup((UserInputService:GetLastInputType()))) == InputType.InputTypeConstants.Gamepad,
    })

    function a1.closePrompt() -- Line: 139; upvalues: a1 (val)
        a1.props.closePrompt()
        a1.props.SetPromptVisibility(false)
    end

    function a1.showUnsavedDataWarning() -- Line: 144; upvalues: a1 (val), PublishAssetAnalytics (upval)
        a1:setState({showUnsavedDataWarning = true})
        PublishAssetAnalytics.sendButtonClicked(PublishAssetAnalytics.Section.BuyCreationPage, PublishAssetAnalytics.Element.X)
    end

    function a1.cancelClosePrompt() -- Line: 152; upvalues: a1 (val)
        a1:setState({showUnsavedDataWarning = false})
    end

    function a1.denyAndClose() -- Line: 158; upvalues: ExperienceAuthService (upval), a1 (val)
        ExperienceAuthService:ScopeCheckUIComplete(
            a1.props.guid,
            a1.props.scopes,
            Enum.ScopeCheckResult.ConsentDenied,
            {}
        )

        a1.closePrompt()
    end

    function a1.confirmAndUpload() -- Line: 169; upvalues: a1 (val)
        if a1.props.canSubmit() then
            a1.props.onSubmit()
        end
    end
end

function v1:setUpGamepad()
    -- Line: 176
    -- upvalues: UserInputService (val), ContextActionService (val), RunService (val), GamepadUtils (val), u187 (val)
    if UserInputService.GamepadEnabled then
        ContextActionService:UnbindCoreAction("ScrollPrompt")
        ContextActionService:BindCoreAction("ScrollPrompt", self.storeInput, false, Enum.KeyCode.Thumbstick2)

        self.connection = RunService.RenderStepped:Connect(function(a1)
            -- Line: 180
            -- upvalues: self (val), GamepadUtils (upval), u187 (upval)
            if self.inputState == Enum.UserInputState.Change and self.inputObject then
                local Position = self.inputObject.Position
                local current = self.swipeScrollingFrameRef.current
                local v1 = current.CanvasPosition.Y
                    + a1 * -GamepadUtils.normalizeStickByDeadzone(Position).Y * 1000

                if v1 <= current.AbsoluteSize.Y * u187.Scale + u187.Offset then
                    current.CanvasPosition = Vector2.new(0, v1)
                end
            end
        end)
        ContextActionService:UnbindCoreAction("ClosePrompt")
        ContextActionService:BindCoreAction("ClosePrompt", self.storeInput, false, Enum.KeyCode.ButtonB)
    end
end

function v1:cleanupGamepad() -- Line: 200; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("ClosePrompt")
    ContextActionService:UnbindCoreAction("ScrollPrompt")

    if self.connection then
        self.connection:Disconnect()
    end
end

function v1:overrideMouseIconBehavior() -- Line: 208; upvalues: MouseIconOverrideService (val)
    MouseIconOverrideService.push("BasePublishPromptOverrideKey", if not self.state.isGamepad then Enum.OverrideMouseIconBehavior.ForceShow else Enum.OverrideMouseIconBehavior.ForceHide)
end

function v1.removeMouseIconBehaviorOverride(a1) -- Line: 216; upvalues: MouseIconOverrideService (val)
    MouseIconOverrideService.pop("BasePublishPromptOverrideKey")
end

function v1.didMount(a1) -- Line: 220
    a1:setUpGamepad()
    a1.props.SetPromptVisibility(true)
    a1:overrideMouseIconBehavior()
end

function v1.didUpdate(a1, a2, a3) -- Line: 229
    if a2.promptVisible ~= a1.props.promptVisible and a1.props.promptVisible == false then
        a1.closePrompt()
    end

    if a1.state.isGamepad ~= a3.isGamepad then
        a1:overrideMouseIconBehavior()
    end
end

function v1.renderMiddle(a1, a2)
    -- Line: 243
    -- upvalues: withStyle (val), Roact (val), Constants (val), LabeledTextBox (val), normalizeFontFace (val)
    return withStyle(function(a1_2)
        -- Line: 244
        -- upvalues: Roact (upval), a1 (val), Constants (upval), LabeledTextBox (upval), a2 (val)
        -- upvalues: normalizeFontFace (upval)
        local Font = a1_2.Font
        local BaseSize = Font.BaseSize
        local Theme = a1_2.Theme
        local Footer = Font.Footer
        local Color = Theme.TextDefault.Color
        local createFragment = Roact.createFragment
        local v1 = {}
        local createElement = Roact.createElement
        local v2 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, -50),
            CanvasSize = UDim2.new(1, 0, 0, 0),
            ScrollBarThickness = 0,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            Selectable = false,
        }
        v2[Roact.Ref] = a1.swipeScrollingFrameRef
        v1.ScrollingFrame = createElement(
            "ScrollingFrame",
            v2,
            {
                layout = Roact.createElement(
                    "UIListLayout",
                    {
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Vertical,
                    }
                ),
                padding = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = UDim.new(0, Constants.PromptSidePadding),
                        PaddingRight = UDim.new(0, Constants.PromptSidePadding),
                    }
                ),
                NameInput = Roact.createElement(
                    LabeledTextBox,
                    {
                        LayoutOrder = 1,
                        topPadding = 24,
                        textBoxHeight = 30,
                        labelText = a1.props.nameLabel,
                        defaultText = a1.props.defaultName,
                        onTextUpdated = a1.props.onNameUpdated,
                    }
                ),
                PromptBody = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(1, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    },
                    a1.props.promptBody
                ),
            }
        )
        v1.BottomGradient = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                ZIndex = 2,
                Size = UDim2.new(1, 0, 0, 5),
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.new(0, 0, 1, -50),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            },
            {
                gradient = Roact.createElement(
                    "UIGradient",
                    {
                        Rotation = 270,
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Theme.BackgroundUIDefault.Color),
                            (ColorSequenceKeypoint.new(1, Theme.BackgroundUIDefault.Color)),
                        }),
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, Theme.BackgroundUIDefault.Transparency),
                            NumberSequenceKeypoint.new(0.5, Theme.BackgroundUIDefault.Transparency),
                            (NumberSequenceKeypoint.new(1, 1)),
                        }),
                    }
                ),
            }
        )
        v1.DisclaimerContainer = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 50),
                Position = UDim2.new(0, 0, 1, -50),
            },
            {
                padding = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = UDim.new(0, Constants.PromptSidePadding),
                        PaddingRight = UDim.new(0, Constants.PromptSidePadding),
                    }
                ),
                Disclaimer = Roact.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        TextWrapped = true,
                        Size = UDim2.fromScale(1, 1),
                        Text = a2.disclaimer,
                        FontFace = normalizeFontFace(a1_2.Tokens.Typography.CaptionSmall.Font),
                        TextSize = BaseSize * Footer.RelativeSize,
                        TextColor3 = Color,
                    }
                ),
            }
        )

        return createFragment(v1)
    end)
end

function v1:renderAlertLocalized(a2)
    -- Line: 335
    -- upvalues: GuiService (val), Constants_2 (val), withStyle (val), Roact (val), ExternalEventConnection (val)
    -- upvalues: UserInputService (val), getInputGroup (val), InputType (val), Overlay (val), FullPageModal (val)
    -- upvalues: ButtonType (val), LeaveCreationAlert (val), ValidationErrorModal (val), PreviewViewport (val)
    local GuiInset = GuiService:GetGuiInset()
    local u13 = UDim2.new(0, 0, 0, -GuiInset.Y)
    local u19 = UDim2.new(1, 0, 1, GuiInset.Y)
    local u24 = Constants_2.TopBarHeight * self.state.UiScale

    return withStyle(function(a1)
        -- Line: 341
        -- upvalues: self (val), a2 (val), Roact (upval), ExternalEventConnection (upval), UserInputService (upval)
        -- upvalues: getInputGroup (upval), InputType (upval), u13 (val), u19 (val), Overlay (upval), u24 (val)
        -- upvalues: FullPageModal (upval), ButtonType (upval), LeaveCreationAlert (upval), ValidationErrorModal (upval)
        -- upvalues: PreviewViewport (upval)
        local Theme = a1.Theme
        local submit = if not self.props.priceInRobux then
            a2.submit
        else
            if not (0 < self.props.priceInRobux) then
                a2.submit
            else
                string.format("%s %i", "", self.props.priceInRobux)
        local createFragment = Roact.createFragment
        local v1 = {
            LastInputTypeConnection = Roact.createElement(
                ExternalEventConnection,
                {
                    event = UserInputService.LastInputTypeChanged,
                    callback = function(a1) -- Line: 351; upvalues: self (upval), getInputGroup (upval), InputType (upval)
                        self:setState({
                            isGamepad = (getInputGroup(a1)) == InputType.InputTypeConstants.Gamepad,
                        })
                    end,
                }
            ),
        }
        v1.BottomScrim = Roact.createElement(
            "Frame",
            {ZIndex = -1, BackgroundTransparency = 1, Position = u13, Size = u19},
            {
                Overlay = Roact.createElement(
                    Overlay,
                    {showGradient = false}
                ),
                InputSink = Roact.createElement(
                    "TextButton",
                    {
                        BackgroundTransparency = 1,
                        Text = "",
                        Modal = true,
                        Size = UDim2.fromScale(1, 1),
                    }
                ),
            }
        )
        v1.PublishPrompt = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, -u24),
                Position = UDim2.fromOffset(0, u24),
                Visible = not self.state.showUnsavedDataWarning
                    and not self.props.showingPreviewView and not self.props.showTopScrim,
            },
            {
                FullPageModal = Roact.createElement(
                    FullPageModal,
                    {
                        distanceFromTop = 4,
                        marginSize = 0,
                        title = self.props.titleText,
                        onCloseClicked = self.showUnsavedDataWarning,
                        screenSize = self.props.screenSize,
                        buttonStackProps = {
                            disableRoactGamepadButtonSelection = true,
                            buttons = {
                                {
                                    buttonType = ButtonType.PrimarySystem,
                                    props = {
                                        isDisabled = not self.props.canSubmit(),
                                        isDelayedInput = self.props.isDelayedInput,
                                        enableInputDelayed = self.props.enableInputDelayed,
                                        delayInputSeconds = self.props.delayInputSeconds,
                                        onActivated = self.confirmAndUpload,
                                        text = submit,
                                        isLoading = not self.props.priceInRobux,
                                    },
                                },
                            },
                        },
                    },
                    {middleContent = self:renderMiddle(a2)}
                ),
            }
        )
        v1.LeaveCreationAlert = if not self.state.showUnsavedDataWarning then
            nil
        else
            Roact.createElement(
                LeaveCreationAlert,
                {
                    screenSize = self.props.screenSize,
                    closePrompt = self.denyAndClose,
                    cancelClosePrompt = self.cancelClosePrompt,
                }
            )
        v1.ValidationErrorAlert = if not self.props.errorMessage then
            nil
        else
            Roact.createElement(
                ValidationErrorModal,
                {screenSize = self.props.screenSize, closePrompt = self.closePrompt}
            )
        local v2 = self.props.showingPreviewView
            and Roact.createElement(
                "Frame",
                {
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = Theme.BackgroundUIDefault.Color,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    BackgroundTransparency = Theme.BackgroundUIDefault.Transparency,
                },
                {
                    PreviewViewport = Roact.createElement(
                        PreviewViewport,
                        {
                            asset = self.props.asset,
                            closePreviewView = self.props.closePreviewView,
                            isMakeupPreview = self.props.isMakeupPreview,
                        }
                    ),
                }
            )
            or nil
        v1.PreviewFrame = v2
        v1.TopScrim = Roact.createElement(
            "Frame",
            {
                ZIndex = 2,
                BackgroundTransparency = 1,
                Position = u13,
                Size = u19,
                Visible = self.props.showTopScrim,
            },
            {
                InputSink = Roact.createElement(
                    "TextButton",
                    {BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1)}
                ),
            }
        )

        return createFragment(v1)
    end)
end

local function GetLocalizedStrings() -- Line: 457; upvalues: RobloxTranslator (val)
    return {
        submit = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.Submit"),
        disclaimer = RobloxTranslator:FormatByKey("CoreScripts.PublishCommon.Disclaimer"),
    }
end

function v1.render(a1) -- Line: 465; upvalues: RobloxTranslator (val)
    return a1:renderAlertLocalized({
        submit = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.Submit"),
        disclaimer = RobloxTranslator:FormatByKey("CoreScripts.PublishCommon.Disclaimer"),
    })
end

function v1.willUnmount(a1) -- Line: 470
    a1:removeMouseIconBehaviorOverride()
    a1:cleanupGamepad()

    if a1.disposeUiScaleEffect then
        a1.disposeUiScaleEffect()
    end

    a1.props.SetPromptVisibility(false)
end

if FFlagUseSignalsForPublishAssetPrompt then
    return (connectIECPromptWrapper(function(a1, a2) -- Line: 503
        return {
            guid = a1.getGuid(a2),
            scopes = a1.getScopes(a2),
            errorMessage = a1.getErrorMessage(a2),
            promptVisible = a1.getPromptVisible(a2),
            closePrompt = a1.closeOpenPrompt,
            SetPromptVisibility = a1.setPromptVisibility,
        }
    end)(v1))
end

return (RoactRodux.connect(
    function(a1) -- Line: 483
        return {
            guid = a1.promptRequest.promptInfo.guid,
            scopes = a1.promptRequest.promptInfo.scopes,
            errorMessage = a1.promptRequest.promptInfo.errorMessage,
            promptVisible = a1.promptRequest.promptInfo.promptVisible,
        }
    end,
    function(a1) -- Line: 492; upvalues: CloseOpenPrompt (val), SetPromptVisibility (val)
        return {
            closePrompt = function() -- Line: 494; upvalues: a1 (val), CloseOpenPrompt (upval)
                return a1(CloseOpenPrompt())
            end,
            SetPromptVisibility = function(a1_2) -- Line: 497; upvalues: a1 (val), SetPromptVisibility (upval)
                return a1(SetPromptVisibility(a1_2))
            end,
        }
    end
)(v1))