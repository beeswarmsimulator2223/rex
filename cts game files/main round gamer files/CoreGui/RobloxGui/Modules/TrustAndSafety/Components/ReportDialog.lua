-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Components.ReportDialog
-- Decompile time: 24.23 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Parent = script.Parent.Parent
local Dependencies = require(Parent.Dependencies)
local GameIcon = require(Dependencies.GameIcon)
local PlayerCell = require(Dependencies.PlayerCell)
local ThemedTextLabel = require(Dependencies.ThemedTextLabel)
local withLocalization = require(Dependencies.withLocalization)
local playerInterface = require(Dependencies.playerInterface)
local NavigateBack = require(Parent.Actions.NavigateBack)
local EndReportFlow = require(Parent.Actions.EndReportFlow)
local Constants = require(Parent.Resources.Constants)
local SendReport = require(Parent.Thunks.SendReport)
local TextEntryField = require(Parent.Components.TextEntryField)
local ModalDialog = require(Parent.Components.ModalDialog)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local SessionUtility = require(Parent.Utility.SessionUtility)
local Provider = UIBlox.Core.Style.Provider
local withStyle = UIBlox.Core.Style.withStyle
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Colors = UIBlox.App.Style.Colors
local DropdownMenu = UIBlox.App.Menu.DropdownMenu
local isPlayerVerified = require(CorePackages.Workspace.Packages.UserLib).Utils.isPlayerVerified
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local VoiceIndicatorFunc = require(RobloxGui.Modules.VoiceChat.Components.VoiceIndicatorFunc)
local VoiceStateContext = require(RobloxGui.Modules.VoiceChat.VoiceStateContext)
local Constants_2 = require(RobloxGui.Modules.VoiceChat.Constants)
local React = require(CorePackages.Packages.React)

local function u139(a1)
    -- Line: 45
    -- upvalues: React (val), VoiceStateContext (val), VoiceIndicatorFunc (val), Cryo (val)
    if not React.useContext(VoiceStateContext.Context).voiceEnabled then
        return nil
    end

    return React.createElement(
        VoiceIndicatorFunc,
        Cryo.Dictionary.join(
            a1,
            {}
        )
    )
end

local DsaIllegalContentReporting = require(CorePackages.Workspace.Packages.DsaIllegalContentReporting)
local isShowUKOSAIllegalContentReportingLink = DsaIllegalContentReporting.isShowUKOSAIllegalContentReportingLink
local OSAReportLink = DsaIllegalContentReporting.OSAReportLink
local u147 = {
    "Swearing",
    "Inappropriate Username",
    "Bullying",
    "Scamming",
    "Dating",
    "Cheating/Exploiting",
    "Personal Question",
    "Offsite Links",
}
local u156 = {}
u156.BackgroundDefault = {Transparency = 1, Color = Colors.Flint}
u156.BackgroundOnHover = {Transparency = 1, Color = Colors.Flint}
u156.BackgroundOnPress = {Transparency = 1, Color = Colors.Flint}
local v1 = Roact.PureComponent:extend("ReportDialog")
v1.validateProps = t.strictInterface({
    isReportDialogOpen = t.boolean,
    reportType = t.optional(t.valueOf(Constants.ReportType)),
    targetPlayer = t.optional(playerInterface),
    placeName = t.string,
    screenSize = t.Vector2,
    navigateBack = t.optional(t.callback),
    canNavigateBack = t.optional(t.boolean),
    sendReport = t.callback,
    closeDialog = t.optional(t.callback),
    reportCategory = t.optional(t.string),
})

