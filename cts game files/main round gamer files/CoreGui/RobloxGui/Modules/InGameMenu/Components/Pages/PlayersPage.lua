-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Pages.PlayersPage
-- Decompile time: 24.39 ms

local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local Cryo = InGameMenuDependencies.Cryo
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local Foundation = require(CorePackages.Packages.Foundation)
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local withCursorMigration = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.withSelectionCursorProvider
else
    Foundation.UNSTABLE.withCursorMigration
local CursorType = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.CursorKind
else
    Foundation.Enums.CursorType
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Images = UIBlox.App.ImageSet.Images
local Parent = script.Parent.Parent.Parent
local withLocalization = require(Parent.Localization.withLocalization)
local Flags = Parent.Flags
local GetFFlagIGMGamepadSelectionHistory = require(Flags.GetFFlagIGMGamepadSelectionHistory)
local FocusHandler = require(script.Parent.Parent.Connection.FocusHandler)
local VoiceIndicator = require(RobloxGui.Modules.VoiceChat.Components.VoiceIndicator)
local Constants = require(RobloxGui.Modules.VoiceChat.Constants)
local PlayerLabelV2 = require(Parent.Components.PlayerLabelV2)
local PlayerContextualMenu = require(Parent.Components.PlayerContextualMenu)
local FFlagLuaMenuPerfImprovements = require(Parent.Flags.FFlagLuaMenuPerfImprovements)
local PageNavigationWatcher = require(Parent.Components.PageNavigationWatcher)
local Divider = require(Parent.Components.Divider)
local BarOnTopScrollingFrame = require(Parent.Components.BarOnTopScrollingFrame)
local Page = require(Parent.Components.Page)
local CloseMenu = require(Parent.Thunks.CloseMenu)
local Assets = require(Parent.Resources.Assets)
local Constants_2 = require(Parent.Resources.Constants)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local UnblockPlayer = require(RobloxGui.Modules.PlayerList.Thunks.UnblockPlayer)
local TrustAndSafety = require(RobloxGui.Modules.TrustAndSafety)
local onBlockButtonActivated = require(RobloxGui.Modules.Settings.onBlockButtonActivated)
local u185 = (require(CorePackages.Workspace.Packages.CoreScriptsInitializer)).CoreLogger:new(script.Name)
local u192 = (settings():GetFVariable("InGameGlobalGuiInset")) + 24
local v1 = Roact.PureComponent:extend("PlayersPage")
v1.validateProps = t.strictInterface({
    isMenuOpen = t.boolean,
    voiceEnabled = t.optional(t.boolean),
    inspectMenuEnabled = t.boolean,
    friends = t.map(t.integer, t.enum(Enum.FriendStatus)),
    closeMenu = t.callback,
    unblockPlayer = t.callback,
    pageTitle = t.string,
    screenSize = t.Vector2,
    currentPage = t.optional(t.string),
    isRespawnDialogOpen = t.optional(t.boolean),
    isReportDialogOpen = t.optional(t.boolean),
    isGamepadLastInput = t.optional(t.boolean),
    isCurrentZoneActive = t.optional(t.boolean),
})

function v1.init(a1)
    -- Line: 96
    -- upvalues: Players (val), GetFFlagIGMGamepadSelectionHistory (val), Roact (val)
    -- upvalues: FFlagLuaMenuPerfImprovements (val)
    a1:setState({
        pageSizeY = 0,
        voiceChatEnabled = false,
        allMuted = false,
        players = Players:GetPlayers(),
        selectedPlayerPosition = Vector2.new(0, 0),
    })

    function a1.setSelectedPlayerRef(a1_2)
        -- Line: 108
        -- upvalues: GetFFlagIGMGamepadSelectionHistory (upval), a1 (val), Roact (upval)
        if GetFFlagIGMGamepadSelectionHistory() then
            a1:setState({selectedPlayerRef = a1_2})
            return
        end

        a1:setState({selectedPlayerRef = a1_2, firstPlayerRef = Roact.None})
    end

    function a1.setFirstPlayerRef(a1_2) -- Line: 121; upvalues: a1 (val)
        a1:setState({firstPlayerRef = a1_2})
    end

    if FFlagLuaMenuPerfImprovements then
        function a1.positionChanged(a1_2) -- Line: 128; upvalues: a1 (val)
            a1:setState({selectedPlayerPosition = a1_2.AbsolutePosition})
        end

        function a1.toggleMoreActions(a1_2) -- Line: 133; upvalues: Players (upval), a1 (val), Roact (upval)
            local PlayerByUserId = Players:GetPlayerByUserId(a1_2)

            if a1.state.selectedPlayer == PlayerByUserId then
                a1:setState({selectedPlayer = Roact.None})
                return
            end

            a1:setState({selectedPlayer = PlayerByUserId})
        end
    end
