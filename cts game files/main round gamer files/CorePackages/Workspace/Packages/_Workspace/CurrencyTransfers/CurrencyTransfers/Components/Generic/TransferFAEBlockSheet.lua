-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Generic.TransferFAEBlockSheet
-- Decompile time: 18.42 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local TransferLocalizationKeys = require(CurrencyTransfers.Localization.TransferLocalizationKeys)
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Sheet = Foundation.Sheet
local Button = Foundation.Button
local View = Foundation.View
local Text = Foundation.Text
local FillBehavior = Foundation.Enums.FillBehavior
local useScaledValue = Foundation.Hooks.useScaledValue
local Enums = Foundation.Enums
local getIconRichText = Foundation.Utility.getIconRichText
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useTransferStore = require(CurrencyTransfers.Hooks.useTransferStore)
local processTransfer = require(CurrencyTransfers.Actions.Send.processTransfer)
local acceptTransfer = require(CurrencyTransfers.Actions.Receive.acceptTransfer)
local PromptState = require(CurrencyTransfers.Enums.PromptState)
local TransferDirection = require(CurrencyTransfers.Enums.TransferDirection)
local AmpUpsell = require(Parent.AmpUpsell)
local AccessResponseEnum = AmpUpsell.AmpEnums.AccessResponseEnum
local InExpAmpWizardController = AmpUpsell.InExpAmpWizardController
local OpenAmpWizardContainer = AmpUpsell.OpenAmpWizardContainer
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local TransferOrigination = require(CurrencyTransfers.Enums.TransferOrigination)
local GetFFlagCurrencyTransferUseAmpWizardContainerForInApp = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferUseAmpWizardContainerForInApp)
local AmpWizardTransferConstants = require(CurrencyTransfers.Constants.AmpWizardTransferConstants)
local getCounterUserId = require(CurrencyTransfers.Utils.getCounterUserId)
local CurrencyTransferTelemetry = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local RobuxTransferFlowEventName = require(CurrencyTransfers.Enums.RobuxTransferFlowEventName)
local logCurrencyTransferCounter = require(CurrencyTransfers.Utils.logCurrencyTransferCounter)
local logRobuxTransferFlowEvent = require(CurrencyTransfers.Utils.logRobuxTransferFlowEvent)
local GetFFlagCurrencyTransferFocusNavigation = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFocusNavigation)
local useTransferSheetFocus = require(CurrencyTransfers.Hooks.useTransferSheetFocus)