function v1.init(a1) -- Line: 104
    a1.state = {descriptionText = ""}

    function a1.onReasonChanged(a1_2) -- Line: 110; upvalues: a1 (val)
        a1:setState({reasonText = a1_2})
    end

    function a1.onTextChanged(a1_2) -- Line: 116; upvalues: a1 (val)
        a1:setState({descriptionText = a1_2})
    end

    function a1.onReport(a1_2, a2) -- Line: 122; upvalues: a1 (val)
        a1.props.sendReport(a1.props.reportType, a1.props.targetPlayer, a1:getReason(), a1.state.descriptionText, a1.props.reportCategory, a1_2, a2)
    end

    function a1.navigateBack() -- Line: 135; upvalues: a1 (val)
        a1.props.navigateBack(a1.state.reasonText, a1.state.descriptionText ~= "")
    end

    function a1.onCancel() -- Line: 139; upvalues: a1 (val)
        a1.props.closeDialog(a1.state.reasonText, a1.state.descriptionText ~= "")
    end
end

function v1:getReason() -- Line: 144; upvalues: Constants (val)
    if self.props.reportType == Constants.ReportType.Player then
        return self.state.reasonText
    end

    if self.props.reportType == Constants.ReportType.Place then
        return "Inappropriate Content"
    end

    return nil
end

function v1:canReport() -- Line: 154
    local v1 = self:getReason() ~= nil
    local v2 = utf8.len(utf8.nfcnormalize(self.state.descriptionText))
    local v3 = false

    if v2 >= 0 then
        v3 = v2 <= 160
    end

    return v1 and v3
end

function v1.renderUKOSALink(a1)
    -- Line: 161
    -- upvalues: isShowUKOSAIllegalContentReportingLink (val), Roact (val), OSAReportLink (val)
    if not isShowUKOSAIllegalContentReportingLink() then
        return nil
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 99,
            Size = UDim2.new(1, 0, 0, 40),
            Position = UDim2.new(0, 0, 1, -45),
        },
        {OSALink = Roact.createElement(OSAReportLink)}
    )
end

function v1:renderPlayerInfo()
    -- Line: 176
    -- upvalues: Constants (val), withStyle (val), Cryo (val), u156 (val), Roact (val), Provider (val), PlayerCell (val)
    -- upvalues: isPlayerVerified (val), u139 (val), default (val), Constants_2 (val)
    local u7 = self.props.reportCategory == Constants.Category.Voice
    return withStyle(function(a1)
        -- Line: 179
        -- upvalues: Cryo (upval), u156 (upval), u7 (val), self (val), Roact (upval), Provider (upval)
        -- upvalues: PlayerCell (upval), isPlayerVerified (upval), u139 (upval), default (upval), Constants_2 (upval)
        local v1 = Cryo.Dictionary.join(a1.Theme, u156)
        local v2 = Cryo.Dictionary.join(
            a1,
            {Theme = v1}
        )
        local v3 = 0

        if u7 and self.props.isReportDialogOpen then
            v3 = v3 + 1
        end

        local createElement = Roact.createElement
        local v4 = Provider
        local v5 = {}
        local createElement_2 = Roact.createElement
        local v6 = {
            isOnline = true,
            isSelected = false,
            LayoutOrder = 1,
            userId = self.props.targetPlayer.UserId,
            username = self.props.targetPlayer.Name,
            displayName = self.props.targetPlayer.DisplayName,
            hasVerifiedBadge = isPlayerVerified(self.props.targetPlayer),
        }
        v6.key = tostring(self.props.targetPlayer.UserId)
        v6.memoKey = v3
        local v7 = {}
        local v8 = u7
            and self.props.isReportDialogOpen
                and Roact.createElement(
                    u139,
                    {
                        hideOnError = true,
                        iconStyle = "SpeakerLight",
                        userId = tostring(self.props.targetPlayer.UserId),
                        size = UDim2.fromOffset(36, 36),
                        onClicked = function() -- Line: 210; upvalues: default (upval), self (upval), Constants_2 (upval)
                            default:ToggleMutePlayer(self.props.targetPlayer.UserId, Constants_2.VOICE_CONTEXT_TYPE.REPORT_MENU)
                        end,
                    }
                )
            or nil
        v7.VoiceIndicator = v8
        v5[1] = createElement_2(PlayerCell, v6, v7)

        return createElement(
            v4,
            {style = v2},
            v5
        )
    end)