end

local function sortPlayers(a1, a2) -- Line: 148
    return (a1.Name:lower()) < a2.Name:lower()
end

function v1:renderListEntries(a2)
    -- Line: 152
    -- upvalues: Cryo (val), sortPlayers (val), Roact (val), FFlagLuaMenuPerfImprovements (val), Players (val)
    -- upvalues: PlayerLabelV2 (val), VoiceIndicator (val), Divider (val)
    local AbsolutePosition, UserId_2, createElement_2, positionChanged, setFirstPlayerRef, toggleMoreActions, v1, v2,
        v3, v4, voiceEnabled
    local v5 = Cryo.List.sort(a2, sortPlayers)
    local v6 = 0
    local v7 = {
        ListLayout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
            }
        ),
    }

    for k, v in pairs(v5) do
        UserId_2 = FFlagLuaMenuPerfImprovements and v.UserId or k
        positionChanged = FFlagLuaMenuPerfImprovements and self.positionChanged
            or function(a1) -- Line: 167; upvalues: self (val)
                self:setState({selectedPlayerPosition = a1.AbsolutePosition})
            end
        toggleMoreActions = FFlagLuaMenuPerfImprovements and self.toggleMoreActions
            or function() -- Line: 174; upvalues: self (val), v (val), Roact (upval)
                if self.state.selectedPlayer == v then
                    self:setState({selectedPlayer = Roact.None})
                    return
                end

                self:setState({selectedPlayer = v})
            end
        setFirstPlayerRef = nil

        if k ~= 1 then
            if self.state.selectedPlayer == v then
                setFirstPlayerRef = self.setSelectedPlayerRef
            end
        elseif not self.state.selectedPlayer then
            setFirstPlayerRef = self.setFirstPlayerRef
        elseif self.state.selectedPlayer == v then
            setFirstPlayerRef = self.setSelectedPlayerRef
        end

        v1 = if v == Players.LocalPlayer then "MicLight" else "SpeakerLight"
        v2 = "player_" .. UserId_2
        createElement_2 = Roact.createElement
        v3 = {
            username = v.Name,
            displayName = v.DisplayName,
            userId = v.UserId,
            isOnline = true,
        }
        v3.isSelected = self.state.selectedPlayer == v
        v3.LayoutOrder = v6
        v3.onActivated = toggleMoreActions
        AbsolutePosition = Roact.Change.AbsolutePosition
        v3[AbsolutePosition] = not (self.state.selectedPlayer ~= v) and positionChanged or nil
        v3[Roact.Ref] = setFirstPlayerRef
        v4 = {}
        voiceEnabled = self.props.voiceEnabled

        if voiceEnabled then
            voiceEnabled = false

            if v ~= Players.LocalPlayer then
                voiceEnabled = Roact.createElement(
                    VoiceIndicator,
                    {
                        hideOnError = true,
                        userId = tostring(v.UserId),
                        iconStyle = v1,
                        onClicked = toggleMoreActions,
                    }
                )
            end
        end

        v4.Icon = voiceEnabled
        v7[v2] = (createElement_2(PlayerLabelV2, v3, v4))
        v6 = v6 + 1

        if k < #v5 then
            v2 = "divider_" .. UserId_2
            v7[v2] = (Roact.createElement(
                Divider,
                {LayoutOrder = v6, Size = UDim2.new(1, -104, 0, 1)}
            ))
            v6 = v6 + 1
        end
    end

    return v7
end

