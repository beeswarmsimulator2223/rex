-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Components.ReportSentDialog
-- Decompile time: 17.54 ms

local ContextActionService = game:GetService("ContextActionService")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local t = require(CorePackages.Packages.t)
local withStyle = UIBlox.Core.Style.withStyle
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local Parent = script.Parent.Parent
local Dependencies = require(Parent.Dependencies)
local FocusHandler = require(Dependencies.FocusHandler)
local playerInterface = require(Dependencies.playerInterface)
local Divider = require(Dependencies.Divider)
local ThemedTextLabel = require(Dependencies.ThemedTextLabel)
local withLocalization = require(Dependencies.withLocalization)
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local BlockPlayer = require(Parent.Thunks.BlockPlayer)
local BlockPlayerItem = require(Parent.Components.BlockPlayerItem)
local EndReportFlow = require(Parent.Actions.EndReportFlow)

require(Parent.Actions.OpenBlockPlayerDialog)

local ShowToast = require(Parent.Actions.ShowToast)
local Constants = require(Parent.Resources.Constants)
local Assets = require(Parent.Resources.Assets)
local ModalDialog = require(Parent.Components.ModalDialog)
local Constants_2 = require(RobloxGui.Modules.VoiceChat.Constants)
local v1 = Roact.PureComponent:extend("ReportSentDialog")
v1.validateProps = t.strictInterface({
    isReportSentOpen = t.boolean,
    screenSize = t.Vector2,
    inputType = t.optional(t.string),
    reportType = t.optional(t.valueOf(Constants.ReportType)),
    targetPlayer = t.optional(playerInterface),
    blockPlayer = t.callback,
    showToast = t.callback,
    closeDialog = t.callback,
    reportCategory = t.optional(t.string),
})

function isPlayerUserIdMuted(a1) -- Line: 55; upvalues: default (val)
    local isMutedLocally = false

    if default.participants then
        local v1 = default.participants[tostring(a1)]

        if v1 then
            isMutedLocally = v1.isMutedLocally
        end
    end

    return isMutedLocally
end

function v1.init(a1) -- Line: 66; upvalues: Roact (val), default (val), Constants_2 (val)
    a1:clearState()

    a1.buttonRef = Roact.createRef()

    function a1.onBlockCheckBoxActivated(a1_2) -- Line: 70; upvalues: a1 (val)
        local v1 = {isBlockCheckBoxSelected = a1_2}
        v1.isMuteCheckBoxSelected = if not a1_2 then
            a1.state.isMuteCheckBoxSelected
        else
            if not a1:isVoiceReport() then a1.state.isMuteCheckBoxSelected else true

        a1:setState(v1)
    end

    function a1.onMuteCheckBoxActivated(a1_2) -- Line: 79; upvalues: a1 (val)
        a1:setState({isMuteCheckBoxSelected = a1_2})
    end

    function a1.hasMuteChanged() -- Line: 85; upvalues: a1 (val)
        return a1.state.isMuteCheckBoxSelected ~= a1.state.wasPlayerMutedWhenDialogOpened
    end

    function a1.getToastMessage(a1_2) -- Line: 89; upvalues: a1 (val)
        local v1 = {title = a1_2.toastDefaultTitle, description = a1_2.toastDefaultDescription}

        if a1.state.isMuteCheckBoxSelected and a1.state.isBlockCheckBoxSelected then
            v1.title = a1_2.toastMutedAndBlockedTitle
            v1.description = a1_2.toastMutedAndBlockedDescription

            return v1
        end

        if a1.state.isMuteCheckBoxSelected then
            v1.title = a1_2.toastMutedTitle
            v1.description = a1_2.toastMutedDescription

            return v1
        end

        if a1.state.isBlockCheckBoxSelected then
            v1.title = a1_2.toastBlockedTitle
            v1.description = a1_2.toastBlockedDescription
        end

        return v1
    end

    function a1.onConfirm(a1_2) -- Line: 110; upvalues: a1 (val), default (upval), Constants_2 (upval)
        if a1:isReportingPlayer() then
            local v1 = a1.getToastMessage(a1_2)

            if a1:hasMuteChanged() then
                default:ToggleMutePlayer(a1.props.targetPlayer.UserId, Constants_2.VOICE_CONTEXT_TYPE.REPORT_MENU)
            end

            if not a1.state.isBlockCheckBoxSelected then
                a1.props.showToast(v1.title, v1.description)
            else
                a1.props.blockPlayer(a1.props.targetPlayer, v1.title, v1.description)
            end
        end

        a1.props.closeDialog()
        a1:clearState()
    end

    function a1.onCancel() -- Line: 131; upvalues: a1 (val)
        a1.props.closeDialog()
        a1:clearState()
    end