end

function v1:renderDropDownMenu()
    -- Line: 223
    -- upvalues: isShowUKOSAIllegalContentReportingLink (val), Roact (val), withLocalization (val), u147 (val)
    -- upvalues: DropdownMenu (val)
    local v1 = if not isShowUKOSAIllegalContentReportingLink() then 72 else 64

    if not self.props.isReportDialogOpen then
        return nil
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ZIndex = 10,
            Position = UDim2.fromOffset(0, v1),
            Size = UDim2.new(1, 0, 0, 48),
        },
        {
            DropDown = withLocalization({
                menu1 = "CoreScripts.InGameMenu.Report.AbuseSwearing",
                menu2 = "CoreScripts.InGameMenu.Report.AbuseUsername",
                menu3 = "CoreScripts.InGameMenu.Report.AbuseBullying",
                menu4 = "CoreScripts.InGameMenu.Report.AbuseScamming",
                menu5 = "CoreScripts.InGameMenu.Report.AbuseDating",
                menu6 = "CoreScripts.InGameMenu.Report.AbuseExploiting",
                menu7 = "CoreScripts.InGameMenu.Report.AbusePersonalQuestion",
                menu8 = "CoreScripts.InGameMenu.Report.AbuseOffsiteLink",
                placeHolderText = "CoreScripts.InGameMenu.Report.AbuseTypePlaceHolder",
            })(function(a1) -- Line: 245; upvalues: u147 (upval), self (val), Roact (upval), DropdownMenu (upval)
                local v1
                local v2 = {}
                local u2 = {}

                for i, v in ipairs(u147) do
                    v1 = a1["menu" .. tostring(i)]
                    table.insert(
                        v2,
                        {text = v1}
                    )

                    u2[v1] = v
                end

                return Roact.createElement(
                    DropdownMenu,
                    {
                        showDropShadow = true,
                        fixedListHeight = 171,
                        placeholder = a1.placeHolderText,
                        onChange = function(a1) -- Line: 256; upvalues: u2 (val), self (upval)
                            local v1 = u2[a1]
                            self.onReasonChanged(v1)
                        end,
                        height = UDim.new(0, 48),
                        screenSize = self.props.screenSize,
                        cellDatas = v2,
                    }
                )
            end),
        }
    )
end

function v1.renderPlayerContents(a1)
    -- Line: 275
    -- upvalues: withLocalization (val), isShowUKOSAIllegalContentReportingLink (val), Roact (val), TextEntryField (val)
    return withLocalization({placeHolderText = "CoreScripts.InGameMenu.Report.AbuseDetailsPlaceHolder"})(function(a1_2)
        -- Line: 278
        -- upvalues: isShowUKOSAIllegalContentReportingLink (upval), Roact (upval), a1 (val), TextEntryField (upval)
        return Roact.createFragment({
            PlayerInfo = a1:renderPlayerInfo(),
            DropDownMenu = a1:renderDropDownMenu(),
            TextField = Roact.createElement(
                TextEntryField,
                {
                    maxTextLength = 160,
                    autoFocusOnEnabled = false,
                    enabled = a1.props.isReportDialogOpen,
                    text = a1.state.descriptionText,
                    textChanged = a1.onTextChanged,
                    PlaceholderText = a1_2.placeHolderText,
                    Position = UDim2.fromOffset(0, if not isShowUKOSAIllegalContentReportingLink() then 132 else 118),
                    Size = UDim2.new(1, 0, 1, if not isShowUKOSAIllegalContentReportingLink() then -132 else -150),
                }
            ),
            OSALinkFrame = a1:renderUKOSALink(),
        })
    end)
end