function v1:getMoreActions(a2)
    -- Line: 231
    -- upvalues: Players (val), Images (val), RbxAnalyticsService (val), SendAnalytics (val), Constants_2 (val)
    -- upvalues: Roact (val), Assets (val), GuiService (val), TrustAndSafety (val), default (val), u185 (val)
    -- upvalues: Constants (val), BlockingUtility (val), onBlockButtonActivated (val)
    local v1 = {}

    if self.state.selectedPlayer ~= nil then
        if self.state.selectedPlayer ~= Players.LocalPlayer then
            local Unknown = Enum.FriendStatus.Unknown

            if self.props.friends[self.state.selectedPlayer.UserId] then
                Unknown = self.props.friends[self.state.selectedPlayer.UserId]
            end

            local addFriend = a2.addFriend
            local v2 = Images["icons/actions/friends/friendAdd"]

            if Unknown == Enum.FriendStatus.Friend then
                addFriend = a2.unfriend
                v2 = Images["icons/actions/friends/friendRemove"]
            elseif Unknown == Enum.FriendStatus.FriendRequestSent then
                addFriend = a2.cancelFriend
                v2 = Images["icons/actions/friends/friendRemove"]
            elseif Unknown == Enum.FriendStatus.FriendRequestReceived then
                addFriend = a2.acceptFriend
            end

            table.insert(
                v1,
                {
                    text = addFriend,
                    icon = v2,
                    onActivated = function()
                        -- Line: 256
                        -- upvalues: self (val), Unknown (ref), Players (upval), RbxAnalyticsService (upval)
                        -- upvalues: SendAnalytics (upval), Constants_2 (upval), Roact (upval)
                        local selectedPlayer = self.state.selectedPlayer

                        if Unknown == Enum.FriendStatus.Friend then
                            Players.LocalPlayer:RevokeFriendship(selectedPlayer)
                        elseif Unknown ~= Enum.FriendStatus.FriendRequestSent then
                            Players.LocalPlayer:RequestFriendship(selectedPlayer)
                            RbxAnalyticsService:ReportCounter("PlayersMenu-RequestFriendship")

                            SendAnalytics(
                                Constants_2.AnalyticsMenuActionName,
                                Constants_2.AnalyticsRequestFriendName,
                                {}
                            )
                        else
                            Players.LocalPlayer:RevokeFriendship(selectedPlayer)
                        end

                        self:setState({selectedPlayer = Roact.None})
                    end,
                }
            )
        end

        table.insert(
            v1,
            {
                text = a2.viewAvatar,
                icon = Assets.Images.ViewAvatar,
                onActivated = function()
                    -- Line: 278
                    -- upvalues: GuiService (upval), self (val), Roact (upval), SendAnalytics (upval)
                    -- upvalues: Constants_2 (upval)
                    GuiService:InspectPlayerFromUserIdWithCtx(self.state.selectedPlayer.UserId, "escapeMenu")
                    self:setState({selectedPlayer = Roact.None})
                    self.props.closeMenu()

                    SendAnalytics(
                        Constants_2.AnalyticsMenuActionName,
                        Constants_2.AnalyticsExamineAvatarName,
                        {}
                    )
                end,
            }
        )

        if self.state.selectedPlayer ~= Players.LocalPlayer then
            table.insert(
                v1,
                {
                    text = a2.reportAbuse,
                    icon = Images["icons/actions/feedback"],
                    onActivated = function()
                        -- Line: 292
                        -- upvalues: self (val), TrustAndSafety (upval), Constants_2 (upval), Roact (upval)
                        local selectedPlayer = self.state.selectedPlayer
                        TrustAndSafety.openReportDialogForPlayer(selectedPlayer, Constants_2.AnalyticsMenuActionName)
                        self:setState({selectedPlayer = Roact.None})
                    end,
                }
            )

            if self.props.voiceEnabled then
                local v3 = default.participants[tostring(self.state.selectedPlayer.UserId)]

                if v3 then
                    local isMutedLocally = v3.isMutedLocally
                    table.insert(
                        v1,
                        {
                            text = if not isMutedLocally then "Mute Player" else "Unmute Player",
                            icon = default:GetIcon(if not isMutedLocally then "Mute" else "Unmute", "Misc"),
                            onActivated = function()
                                -- Line: 309
                                -- upvalues: self (val), u185 (upval), default (upval), Constants (upval), Roact (upval)
                                local selectedPlayer = self.state.selectedPlayer
                                u185:debug("Muting Player {}", selectedPlayer.UserId)
                                default:ToggleMutePlayer(selectedPlayer.UserId, Constants.VOICE_CONTEXT_TYPE.IN_GAME_MENU)
                                self:setState({selectedPlayer = Roact.None})
                            end,
                        }
                    )
                end
            end

            local selectedPlayer = self.state.selectedPlayer
            local u116 = BlockingUtility:IsPlayerBlockedByUserId(selectedPlayer.UserId)
            local v4 = {}
            local unblockPlayer = u116 and a2.unblockPlayer or a2.blockPlayer
            v4.text = unblockPlayer
            v4.icon = Images["icons/actions/block"]

            function v4.onActivated()
                -- Line: 329
                -- upvalues: u116 (val), self (val), selectedPlayer (val), onBlockButtonActivated (upval), Roact (upval)
                if not u116 then
                    onBlockButtonActivated(selectedPlayer, nil, self.__componentName)
                else
                    self.props.unblockPlayer(selectedPlayer)
                end

                self:setState({selectedPlayer = Roact.None})
            end

            table.insert(v1, v4)
        end
    end

    return v1
end

