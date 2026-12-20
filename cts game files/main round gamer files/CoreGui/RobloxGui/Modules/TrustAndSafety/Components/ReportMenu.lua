-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Components.ReportMenu
-- Decompile time: 26.65 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local t = require(CorePackages.Packages.t)
local Parent = script.Parent.Parent
local Dependencies = require(Parent.Dependencies)
local BarOnTopScrollingFrame = require(Dependencies.BarOnTopScrollingFrame)
local Divider = require(Dependencies.Divider)
local PlayerCell = require(Dependencies.PlayerCell)
local PlayerSearchPredicate = require(Dependencies.PlayerSearchPredicate)
local SearchBar = require(Dependencies.SearchBar)

require(Dependencies.ThemedTextLabel)

local withLocalization = require(Dependencies.withLocalization)
local NavigateBack = require(Parent.Actions.NavigateBack)
local EndReportFlow = require(Parent.Actions.EndReportFlow)
local SelectReportListing = require(Parent.Actions.SelectReportListing)

require(Parent.Resources.Assets)

local Constants = require(Parent.Resources.Constants)
local ModalDialog = require(Parent.Components.ModalDialog)
local GameCell = require(Parent.Components.GameCell)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local SessionUtility = require(Parent.Utility.SessionUtility)
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local VoiceIndicatorFunc = require(RobloxGui.Modules.VoiceChat.Components.VoiceIndicatorFunc)
local VoiceStateContext = require(RobloxGui.Modules.VoiceChat.VoiceStateContext)
local Constants_2 = require(RobloxGui.Modules.VoiceChat.Constants)
local React = require(CorePackages.Packages.React)
local Colors = UIBlox.App.Style.Colors
local HeaderBar = UIBlox.App.Bar.HeaderBar
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Provider = UIBlox.Core.Style.Provider
local Images = UIBlox.App.ImageSet.Images
local withStyle = UIBlox.Core.Style.withStyle
local isPlayerVerified = require(CorePackages.Workspace.Packages.UserLib).Utils.isPlayerVerified
local makeBackButton = require(CorePackages.Workspace.Packages.AppHeaderBar).makeBackButton
local u163 = {}
u163.BackgroundDefault = {Transparency = 1, Color = Colors.Flint}
local v1 = Roact.PureComponent:extend("ReportMenu")

local function u171(a1)
    -- Line: 63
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

v1.validateProps = t.strictInterface({
    isReportMenuOpen = t.boolean,
    screenSize = t.Vector2,
    closeDialog = t.callback,
    openReportDialog = t.callback,
    canNavigateBack = t.boolean,
    reportCategory = t.optional(t.string),
    navigateBack = t.optional(t.callback),
})

function v1.init(a1) -- Line: 81; upvalues: Roact (val), default (val)
    a1.scrollingFrameRef = Roact.createRef()
    a1.state = {isFilterMode = false}

    function a1.onSearch() -- Line: 89; upvalues: a1 (val)
        a1:setState({isFilterMode = true, filterText = ""})
    end

    function a1.onTextChanged(a1_2) -- Line: 96; upvalues: a1 (val)
        a1:setState({filterText = a1_2})
    end

    function a1.onCancel() -- Line: 102; upvalues: a1 (val), Roact (upval)
        a1:setState({isFilterMode = false, filterText = Roact.None})
    end

    function a1.scrollToTop() -- Line: 109; upvalues: a1 (val)
        local v1 = a1.scrollingFrameRef:getValue()

        if v1 then
            v1:scrollToTop()
        end
    end

    function a1.navigateBack() -- Line: 116; upvalues: a1 (val)
        a1.props.navigateBack(a1.state.filterText ~= nil)
    end

    function a1.closeDialog() -- Line: 120; upvalues: a1 (val)
        a1.props.closeDialog(a1.state.filterText ~= nil)
    end

    a1.layoutBindings = {}

    function a1.getLayoutBinding(a1_2, a2) -- Line: 125; upvalues: a1 (val), Roact (upval)
        local v1 = a1.layoutBindings[a1_2]

        if not v1 then
            local v2, v3 = Roact.createBinding(a2)
            v1 = {valueBinding = v2, setValue = v3, value = a2}
            a1.layoutBindings[a1_2] = v1
        end

        if v1.value ~= a2 then
            v1.value = a2
            v1.setValue(a2)
        end

        return v1.valueBinding
    end

    function a1.playerIsVoiceActive(a1) -- Line: 145; upvalues: default (upval); types: a1: number
        return default.participants[tostring(a1)] ~= nil
    end

    a1.sortedUserIds = {}
end

local function sortPlayers(a1, a2) -- Line: 152
    return (a1.DisplayName:lower()) < a2.DisplayName:lower()
end

function v1:getPlayerList()
    -- Line: 156
    -- upvalues: Cryo (val), Players (val), sortPlayers (val), PlayerSearchPredicate (val)
    local v1 = {}

    for i, v in ipairs((Cryo.List.sort(Players:GetPlayers(), sortPlayers))) do
        if v ~= Players.LocalPlayer then
            if not self.state.isFilterMode
                or PlayerSearchPredicate(self.state.filterText, v.Name, v.DisplayName) then
                table.insert(v1, v)
            end
        end
    end

    return (Cryo.List.sort(
        v1,
        function(a1, a2) -- Line: 172
            return (a1.DisplayName:lower()) < a2.DisplayName:lower()
        end
    ))