end

function v1:clearState() -- Line: 137
    self:setState({
        wasPlayerMutedWhenDialogOpened = false,
        isMuteCheckBoxSelected = false,
        isBlockCheckBoxSelected = false,
    })
end

function v1:isVoiceReport() -- Line: 145; upvalues: Constants (val)
    return self:isReportingPlayer()
        and self.props.reportCategory == Constants.Category.Voice
end

function v1:doesRequireConfirmation() -- Line: 149
    return self.state.isBlockCheckBoxSelected or self:hasMuteChanged()
end

function v1:isReportingPlayer() -- Line: 154; upvalues: Constants (val)
    local v1 = false

    if self.props.reportType == Constants.ReportType.Player then
        v1 = self.props.targetPlayer ~= nil
    end

    return v1
end

function v1:renderFocusHandler()
    -- Line: 158
    -- upvalues: Roact (val), FocusHandler (val), Constants (val), GuiService (val), ContextActionService (val)
    local createElement = Roact.createElement
    local v1 = {}
    local isReportSentOpen = false

    if self.props.inputType == Constants.InputType.Gamepad then
        isReportSentOpen = self.props.isReportSentOpen
    end

    v1.isFocused = isReportSentOpen

    function v1.didFocus() -- Line: 161; upvalues: GuiService (upval), self (val), ContextActionService (upval)
        GuiService:RemoveSelectionGroup("ReportSentDialogGroup")
        GuiService:AddSelectionParent("ReportSentDialogGroup", (self.buttonRef:getValue()))

        GuiService.SelectedCoreObject = self.buttonRef:getValue()
        local v1 = ContextActionService
        local ButtonB = Enum.KeyCode.ButtonB
        local ButtonY = Enum.KeyCode.ButtonY
        local ButtonX = Enum.KeyCode.ButtonX

        v1:BindCoreAction(
            "ReporSentDialogSinkAction",
            function(a1, a2) -- Line: 166
                return Enum.ContextActionResult.Sink
            end,
            false,
            ButtonB,
            ButtonY,
            ButtonX
        )
    end

    function v1.didBlur() -- Line: 170; upvalues: ContextActionService (upval), GuiService (upval)
        ContextActionService:UnbindCoreAction("ReporSentDialogSinkAction")
        GuiService:RemoveSelectionGroup("ReportSentDialogGroup")
    end

    return createElement(FocusHandler, v1)
end