function v1:renderFocusHandler(a2)
    -- Line: 347
    -- upvalues: GetFFlagIGMGamepadSelectionHistory (val), Constants_2 (val), Roact (val), FocusHandler (val)
    -- upvalues: GuiService (val)
    local v1 = nil

    if GetFFlagIGMGamepadSelectionHistory() then
        local v2 = true

        if self.props.currentPage ~= Constants_2.MainPagePageKey then
            v2 = not self.props.isCurrentZoneActive
        end

        v1 = v2
    end

    local createElement = Roact.createElement
    local v3 = {}
    local isMenuOpen = a2

    if isMenuOpen then
        isMenuOpen = false

        if self.props.currentPage == "Players" then
            isMenuOpen = self.props.isMenuOpen

            if isMenuOpen then
                isMenuOpen = not self.props.isReportDialogOpen

                if isMenuOpen then
                    isMenuOpen = not self.state.selectedPlayer

                    if isMenuOpen then
                        local selectedPlayerRef = self.state.selectedPlayerRef
                            or self.state.firstPlayerRef
                        isMenuOpen = selectedPlayerRef ~= nil
                    end
                end
            end
        end
    end

    v3.isFocused = isMenuOpen
    v3.shouldForgetPreviousSelection = v1
    v3.didFocus = GetFFlagIGMGamepadSelectionHistory()
        and function(a1) -- Line: 363; upvalues: GuiService (upval), self (val)
            GuiService.SelectedCoreObject = a1 or self.state.firstPlayerRef
        end
        or function() -- Line: 367; upvalues: GuiService (upval), self (val)
            local v1 = GuiService
            local selectedPlayerRef = self.state.selectedPlayerRef
                or self.state.firstPlayerRef
            v1.SelectedCoreObject = selectedPlayerRef
        end

    return createElement(FocusHandler, v3)
end

function v1:renderWithLocalizedAndSelectionCursor(a2, a3)
    -- Line: 374
    -- upvalues: u192 (val), Roact (val), PlayerContextualMenu (val), Page (val), default (val), Constants (val)
    -- upvalues: CursorType (val), withFoundationOrUIBloxStyle (val), BarOnTopScrollingFrame (val)
    -- upvalues: PageNavigationWatcher (val), Players (val)
    local Y_2 = 0
    local v1 = 0

    if self.state.selectedPlayer ~= nil then
        local v2 = #(self:getMoreActions(a2)) * 56
        local X = self.props.screenSize.X
        local Y = self.props.screenSize.Y
        Y_2 = if not (self.state.selectedPlayerPosition.Y + v2 + u192 < Y) then
            Y - v2 - u192
        else
            self.state.selectedPlayerPosition.Y
        v1 = if not (self.state.selectedPlayerPosition.X + 400 + 20 + 352 + 24 <= X) then
            X - 352 - 24
        else
            self.state.selectedPlayerPosition.X + 400 + 20
    end

    local isGamepadLastInput = self.props.isGamepadLastInput
        and not self.props.isRespawnDialogOpen and self.props.isCurrentZoneActive
    local u78 = self.state.selectedPlayer
        and Roact.createElement(
            PlayerContextualMenu,
            {
                actionWidth = 352,
                moreActions = {},
                xOffset = v1,
                yOffset = Y_2,
                canCaptureFocus = isGamepadLastInput,
                onClose = function() -- Line: 418; upvalues: self (val), Roact (upval)
                    self:setState({selectedPlayer = Roact.None})
                end,
            }
        )
        or nil
    local createElement_2 = Roact.createElement
    local v3 = {pageTitle = self.props.pageTitle}
    local voiceEnabled = self.props.voiceEnabled

    if voiceEnabled then
        local createElement_3 = Roact.createElement
        local v4 = {
            Size = UDim2.fromOffset(36, 36),
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0.5),
            BorderSizePixel = 0,
            Position = UDim2.new(1, 4, 0.5, 0),
            Image = default:GetIcon(if not self.state.allMuted then "MuteAll" else "UnmuteAll", "Misc"),
        }

        v4[Roact.Event.Activated] = function() -- Line: 433; upvalues: default (upval), self (val), Constants (upval)
            default:MuteAll(not self.state.allMuted, Constants.VOICE_CONTEXT_TYPE.IN_GAME_MENU)
            self:setState({allMuted = not self.state.allMuted})
        end

        v4.SelectionImageObject = a3(CursorType.RoundedRect)
        voiceEnabled = createElement_3("ImageButton", v4)
    end

    v3.titleChildren = voiceEnabled

    return (createElement_2(
        Page,
        v3,
        {
            PlayerListContent = withFoundationOrUIBloxStyle(
                function(a1) -- Line: 442
                    return {}
                end,
                function(a1)
                    -- Line: 444
                    -- upvalues: Roact (upval), self (val), BarOnTopScrollingFrame (upval), u78 (ref)
                    local createElement = Roact.createElement
                    local v1 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}

                    v1[Roact.Change.AbsoluteSize] = function(a1) -- Line: 449; upvalues: self (upval)
                        self:setState({pageSizeY = a1.AbsoluteSize.Y})
                    end

                    local v2 = {}
                    local createElement_2 = Roact.createElement
                    local v3 = {
                        Position = UDim2.new(0, 0, 0, 0),
                        Size = UDim2.new(1, 0, 1, 0),
                        CanvasSize = UDim2.new(1, 0, 0, #self.state.players * 72),
                        ScrollingEnabled = self.state.selectedPlayer == nil,
                    }
                    v2.PlayerList = createElement_2(BarOnTopScrollingFrame, v3, self:renderListEntries(self.state.players))
                    v2.MoreActionsMenu = u78

                    return createElement("Frame", v1, v2)
                end
            ),
            FocusHandler = self:renderFocusHandler(isGamepadLastInput),
            Watcher = Roact.createElement(
                PageNavigationWatcher,
                {
                    desiredPage = "Players",
                    onNavigateTo = function() -- Line: 468; upvalues: self (val), Players (upval)
                        self:setState({players = Players:GetPlayers()})
                    end,
                    onNavigateAway = function() -- Line: 473; upvalues: self (val), Roact (upval)
                        self:setState({selectedPlayer = Roact.None})
                    end,
                }
            ),
        }
    ))