end

local u189 = {
    [Constants.Category.Voice] = "CoreScripts.InGameMenu.Report.Title.VoiceChat",
    [Constants.Category.Text] = "CoreScripts.InGameMenu.Report.Title.TextChat",
    [Constants.Category.Other] = "CoreScripts.InGameMenu.Report.Title.Other",
}

function v1:categoryTitle() -- Line: 184; upvalues: u189 (val)
    return u189[self.props.reportCategory] or "CoreScripts.InGameMenu.Report.MenuTitle"
end

function v1:renderHeaderBar()
    -- Line: 188
    -- upvalues: makeBackButton (val), Roact (val), IconButton (val), IconSize (val), Images (val)
    -- upvalues: withLocalization (val), HeaderBar (val), SearchBar (val)
    local u8 = if not self.props.canNavigateBack then
        function()
            -- Line: 193
            -- upvalues: Roact (upval), IconButton (upval), IconSize (upval), Images (upval), self (val)
            return Roact.createElement(
                IconButton,
                {
                    iconSize = IconSize.Medium,
                    icon = Images["icons/navigation/close"],
                    onActivated = self.closeDialog,
                }
            )
        end
    else
        makeBackButton(self.navigateBack)

    if not self.state.isFilterMode then
        return (withLocalization({titleText = self:categoryTitle()})(function(a1)
            -- Line: 205
            -- upvalues: Roact (upval), HeaderBar (upval), u8 (ref), IconButton (upval), IconSize (upval)
            -- upvalues: Images (upval), self (val)
            return Roact.createElement(
                HeaderBar,
                {
                    backgroundTransparency = 1,
                    barHeight = 48,
                    renderLeft = u8,
                    renderRight = function()
                        -- Line: 210
                        -- upvalues: Roact (upval), IconButton (upval), IconSize (upval), Images (upval), self (upval)
                        return Roact.createElement(
                            IconButton,
                            {
                                iconSize = IconSize.Medium,
                                icon = Images["icons/common/search"],
                                onActivated = self.onSearch,
                            }
                        )
                    end,
                    onHeaderActivated = self.scrollToTop,
                    title = a1.titleText,
                }
            )
        end))
    end

    return (Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(24, 6),
            Size = UDim2.new(1, -48, 1, -12),
        },
        {
            Roact.createElement(
                SearchBar,
                {
                    autoCaptureFocus = true,
                    size = UDim2.fromScale(1, 1),
                    text = self.state.filterText,
                    onTextChanged = self.onTextChanged,
                    onCancelled = self.onCancel,
                }
            ),
        }
    ))
end