function v1:renderBlockFrame()
    -- Line: 177
    -- upvalues: withLocalization (val), Roact (val), Divider (val), BlockPlayerItem (val), Assets (val)
    if not self:isReportingPlayer() then
        return nil
    end

    return withLocalization({
        mutePlayerText = "CoreScripts.InGameMenu.Report.Mute",
        mutePlayerDescription = "CoreScripts.InGameMenu.Report.MuteDescription",
        blockPlayerText = "CoreScripts.InGameMenu.Report.Block",
        blockPlayerDescription = "CoreScripts.InGameMenu.Report.BlockDescription",
    })(function(a1)
        -- Line: 186
        -- upvalues: Roact (upval), Divider (upval), self (val), BlockPlayerItem (upval), Assets (upval)
        return Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, 0, 1, 0)},
            {
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                Divider = Roact.createElement(
                    Divider,
                    {LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 1)}
                ),
                MutePlayerItem = if not self:isVoiceReport() then
                    nil
                else
                    Roact.createElement(
                        BlockPlayerItem,
                        {
                            layoutOrder = 2,
                            size = UDim2.new(1, 0, 0, 72),
                            text = a1.mutePlayerText,
                            description = a1.mutePlayerDescription,
                            icon = Assets.Images.MuteIcon.Image,
                            iconSize = Assets.Images.MuteIcon.Size,
                            isDisabled = self.state.isBlockCheckBoxSelected,
                            isCheckBoxSelected = self.state.isMuteCheckBoxSelected,
                            onCheckBoxActivated = self.onMuteCheckBoxActivated,
                        }
                    ),
                BlockPlayerItem = Roact.createElement(
                    BlockPlayerItem,
                    {
                        layoutOrder = 3,
                        size = UDim2.new(1, 0, 0, 72),
                        text = a1.blockPlayerText,
                        description = a1.blockPlayerDescription,
                        icon = Assets.Images.BlockIcon.Image,
                        iconSize = Assets.Images.BlockIcon.Size,
                        isCheckBoxSelected = self.state.isBlockCheckBoxSelected,
                        onCheckBoxActivated = self.onBlockCheckBoxActivated,
                    }
                ),
            }
        )
    end)
end

function v1.renderContents(a1)
    -- Line: 228
    -- upvalues: withStyle (val), withLocalization (val), Roact (val), ThemedTextLabel (val)
    return withStyle(function(a1_2)
        -- Line: 229
        -- upvalues: withLocalization (upval), a1 (val), Roact (upval), ThemedTextLabel (upval)
        return withLocalization({
            bodyText = "CoreScripts.InGameMenu.Report.ThanksForReportDescription",
            otherStepsText = {
                "CoreScripts.InGameMenu.Report.OtherStepsTitle",
                RBX_NAME = a1.props.targetPlayer.Name,
            },
        })(function(a1_2) -- Line: 236; upvalues: Roact (upval), ThemedTextLabel (upval), a1 (upval)
            return Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                {
                    Layout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    BodyFrame = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            Size = UDim2.new(1, 0, 0, 0),
                        },
                        {
                            Layout = Roact.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Vertical,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    Padding = UDim.new(0, 12),
                                }
                            ),
                            Padding = Roact.createElement(
                                "UIPadding",
                                {
                                    PaddingTop = UDim.new(0, 12),
                                    PaddingBottom = UDim.new(0, 12),
                                    PaddingLeft = UDim.new(0, 24),
                                    PaddingRight = UDim.new(0, 24),
                                }
                            ),
                            BodyText = Roact.createElement(
                                ThemedTextLabel,
                                {
                                    LayoutOrder = 1,
                                    themeKey = "TextEmphasis",
                                    TextWrapped = true,
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                    Size = UDim2.new(1, 0, 0, 0),
                                    Text = a1_2.bodyText,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                }
                            ),
                            OtherStepsText = Roact.createElement(
                                ThemedTextLabel,
                                {
                                    LayoutOrder = 2,
                                    fontKey = "Footer",
                                    themeKey = "TextDefault",
                                    TextWrapped = true,
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                    Position = UDim2.new(0, 0, 0, 12),
                                    Size = UDim2.new(1, 0, 0, 0),
                                    Text = a1_2.otherStepsText,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                }
                            ),
                        }
                    ),
                    BlockFrame = a1:renderBlockFrame(),
                }
            )
        end)
    end)
end