end

function v1.renderWithLocalized(a1, a2) -- Line: 482; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 483; upvalues: a1 (val), a2 (val)
        return a1:renderWithLocalizedAndSelectionCursor(a2, a1_2)
    end)
end

function v1.render(a1) -- Line: 488; upvalues: withLocalization (val)
    return withLocalization({
        addFriend = "CoreScripts.InGameMenu.Actions.AddFriend",
        acceptFriend = "CoreScripts.InGameMenu.Actions.AcceptFriend",
        unfriend = "CoreScripts.InGameMenu.Actions.Unfriend",
        cancelFriend = "CoreScripts.InGameMenu.Actions.CancelFriend",
        viewAvatar = "CoreScripts.InGameMenu.Actions.ViewAvatar",
        reportAbuse = "CoreScripts.InGameMenu.Actions.ReportAbuse",
        blockPlayer = "CoreScripts.InGameMenu.Actions.BlockPlayer",
        unblockPlayer = "CoreScripts.InGameMenu.Actions.UnblockPlayer",
    })(function(a1_2) -- Line: 498; upvalues: a1 (val)
        return a1:renderWithLocalized(a1_2)
    end)
end

function v1.didUpdate(a1, a2, a3) -- Line: 503; upvalues: Players (val), Roact (val)
    if a1.props.isMenuOpen and not a2.isMenuOpen then
        a1:setState({players = Players:GetPlayers(), selectedPlayer = Roact.None})
    end

    local selectedPlayerRef = a1.state.selectedPlayerRef

    if selectedPlayerRef and a1.state.selectedPlayerPosition ~= selectedPlayerRef.AbsolutePosition then
        a1:setState({selectedPlayerPosition = selectedPlayerRef.AbsolutePosition})
    end
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 521; upvalues: Constants_2 (val)
        local v1 = {
            isMenuOpen = a1.isMenuOpen,
            voiceEnabled = a1.voiceState.voiceEnabled,
            friends = a1.friends,
            inspectMenuEnabled = a1.displayOptions.inspectMenuEnabled,
            screenSize = a1.screenSize,
            currentPage = a1.menuPage,
            isRespawnDialogOpen = a1.respawn.dialogOpen,
        }
        local dialogOpen = a1.report.dialogOpen or a1.report.reportSentOpen
        v1.isReportDialogOpen = dialogOpen
        v1.isGamepadLastInput = a1.displayOptions.inputType == Constants_2.InputType.Gamepad
        v1.isCurrentZoneActive = a1.currentZone == 1

        return v1
    end,
    function(a1) -- Line: 534; upvalues: CloseMenu (val), UnblockPlayer (val)
        return {
            closeMenu = function() -- Line: 536; upvalues: a1 (val), CloseMenu (upval)
                a1(CloseMenu)
            end,
            unblockPlayer = function(a1_2) -- Line: 540; upvalues: a1 (val), UnblockPlayer (upval)
                return a1(UnblockPlayer(a1_2))
            end,
        }
    end
)(v1)