function v1:renderContents()
    -- Line: 238
    -- upvalues: Constants (val), Roact (val), GameCell (val), default (val), Divider (val), PlayerCell (val)
    -- upvalues: isPlayerVerified (val), u171 (val), Constants_2 (val), withStyle (val), Cryo (val), u163 (val)
    -- upvalues: Provider (val), BarOnTopScrollingFrame (val)
    local createElement_5, v1, v2, v3, v4, v5, v6
    local props = self.props
    local v7 = self.props.reportCategory == Constants.Category.Voice
    local v8 = 0
    local u203 = {}
    u203.ListLayout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )

    if not self.state.isFilterMode
        and self.props.reportCategory == Constants.Category.None then
        u203.GameCell = Roact.createElement(
            GameCell,
            {
                gameId = game.GameId,
                layoutOrder = self.getLayoutBinding("GameCell", v8),
                onActivated = function() -- Line: 255; upvalues: props (val), Constants (upval)
                    props.openReportDialog(Constants.ReportType.Place, nil)
                end,
            }
        )
    end

    v8 = v8 + 1
    local u214 = 72
    local v9 = self:getPlayerList()
    local v10 = {}

    if v7 then
        v10 = default:getRecentUsersInteractionData()
    end

    self.sortedUserIds = {}

    for k, v in pairs(v9) do
        v1 = tostring(v.UserId)

        if not v7 or v10[tostring(v.UserId)] then
            table.insert(self.sortedUserIds, v.UserId)

            v2 = 0

            if v7 then
                v2 = v2 + 1
            end

            if self.props.isReportMenuOpen then
                v2 = v2 + 2
            end

            v3 = "Divider" .. v1
            u203[v3] = (Roact.createElement(
                Divider,
                {
                    LayoutOrder = self.getLayoutBinding("Divider" .. v1, v8),
                    Size = UDim2.new(1, 0, 0, 1),
                }
            ))
            v8 = v8 + 1
            v3 = "PlayerCell" .. v1
            createElement_5 = Roact.createElement
            v4 = {
                isOnline = true,
                isSelected = false,
                userId = v.UserId,
                username = v.Name,
                displayName = v.DisplayName,
                hasVerifiedBadge = isPlayerVerified(v),
            }
            v4.LayoutOrder = self.getLayoutBinding("PlayerCell" .. v1, v8)

            function v4.onActivated() -- Line: 300; upvalues: props (val), Constants (upval), v (val)
                props.openReportDialog(Constants.ReportType.Player, v)
            end

            v4.memoKey = v2
            v5 = {}
            v6 = v7
                and self.props.isReportMenuOpen
                    and Roact.createElement(
                        u171,
                        {
                            hideOnError = true,
                            iconStyle = "SpeakerLight",
                            userId = tostring(v.UserId),
                            size = UDim2.fromOffset(36, 36),
                            onClicked = function() -- Line: 312; upvalues: default (upval), v (val), Constants_2 (upval)
                                default:ToggleMutePlayer(v.UserId, Constants_2.VOICE_CONTEXT_TYPE.REPORT_MENU)
                            end,
                        }
                    )
                or nil
            v5.VoiceIndicator = v6
            u203[v3] = (createElement_5(PlayerCell, v4, v5))
            v8 = v8 + 1
            u214 = u214 + 73
        end
    end

    u203.DividerEnd = Roact.createElement(
        Divider,
        {
            LayoutOrder = self.getLayoutBinding("DividerEnd", v8),
            Size = UDim2.new(1, 0, 0, 1),
        }
    )
    v8 = v8 + 1

    return (withStyle(function(a1)
        -- Line: 332
        -- upvalues: Cryo (upval), u163 (upval), Roact (upval), Provider (upval), BarOnTopScrollingFrame (upval)
        -- upvalues: u214 (ref), self (val), u203 (val)
        return Roact.createElement(
            Provider,
            {
                style = Cryo.Dictionary.join(
                    a1,
                    {Theme = Cryo.Dictionary.join(a1.Theme, u163)}
                ),
            },
            {
                Roact.createElement(
                    BarOnTopScrollingFrame,
                    {
                        Size = UDim2.fromScale(1, 1),
                        CanvasSize = UDim2.new(1, 0, 0, u214),
                        scrollingFrameRef = self.scrollingFrameRef,
                    },
                    u203
                ),
            }
        )
    end))
end

function v1.render(a1) -- Line: 349; upvalues: Roact (val), ModalDialog (val)
    return Roact.createFragment({
        ModalDialog = Roact.createElement(
            ModalDialog,
            {
                visible = a1.props.isReportMenuOpen,
                screenSize = a1.props.screenSize,
                headerBar = a1:renderHeaderBar(),
                showCloseButton = not (a1.props.reportCategory ~= nil),
                contents = a1:renderContents(),
                onDismiss = a1.closeDialog,
            }
        ),
    })
end

function v1.didUpdate(a1, a2) -- Line: 365; upvalues: Roact (val)
    if a2.isReportMenuOpen and not a1.props.isReportMenuOpen then
        a1:setState({isFilterMode = false, filterText = Roact.None})

        local v1 = a1.scrollingFrameRef:getValue()

        if v1 and 0 < v1.CanvasPosition.Y then
            v1.CanvasPosition = Vector2.new(0, 0)
        end
    end
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 379; upvalues: Constants (val)
        return {
            isReportMenuOpen = a1.report.currentPage == Constants.Page.Listing,
            screenSize = a1.displayOptions.screenSize,
            reportCategory = a1.report.reportCategory,
            canNavigateBack = #a1.report.history > 1,
        }
    end,
    function(a1)
        -- Line: 387
        -- upvalues: NavigateBack (val), SendAnalytics (val), Constants (val), EndReportFlow (val), SessionUtility (val)
        -- upvalues: SelectReportListing (val)
        return {
            navigateBack = function(a1_2)
                -- Line: 389
                -- upvalues: a1 (val), NavigateBack (upval), SendAnalytics (upval), Constants (upval)
                a1(NavigateBack())

                SendAnalytics(
                    Constants.Page.Listing,
                    Constants.Analytics.ReportFlowBack,
                    {source = Constants.Page.Listing, filterTextChanged = a1_2}
                )
            end,
            closeDialog = function(a1_2)
                -- Line: 396
                -- upvalues: a1 (val), EndReportFlow (upval), SendAnalytics (upval), Constants (upval)
                -- upvalues: SessionUtility (upval)
                a1(EndReportFlow())

                SendAnalytics(
                    Constants.Page.Listing,
                    Constants.Analytics.ReportFlowAbandoned,
                    {source = Constants.Page.Listing, filterTextChanged = a1_2}
                )

                SessionUtility.endAbuseReportSession()
            end,
            openReportDialog = function(a1_2, a2, a3)
                -- Line: 404
                -- upvalues: a1 (val), SelectReportListing (upval), SendAnalytics (upval), Constants (upval)
                a1(SelectReportListing(a1_2, a2, a3))

                SendAnalytics(
                    Constants.Page.Listing,
                    Constants.Analytics.ReportFlowAdvance,
                    {source = Constants.Page.Listing, reportType = a1_2}
                )
            end,
        }
    end
)(v1)