function v1:renderPlaceContents()
    -- Line: 299
    -- upvalues: withLocalization (val), isShowUKOSAIllegalContentReportingLink (val), Roact (val), GameIcon (val)
    -- upvalues: ThemedTextLabel (val), TextEntryField (val)
    return withLocalization({
        placeHolderText = "CoreScripts.InGameMenu.Report.AbuseDetailsPlaceHolder",
        labelText = {"CoreScripts.InGameMenu.Report.ReportingGame", RBX_NAME = self.props.placeName},
    })(function(a1)
        -- Line: 306
        -- upvalues: isShowUKOSAIllegalContentReportingLink (upval), Roact (upval), GameIcon (upval)
        -- upvalues: ThemedTextLabel (upval), TextEntryField (upval), self (val)
        return Roact.createFragment({
            PlaceInfo = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Position = UDim2.fromOffset(0, if not isShowUKOSAIllegalContentReportingLink() then 24 else 12),
                    Size = UDim2.new(1, 0, 0, 64),
                },
                {
                    GameIcon = Roact.createElement(
                        GameIcon,
                        {
                            iconSize = 64,
                            gameId = game.GameId,
                            cornerRadius = UDim.new(0, 8),
                        }
                    ),
                    Label = Roact.createElement(
                        ThemedTextLabel,
                        {
                            fontKey = "Body",
                            themeKey = "TextDefault",
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            AnchorPoint = Vector2.new(0, 0.5),
                            Position = UDim2.new(0, 76, 0.5, 0),
                            Size = UDim2.new(1, -76, 0, 40),
                            Text = a1.labelText,
                            TextXAlignment = Enum.TextXAlignment.Left,
                        }
                    ),
                }
            ),
            TextField = Roact.createElement(
                TextEntryField,
                {
                    maxTextLength = 160,
                    autoFocusOnEnabled = false,
                    enabled = self.props.isReportDialogOpen,
                    text = self.state.descriptionText,
                    textChanged = self.onTextChanged,
                    PlaceholderText = a1.placeHolderText,
                    Position = UDim2.fromOffset(0, if not isShowUKOSAIllegalContentReportingLink() then 112 else 90),
                    Size = UDim2.new(1, 0, 1, if not isShowUKOSAIllegalContentReportingLink() then -112 else -135),
                }
            ),
            OSALinkFrame = self:renderUKOSALink(),
        })
    end)
end

function v1:renderContents() -- Line: 348; upvalues: Constants (val)
    if self.props.reportType == Constants.ReportType.Player then
        return self:renderPlayerContents()
    end

    if self.props.reportType == Constants.ReportType.Place then
        return self:renderPlaceContents()
    end

    return nil
end

local u204 = {
    [Constants.Category.Voice] = "CoreScripts.InGameMenu.Report.Title.VoiceChat",
    [Constants.Category.Text] = "CoreScripts.InGameMenu.Report.Title.TextChat",
    [Constants.Category.Other] = "CoreScripts.InGameMenu.Report.Title.Other",
    [Constants.Category.Experience] = "CoreScripts.InGameMenu.Report.Title.Experience",
}

function v1:categoryTitle() -- Line: 365; upvalues: Constants (val), u204 (val)
    if self.props.reportType == Constants.ReportType.Place then
        return u204[Constants.Category.Experience]
    end

    return u204[self.props.reportCategory] or "CoreScripts.InGameMenu.Report.ReportTitle"
end