return function(a1)
    -- Line: 63
    -- upvalues: useLocalization (val), TransferLocalizationKeys (val), useTransferStore (val), useDispatch (val)
    -- upvalues: GetFFlagCurrencyTransferUseAmpWizardContainerForInApp (val), TransferOrigination (val)
    -- upvalues: useScaledValue (val), React (val), logCurrencyTransferCounter (val), CurrencyTransferTelemetry (val)
    -- upvalues: SharedFlags (val), logRobuxTransferFlowEvent (val), RobuxTransferFlowEventName (val)
    -- upvalues: TransferDirection (val), GetFFlagCurrencyTransferFocusNavigation (val), useTransferSheetFocus (val)
    -- upvalues: Sheet (val), View (val), Text (val), getIconRichText (val), Enums (val), Button (val)
    -- upvalues: PromptState (val), getCounterUserId (val), AccessResponseEnum (val), acceptTransfer (val)
    -- upvalues: processTransfer (val), InExpAmpWizardController (val), AmpWizardTransferConstants (val)
    -- upvalues: OpenAmpWizardContainer (val), ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local v1 = useLocalization(TransferLocalizationKeys.Presets.TransferFAEBlockSheet)
    local u7 = useTransferStore()
    local u9 = useDispatch()
    local direction = a1.direction
    local triggerOnClose = u7.triggerOnClose
    local u14 = u7.getSelectedAmount(false)
    local u25 = (if not GetFFlagCurrencyTransferUseAmpWizardContainerForInApp() then
        nil
    else
        u7.getTransferOrigination(false))
        == TransferOrigination.InExperience
    local v2 = useScaledValue(420)
    local v3 = {u7}

    React.useEffect(
        function()
            -- Line: 77
            -- upvalues: logCurrencyTransferCounter (upval), u7 (val), CurrencyTransferTelemetry (upval)
            -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
            logCurrencyTransferCounter(
                u7,
                CurrencyTransferTelemetry.CurrencyTransferFAEBlockSheetShownCounter,
                {recourseSurface = "fae"}
            )

            if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.fae_block_shown)
            end

            return nil
        end,
        v3
    )

    local RequireSenderFAE = if direction ~= TransferDirection.Send then
        v1.RequireReceiverFAE
    else
        v1.RequireSenderFAE
    local RequireFAE = v1.RequireFAE
    v3 = nil
    local v4 = nil

    if GetFFlagCurrencyTransferFocusNavigation() then
        local v5, v6 = useTransferSheetFocus(triggerOnClose)
        v3 = v5
        v4 = v6
    end

    return React.createElement(
        Sheet.Root,
        {preferCenterSheet = true, snapPoints = {v2, 0.5}, onClose = triggerOnClose, ref = v3},
        {
            Content = React.createElement(
                Sheet.Content,
                {LayoutOrder = 1},
                {
                    SheetContentContainer = React.createElement(
                        View,
                        {
                            tag = "col gap-small auto-y size-full-0 align-x-center padding-top-xlarge padding-x-large",
                        },
                        {
                            IconsContainer = React.createElement(
                                View,
                                {
                                    tag = "auto-xy position-relative padding-bottom-large",
                                    LayoutOrder = 1,
                                    Size = UDim2.fromOffset(300, 140),
                                },
                                {
                                    ShieldIconContainer = React.createElement(
                                        View,
                                        {
                                            tag = "radius-medium stroke-default bg-surface-100 align-x-center align-y-center position-absolute",
                                            Rotation = -15,
                                            ZIndex = 2,
                                            Size = UDim2.fromOffset(100, 100),
                                            Position = UDim2.new(0.5, -40, 0.5, 10),
                                            AnchorPoint = Vector2.new(0.5, 0.5),
                                        },
                                        {
                                            ShieldIcon = React.createElement(
                                                Text,
                                                {
                                                    tag = "content-emphasis text-align-x-center text-display-medium",
                                                    RichText = true,
                                                    Text = getIconRichText(Enums.IconName.ShieldCheck),
                                                    Size = UDim2.fromOffset(72, 72),
                                                    Position = UDim2.new(0.5, 0, 0.5, 0),
                                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                                }
                                            ),
                                        }
                                    ),
                                    RobuxIconContainer = React.createElement(
                                        View,
                                        {
                                            tag = "radius-medium stroke-default bg-surface-100 align-x-center align-y-center position-absolute",
                                            Rotation = 15,
                                            ZIndex = 1,
                                            Size = UDim2.fromOffset(100, 100),
                                            Position = UDim2.new(0.5, 55, 0.5, -10),
                                            AnchorPoint = Vector2.new(0.5, 0.5),
                                        },
                                        {
                                            RobuxIcon = React.createElement(
                                                Text,
                                                {
                                                    tag = "content-emphasis text-align-x-center text-display-medium",
                                                    RichText = true,
                                                    Text = getIconRichText("robux"),
                                                    Size = UDim2.fromOffset(72, 72),
                                                    Position = UDim2.new(0.5, 0, 0.5, 0),
                                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                                }
                                            ),
                                        }
                                    ),
                                }
                            ),
                            TitleText = React.createElement(
                                Text,
                                {
                                    tag = "text-heading-medium content-emphasis text-align-x-left text-wrap padding-top-xlarge",
                                    LayoutOrder = 2,
                                    Text = RequireSenderFAE,
                                    Size = UDim2.new(1, 0, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                }
                            ),
                            BodyText = React.createElement(
                                Text,
                                {
                                    tag = "text-body-medium content-default text-align-x-left text-wrap",
                                    LayoutOrder = 3,
                                    Text = RequireFAE,
                                    Size = UDim2.new(1, 0, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                }
                            ),
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                Sheet.Actions,
                {LayoutOrder = 2},
                {
                    React.createElement(
                        View,
                        {
                            tag = "col auto-y align-y-center align-x-center size-full-0 gap-small padding-x-medium padding-bottom-large",
                        },
                        {
                            React.createElement(
                                View,
                                {tag = "row auto-y size-full-0 gap-small"},
                                {
                                    React.createElement(
                                        Button,
                                        {
                                            ref = v4,
                                            text = v1.Continue,
                                            onActivated = function()
                                                -- Line: 178
                                                -- upvalues: logCurrencyTransferCounter (upval), u7 (val)
                                                -- upvalues: CurrencyTransferTelemetry (upval), SharedFlags (upval)
                                                -- upvalues: logRobuxTransferFlowEvent (upval)
                                                -- upvalues: RobuxTransferFlowEventName (upval), a1 (val)
                                                -- upvalues: PromptState (upval), getCounterUserId (upval)
                                                -- upvalues: direction (val), AccessResponseEnum (upval)
                                                -- upvalues: TransferDirection (upval), acceptTransfer (upval)
                                                -- upvalues: processTransfer (upval), u14 (val), triggerOnClose (val)
                                                -- upvalues: u25 (val)
                                                -- upvalues: GetFFlagCurrencyTransferUseAmpWizardContainerForInApp (upval)
                                                -- upvalues: InExpAmpWizardController (upval)
                                                -- upvalues: AmpWizardTransferConstants (upval), u9 (val)
                                                -- upvalues: OpenAmpWizardContainer (upval)
                                                logCurrencyTransferCounter(
                                                    u7,
                                                    CurrencyTransferTelemetry.CurrencyTransferFAEBlockContinueClickedCounter,
                                                    {recourseSurface = "fae"}
                                                )

                                                if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                                                    logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.fae_continue_clicked)
                                                end

                                                if not a1.ampFeatureCheck then
                                                    print("No ampFeatureCheck available")
                                                    triggerOnClose()

                                                    return
                                                end

                                                local v1 = u7.getPromptState(false)
                                                u7.setPreviousPromptState(v1)
                                                u7.setPromptState(PromptState.Hidden)

                                                local v2 = getCounterUserId(u7, direction)
                                                local v3 = nil

                                                if v2 then
                                                    v3 = {{name = "targetUser", type = "UserId", value = tostring(v2)}}
                                                end

                                                local function v4(a1, a2)
                                                    -- Line: 203
                                                    -- upvalues: u7 (upval), AccessResponseEnum (upval)
                                                    -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval)
                                                    -- upvalues: RobuxTransferFlowEventName (upval), direction (upval)
                                                    -- upvalues: TransferDirection (upval), acceptTransfer (upval)
                                                    -- upvalues: processTransfer (upval), u14 (upval)
                                                    -- upvalues: triggerOnClose (upval)
                                                    local v1 = u7.getPreviousPromptState(false)

                                                    if v1 then
                                                        u7.setPromptState(v1)
                                                    end

                                                    if a1 ~= AccessResponseEnum.Granted then
                                                        triggerOnClose()
                                                        return
                                                    end

                                                    if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                                                        logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.age_verification_completed)
                                                    end

                                                    if direction == TransferDirection.Receive then
                                                        acceptTransfer(u7)
                                                        return
                                                    end

                                                    if direction ~= TransferDirection.Send then
                                                        return
                                                    end

                                                    processTransfer(u7, u14 or 0)
                                                end

                                                if not u25
                                                    and GetFFlagCurrencyTransferUseAmpWizardContainerForInApp() then
                                                    u9(OpenAmpWizardContainer(a1.ampFeatureCheck, v4, nil, AmpWizardTransferConstants.ENTRY_POINT_EVENT_CTX, v3, AmpWizardTransferConstants.NAMESPACE_NAME))
                                                    return
                                                end

                                                InExpAmpWizardController.OpenAmpWizardContainerInExp(a1.ampFeatureCheck, v4, nil, AmpWizardTransferConstants.ENTRY_POINT_EVENT_CTX, v3, AmpWizardTransferConstants.NAMESPACE_NAME)
                                            end,
                                            variant = ButtonVariant.Emphasis,
                                            fillBehavior = FillBehavior.Fill,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end