function v1.render(a1)
    -- Line: 291
    -- upvalues: withLocalization (val), Roact (val), ModalDialog (val), Button (val), ButtonType (val)
    if not a1:isReportingPlayer() then
        return nil
    end

    return withLocalization({
        titleText = "CoreScripts.InGameMenu.Report.ThanksForReport",
        toastDefaultTitle = "CoreScripts.InGameMenu.Report.Confirmation.ThanksForReport",
        toastDefaultDescription = "CoreScripts.InGameMenu.Report.Confirmation.ThanksForReportDescription",
        toastMutedTitle = "CoreScripts.InGameMenu.Report.Confirmation.Muted",
        toastMutedAndBlockedTitle = "CoreScripts.InGameMenu.Report.Confirmation.MutedAndBlocked",
        toastBlockedTitle = "CoreScripts.InGameMenu.Report.Confirmation.Blocked",
        dismissText = if not a1:doesRequireConfirmation() then
            "CoreScripts.InGameMenu.Report.Done"
        else
            "CoreScripts.InGameMenu.Report.Confirm",
        toastMutedDescription = {
            "CoreScripts.InGameMenu.Report.Confirmation.MutedDescriptionWithUser",
            RBX_NAME = a1.props.targetPlayer.Name,
        },
        toastMutedAndBlockedDescription = {
            "CoreScripts.InGameMenu.Report.Confirmation.MutedAndBlockedDescriptionWithUser",
            RBX_NAME = a1.props.targetPlayer.Name,
        },
        toastBlockedDescription = {
            "CoreScripts.InGameMenu.Report.Confirmation.MutedAndBlockedDescriptionWithUser",
            RBX_NAME = a1.props.targetPlayer.Name,
        },
    })(function(a1_2)
        -- Line: 317
        -- upvalues: Roact (upval), ModalDialog (upval), a1 (val), Button (upval), ButtonType (upval)
        local createFragment = Roact.createFragment
        local v1 = {}
        local createElement = Roact.createElement
        local v2 = ModalDialog
        local v3 = {
            visible = a1.props.isReportSentOpen,
            screenSize = a1.props.screenSize,
            titleText = a1_2.titleText,
            contents = a1:renderContents(),
        }
        local createElement_2 = Roact.createElement
        local v4 = Button
        local v5 = {
            buttonType = ButtonType.PrimarySystem,
            size = UDim2.new(1, 0, 1, 0),
            onActivated = function() -- Line: 327; upvalues: a1 (upval), a1_2 (val)
                return a1.onConfirm(a1_2)
            end,
            text = a1_2.dismissText,
        }
        v5[Roact.Ref] = a1.buttonRef
        v3.actionButtons = createElement_2(v4, v5)
        v3.onDismiss = a1.onCancel
        v1.ModalDialog = createElement(v2, v3)
        v1.FocusHandler = a1:renderFocusHandler()

        return createFragment(v1)
    end)
end

function v1.didUpdate(a1, a2, a3) -- Line: 340
    if not a2.isReportSentOpen and a1.props.isReportSentOpen and a1:isVoiceReport() then
        local v1 = isPlayerUserIdMuted(a1.props.targetPlayer.UserId)
        a1:setState({wasPlayerMutedWhenDialogOpened = v1, isMuteCheckBoxSelected = v1})
    end
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 350; upvalues: Constants (val)
        return {
            isReportSentOpen = a1.report.currentPage == Constants.Page.ReportSent,
            reportType = a1.report.reportType,
            targetPlayer = a1.report.targetPlayer,
            screenSize = a1.displayOptions.screenSize,
            reportCategory = a1.report.reportCategory,
        }
    end,
    function(a1) -- Line: 359; upvalues: EndReportFlow (val), BlockPlayer (val), ShowToast (val)
        return {
            closeDialog = function() -- Line: 361; upvalues: a1 (val), EndReportFlow (upval)
                a1(EndReportFlow())
            end,
            blockPlayer = function(a1_2, a2, a3) -- Line: 364; upvalues: a1 (val), BlockPlayer (upval)
                a1(BlockPlayer(a1_2, a2, a3))
            end,
            showToast = function(a1_2, a2) -- Line: 367; upvalues: a1 (val), ShowToast (upval)
                a1(ShowToast(a1_2, a2))
            end,
        }
    end
)(v1)