function v1.render(a1)
    -- Line: 372
    -- upvalues: withLocalization (val), Roact (val), ModalDialog (val), ButtonStack (val), ButtonType (val)
    return withLocalization({
        cancelText = "CoreScripts.InGameMenu.Cancel",
        reportText = "CoreScripts.InGameMenu.Report.SendReport",
        toastDefaultTitle = "CoreScripts.InGameMenu.Report.Confirmation.ThanksForReport",
        toastDefaultDescription = "CoreScripts.InGameMenu.Report.Confirmation.ThanksForReportDescription",
        titleText = a1:categoryTitle(),
    })(function(a1_2)
        -- Line: 379
        -- upvalues: Roact (upval), ModalDialog (upval), a1 (val), ButtonStack (upval), ButtonType (upval)
        return Roact.createElement(
            ModalDialog,
            {
                visible = a1.props.isReportDialogOpen,
                screenSize = a1.props.screenSize,
                titleText = a1_2.titleText,
                contents = Roact.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
                    {
                        Padding = Roact.createElement(
                            "UIPadding",
                            {
                                PaddingLeft = UDim.new(0, 24),
                                PaddingRight = UDim.new(0, 24),
                            }
                        ),
                        Contents = a1:renderContents(),
                    }
                ),
                actionButtons = Roact.createElement(
                    ButtonStack,
                    {
                        buttonHeight = 48,
                        buttons = {
                            {
                                buttonType = ButtonType.Secondary,
                                props = {onActivated = a1.onCancel, text = a1_2.cancelText},
                            },
                            {
                                buttonType = ButtonType.PrimarySystem,
                                props = {
                                    isDisabled = not a1:canReport(),
                                    onActivated = function() -- Line: 408; upvalues: a1 (upval), a1_2 (val)
                                        return a1.onReport(a1_2.toastDefaultTitle, a1_2.toastDefaultDescription)
                                    end,
                                    text = a1_2.reportText,
                                },
                            },
                        },
                    }
                ),
                onDismiss = a1.onCancel,
                onBackButtonActivated = if not a1.props.canNavigateBack then nil else a1.navigateBack,
            }
        )
    end)
end

function v1.didUpdate(a1, a2) -- Line: 422; upvalues: Roact (val)
    if a2.isReportDialogOpen and not a1.props.isReportDialogOpen then
        a1:setState({descriptionText = "", reasonText = Roact.None})
    end
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 432; upvalues: Constants (val)
        return {
            reportCategory = a1.report.reportCategory,
            isReportDialogOpen = a1.report.currentPage == Constants.Page.ReportForm,
            reportType = a1.report.reportType,
            targetPlayer = a1.report.targetPlayer,
            canNavigateBack = #a1.report.history > 1,
            placeName = a1.placeInfo.name,
            screenSize = a1.displayOptions.screenSize,
        }
    end,
    function(a1)
        -- Line: 442
        -- upvalues: NavigateBack (val), SendAnalytics (val), Constants (val), EndReportFlow (val), SessionUtility (val)
        -- upvalues: SendReport (val)
        return {
            navigateBack = function(a1_2, a2)
                -- Line: 444
                -- upvalues: a1 (val), NavigateBack (upval), SendAnalytics (upval), Constants (upval)
                a1(NavigateBack())

                SendAnalytics(
                    Constants.Page.ReportForm,
                    Constants.Analytics.ReportFlowBack,
                    {
                        source = Constants.Page.ReportForm,
                        reason = a1_2,
                        descriptionTextChanged = a2,
                    }
                )
            end,
            closeDialog = function(a1_2, a2)
                -- Line: 452
                -- upvalues: a1 (val), EndReportFlow (upval), SendAnalytics (upval), Constants (upval)
                -- upvalues: SessionUtility (upval)
                a1(EndReportFlow())

                SendAnalytics(
                    Constants.Page.ReportForm,
                    Constants.Analytics.ReportFlowAbandoned,
                    {
                        source = Constants.Page.ReportForm,
                        reason = a1_2,
                        descriptionTextChanged = a2,
                    }
                )

                SessionUtility.endAbuseReportSession()
            end,
            sendReport = function(a1_2, a2, a3, a4, a5, a6, a7) -- Line: 461; upvalues: a1 (val), SendReport (upval)
                a1(SendReport(a1_2, a2, a3, a4, a5, a6, a7))
            end,
        }
    end
)(v1)