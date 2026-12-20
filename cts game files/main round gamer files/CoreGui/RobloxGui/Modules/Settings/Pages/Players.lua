-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.Players
-- Decompile time: 129.37 ms

local err
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RunService = game:GetService("RunService")
local LocalizationService = game:GetService("LocalizationService")
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default

RobloxGui:WaitForChild("Modules"):WaitForChild("TenFootInterface")

local UserProfiles = require(CorePackages.Workspace.Packages.UserProfiles)
local formatUsername = UserProfiles.Formatters.formatUsername
local Cryo = require(CorePackages.Packages.Cryo)
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local OpenTypeSupport = require(CorePackages.Packages.UIBlox).Utility.OpenTypeSupport
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local Utility = require(RobloxGui.Modules.Settings.Utility)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local ReportAbuseMenuContainerPage = require(RobloxGui.Modules.Settings.Pages.ReportAbuseMenuContainerPage)
local SocialUtil = require(RobloxGui.Modules:WaitForChild("SocialUtil"))
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local onBlockButtonActivated = require(script:FindFirstAncestor("Settings").onBlockButtonActivated)
local VoiceAnalytics = require(script:FindFirstAncestor("Settings").Analytics.VoiceAnalytics)
local Constants = require(RobloxGui.Modules.VoiceChat.Constants)
local BlockingAnalytics = require(script:FindFirstAncestor("Settings").Analytics.BlockingAnalytics)
local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local u164 = (require(CorePackages.Workspace.Packages.CoreScriptsInitializer)).CoreLogger:new(script.Name)
local MenuButtonsContainer = require(RobloxGui.Modules.Settings.Components.MenuButtons.MenuButtonsContainer)
local BuilderIcons = require(CorePackages.Packages.BuilderIcons)
local uiblox = BuilderIcons.Migration.uiblox
local GameInviteAnalyticsManager = require(CorePackages.Workspace.Packages.GameInvite).GameInviteAnalyticsManager
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagUserProfilePlatformProfile = SharedFlags.FFlagUserProfilePlatformProfile
local GetFFlagLuaAppEnableOpenTypeSupport = SharedFlags.GetFFlagLuaAppEnableOpenTypeSupport
local FFlagIEMTabFocusNav = SharedFlags.FFlagIEMTabFocusNav
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local FFlagHidePeoplePageInviteFriends = SharedFlags.FFlagHidePeoplePageInviteFriends
local FFlagAddInviteFriendsIntegration = SharedFlags.FFlagAddInviteFriendsIntegration
local UserProfileStore = UserProfiles.Stores.UserProfileStore
_, err = pcall(function() -- Line: 62
    return game:GetService("PlatformFriendsService")
end)
local Theme = require(script.Parent.Parent.Theme)
local Constants_2 = require(((RobloxGui.Modules:WaitForChild("InGameMenu")):WaitForChild("Resources")):WaitForChild("Constants"))
local u237 = UDim2.new(0.5, -10, 0, 52)
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players.ChildAdded:wait()

    LocalPlayer = Players.LocalPlayer
end

local GetFFlagVoiceChatUILogging = require(RobloxGui.Modules.Flags.GetFFlagVoiceChatUILogging)
local GetFFlagDefaultFriendingLabelTextNonEmpty = require(RobloxGui.Modules.Settings.Flags.GetFFlagDefaultFriendingLabelTextNonEmpty)
local GetFFlagDestroyPlayerCardOnLeave = require(RobloxGui.Modules.Settings.Flags.GetFFlagDestroyPlayerCardOnLeave)
local GetFFlagEnableConsoleJoinVoice = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnableConsoleJoinVoice)
local u276 = game:DefineFastFlag("EnableConsoleJoinVoiceTranslation", false)
local u282 = game:DefineFastFlag("CheckButtonFrameBeforeDestroy", false)
local isEngineTruncationEnabledForIngameSettings = require(RobloxGui.Modules.Flags.isEngineTruncationEnabledForIngameSettings)
local EngineFeature_2 = game:GetEngineFeature("VoiceChatMultistreamSubscriptionsEnabled")
local u298 = game:DefineFastFlag("LuaFlagVoiceChatDisableSubscribeRetryForMultistream", true)
local u304 = game:DefineFastFlag("PlayerListRefactorUsernameFormatting", false)
local u310 = game:DefineFastFlag("CheckShareGameButtonInMuteAllLayout", false)
local u316 = game:DefineFastFlag("OnlyCaptureFocusIfOnPlayerPage", false)
local u322 = game:DefineFastInt("SettingsHubPlayersButtonsResponsiveThreshold", 200)
local GetFFlagCleanupMuteSelfButton = require(RobloxGui.Modules.Settings.Flags.GetFFlagCleanupMuteSelfButton)
local u334 = game:DefineFastFlag("CheckForNilUserIdOnPlayerList", false)
local u342 = (require(CorePackages.Workspace.Packages.Chrome)).Enabled()
local MuteStatusIcons = default.MuteStatusIcons
local PlayerMuteStatusIcons = default.PlayerMuteStatusIcons

return ((function()
    -- Line: 136
    -- upvalues: RobloxGui (val), EngineFeature (val), RbxAnalyticsService (val), LocalizationService (val)
    -- upvalues: Localization (val), uiblox (val), BuilderIcons (val), LocalPlayer (ref), Utility (val)
    -- upvalues: BlockingUtility (val), Theme (val), Constants_2 (val), GetFFlagDefaultFriendingLabelTextNonEmpty (val)
    -- upvalues: VoiceAnalytics (val), u322 (val), GetFFlagEnableConsoleJoinVoice (val)
    -- upvalues: GetFFlagCleanupMuteSelfButton (val), u282 (val), GuiService (val), BlockingAnalytics (val)
    -- upvalues: onBlockButtonActivated (val), RobloxTranslator (val), MuteStatusIcons (val), u298 (val)
    -- upvalues: EngineFeature_2 (val), default (val), Constants (val), Create (val), isSideSheetEnabled (val)
    -- upvalues: PlayerMuteStatusIcons (val), ReportAbuseMenuContainerPage (val), u342 (val), u237 (val), u276 (val)
    -- upvalues: err (val), GetFFlagLuaAppEnableOpenTypeSupport (val), OpenTypeSupport (val), u334 (val)
    -- upvalues: UserProfileStore (val), isEngineTruncationEnabledForIngameSettings (val), u304 (val)
    -- upvalues: formatUsername (val), Players (val), UserInputService (val), FFlagIEMTabFocusNav (val)
    -- upvalues: FFlagHidePeoplePageInviteFriends (val), FFlagAddInviteFriendsIntegration (val), RunService (val)
    -- upvalues: GameInviteAnalyticsManager (val), SocialUtil (val), GetFFlagVoiceChatUILogging (val), u164 (val)
    -- upvalues: u310 (val), Cryo (val), FFlagUserProfilePlatformProfile (val), u316 (val)
    -- upvalues: GetFFlagDestroyPlayerCardOnLeave (val), ReactRoblox (val), React (val), MenuButtonsContainer (val)
    local u8 = require(RobloxGui.Modules.Settings.SettingsPageFactory):CreateNewPage()
    u8.PageListLayout.Padding = UDim.new(0, 16)
    u8.playSessionId = ""

    if EngineFeature then
        u8.playSessionId = RbxAnalyticsService:GetPlaySessionId()
    end

    local u20 = {}
    local RobloxLocaleId = LocalizationService.RobloxLocaleId

    if not u20[RobloxLocaleId] then
        u20[RobloxLocaleId] = (Localization.new(RobloxLocaleId))
    end

    u8.TabHeader.Name = "PlayersTab"
    local v1 = uiblox["icons/menu/friends"]
    u8.TabHeader.TabLabel.Icon.Text = v1.name
    u8.TabHeader.TabLabel.Icon.FontFace = BuilderIcons.Font[v1.variant]
    u8.TabHeader.TabLabel.Title.Text = "People"

    local function getFriendStatus(a1) -- Line: 162; upvalues: LocalPlayer (upval)
        local success, err = pcall(function() -- Line: 163; upvalues: LocalPlayer (upval), a1 (val)
            return LocalPlayer:GetFriendStatus(a1)
        end)

        if success then
            return err
        end

        return Enum.FriendStatus.NotFriend
    end

    u8.Page.Name = "Players"

    local function showRightSideButtons(a1) -- Line: 177; upvalues: LocalPlayer (upval)
        local v1 = a1

        if v1 then
            v1 = false

            if a1 ~= LocalPlayer then
                v1 = false

                if 0 < a1.UserId then
                    v1 = 0 < LocalPlayer.UserId
                end
            end
        end

        return v1
    end

    local function useOptimizedPortraitLayout() -- Line: 181; upvalues: Utility (upval)
        return Utility:IsSmallTouchScreen() and Utility:IsPortrait()
    end

    local function getIsBlocked(a1) -- Line: 185; upvalues: BlockingUtility (upval)
        return BlockingUtility:IsPlayerBlockedByUserId(a1.UserId)
    end

    local function createFriendStatusTextLabel(a1, a2)
        -- Line: 189
        -- upvalues: Theme (upval), u20 (val), RobloxLocaleId (val), Constants_2 (upval)
        -- upvalues: GetFFlagDefaultFriendingLabelTextNonEmpty (upval), LocalPlayer (upval), RbxAnalyticsService (upval)
        -- upvalues: Utility (upval)
        if a1 == nil then
            return nil
        end

        local Frame = Instance.new("Frame")
        Frame.BackgroundTransparency = 1
        local u40 = nil
        local u41 = nil

        if a1 == Enum.FriendStatus.Friend or a1 == Enum.FriendStatus.FriendRequestSent then
            u40 = Instance.new("TextButton")
            u40.BackgroundTransparency = 1
            u40.FontSize = Theme.fontSize(Enum.FontSize.Size24)
            u40.Font = Theme.font(Enum.Font.SourceSans)
            u40.TextColor3 = Color3.new(1, 1, 1)
            u40.SelectionImageObject = Frame

            if a1 ~= Enum.FriendStatus.Friend then
                u40.Text = "Request Sent"
            else
                local v1 = u20[RobloxLocaleId]
                u40.Text = v1:Format(Constants_2.FriendLocalizedKey)
            end
        elseif a1 == Enum.FriendStatus.Unknown
            or a1 == Enum.FriendStatus.NotFriend
            or a1 == Enum.FriendStatus.FriendRequestReceived then
            local v2, v3 = Utility:MakeStyledButton(
                "FriendStatus",
                u20[RobloxLocaleId]:Format(Constants_2.AddFriendLocalizedKey),
                UDim2.new(0, 182, 0, Theme.ButtonHeight),
                function()
                    -- Line: 216
                    -- upvalues: u40 (ref), u41 (ref), GetFFlagDefaultFriendingLabelTextNonEmpty (upval), u20 (upval)
                    -- upvalues: RobloxLocaleId (upval), Constants_2 (upval), LocalPlayer (upval), a2 (val)
                    -- upvalues: RbxAnalyticsService (upval)
                    if u40 and u41 and u41.Text ~= "" then
                        u40.ImageTransparency = 1
                        u41.Text = ""

                        if GetFFlagDefaultFriendingLabelTextNonEmpty() then
                            u41.Text = u20[RobloxLocaleId]:Format(Constants_2.AddFriendLocalizedKey)
                        end

                        if LocalPlayer and a2 then
                            RbxAnalyticsService:ReportCounter("PlayersMenu-RequestFriendship")

                            RbxAnalyticsService:SetRBXEventStream(
                                Constants_2.AnalyticsTargetName,
                                Constants_2.AnalyticsRequestFriendContext,
                                Constants_2.AnalyticsRequestFriendName,
                                {category = "Game"}
                            )

                            LocalPlayer:RequestFriendship(a2)
                        end
                    end
                end
            )
            u40 = v2
            u41 = v3
            u41.ZIndex = 3
            u41.Position = u41.Position + UDim2.new(0, 0, 0, 1)
        end

        if u40 then
            u40.Name = "FriendStatus"
            u40.ZIndex = 3
            u40.Size = UDim2.new(0, 150, 0, Theme.ButtonHeight)
            u40.Position = UDim2.new(1, -198, 0, 7)

            if u41 then
                u41.Position = UDim2.new(0, 0, 0, 0)
            end
        end

        return u40
    end

    local function createFriendStatusImageLabel(a1, a2)
        -- Line: 260
        -- upvalues: Utility (upval), Theme (upval), LocalPlayer (upval), RbxAnalyticsService (upval)
        -- upvalues: Constants_2 (upval)
        if a1 ~= Enum.FriendStatus.Friend and a1 ~= Enum.FriendStatus.FriendRequestSent then
            if a1 ~= Enum.FriendStatus.Unknown
                and a1 ~= Enum.FriendStatus.NotFriend
                and a1 ~= Enum.FriendStatus.FriendRequestReceived then
                return nil
            end

            local u8 = nil
            local u9 = nil
            local v1, v2 = Utility:MakeStyledImageButton(
                "FriendStatus",
                "icons/actions/friends/friendAdd",
                UDim2.new(0, Theme.ButtonHeight, 0, Theme.ButtonHeight),
                UDim2.new(0, 28, 0, 28),
                function()
                    -- Line: 286
                    -- upvalues: u8 (ref), u9 (ref), LocalPlayer (upval), a2 (val), RbxAnalyticsService (upval)
                    -- upvalues: Constants_2 (upval)
                    if u8 and u9 and u8.ImageTransparency ~= 1 then
                        u8.ImageTransparency = 1
                        u9.TextTransparency = 1

                        if LocalPlayer and a2 then
                            RbxAnalyticsService:ReportCounter("PlayersMenu-RequestFriendship")

                            RbxAnalyticsService:SetRBXEventStream(
                                Constants_2.AnalyticsTargetName,
                                Constants_2.AnalyticsRequestFriendContext,
                                Constants_2.AnalyticsRequestFriendName,
                                {category = "Game"}
                            )

                            LocalPlayer:RequestFriendship(a2)
                        end
                    end
                end
            )
            u8 = v1
            u9 = v2
            u8.Name = "FriendStatus"
            u8.Selectable = true

            return u8
        end

        local v3 = "icons/menu/friends"
        local v4 = 0

        if a1 ~= Enum.FriendStatus.Friend then
            v3 = "icons/actions/friends/friendAdd"
            v4 = 0.5
        end

        local v5 = Utility:MakeStyledImageButton("FriendStatus", v3, UDim2.new(0, Theme.ButtonHeight, 0, Theme.ButtonHeight), (UDim2.new(0, 28, 0, 28)))
        v5.Name = "FriendStatus"
        v5.Selectable = false
        v5.FriendStatusTextLabel.TextTransparency = v4

        return v5
    end

    local u59 = nil
    local u60 = nil
    local u61 = nil
    local u62 = nil
    local u63 = {}
    local u68 = VoiceAnalytics.new(RbxAnalyticsService, "Players")
    local u70 = false
    local u72 = {}
    local u73 = nil
    local u74 = nil

    local function u75() -- Line: 331; upvalues: u8 (val), u322 (upval), u72 (ref)
        return u8.Page.AbsoluteSize.X < u322 * #u72
    end

    local function u76()
        -- Line: 335
        -- upvalues: u72 (ref), u59 (ref), u60 (ref), u61 (ref), GetFFlagEnableConsoleJoinVoice (upval), u62 (ref)
        -- upvalues: u70 (ref), u75 (ref), u73 (ref), GetFFlagCleanupMuteSelfButton (upval), u74 (ref), u282 (upval)
        u72 = {}

        if u59 then
            table.insert(u72, u59)
        end

        if u60 then
            table.insert(u72, u60)
        end

        if u61 then
            table.insert(u72, u61)
        end

        if GetFFlagEnableConsoleJoinVoice() and u62 then
            table.insert(u72, u62)
        end

        u70 = u75()

        if not (#u72 > 0) then
            if u282 then
                if not u73 then
                    return
                end

                u73:Destroy()

                u73 = nil

                return
            end

            u73:Destroy()

            u73 = nil

            return
        end

        local v1 = UDim2.new(1 / #u72, 0, 0, 52)
        local v2 = {
            Size = UDim2.new(1, (#u72 - 1) * -20, 0, 52),
            AutomaticSize = Enum.AutomaticSize.None,
        }
        local v3 = {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 20),
        }

        if u70 then
            v1 = UDim2.new(1, 0, 0, 52)
            v2 = {Size = UDim2.fromScale(1, 0), AutomaticSize = Enum.AutomaticSize.Y}
            v3 = {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 16),
            }
        end

        local v4 = 1

        for i, j in u72 do
            j.Size = v1
            j.Parent = u73
            j.LayoutOrder = v4
            v4 = v4 + 1
        end

        for k, n in v3 do
            if not GetFFlagCleanupMuteSelfButton() or u74 then
                u74[k] = n
            end
        end

        for m, i5 in v2 do
            if not GetFFlagCleanupMuteSelfButton() or u73 then
                u73[m] = i5
            end
        end
    end

    local function getDisplayNameLabel(a1) -- Line: 426
        if a1 and a1.Parent then
            return a1:FindFirstChild("DisplayNameLabel")
        end

        return nil
    end

    local function getInExperienceCombinedName(a1) -- Line: 433
        if #a1 == 0 then
            return ""
        end

        local v1 = a1[1]

        if v1 == nil then
            return ""
        end

        local names = v1.names

        if names == nil then
            return ""
        end

        return names.getInExperienceCombinedName(false)
    end

    local function resizeFriendButton(a1, a2, a3, a4)
        -- Line: 448
        -- upvalues: LocalPlayer (upval), BlockingUtility (upval), createFriendStatusImageLabel (val)
        -- upvalues: createFriendStatusTextLabel (val), Utility (upval)
        local FriendStatus = a1:FindFirstChild("FriendStatus")

        if FriendStatus and a3 == a4 then
            return
        end

        if FriendStatus then
            FriendStatus:Destroy()

            FriendStatus = nil
        end

        local NotFriend = nil
        local v1 = a2

        if v1 then
            v1 = false

            if a2 ~= LocalPlayer then
                v1 = false

                if 0 < a2.UserId then
                    v1 = 0 < LocalPlayer.UserId
                end
            end
        end

        if v1 then
            local success, err = pcall(function() -- Line: 163; upvalues: LocalPlayer (upval), a2 (val)
                return LocalPlayer:GetFriendStatus(a2)
            end)
            NotFriend = if not success then Enum.FriendStatus.NotFriend else err
        end

        if BlockingUtility:IsPlayerBlockedByUserId(a2.UserId) == false then
            FriendStatus = if not a3 then
                createFriendStatusTextLabel(NotFriend, a2)
            else
                createFriendStatusImageLabel(NotFriend, a2)
        end

        if FriendStatus then
            FriendStatus.Name = "FriendStatus"
            FriendStatus.LayoutOrder = 5
            FriendStatus.Selectable = true
            v1 = "utility-focus-state" .. "-friendstatuslabel-" .. a2.Name

            Utility:MakeFocusState(FriendStatus, v1)

            FriendStatus.Parent = a1
        end
    end

    local function friendStatusCreate(a1, a2)
        -- Line: 482
        -- upvalues: GuiService (upval), u59 (ref), resizeFriendButton (val), Utility (upval)
        local v1 = nil

        if a1 then
            v1 = a1:FindFirstChild("RightSideButtons")
        end

        if v1 then
            for k, v in pairs(v1:GetChildren()) do
                if v and v.Name == "FriendStatus" then
                    if GuiService.SelectedCoreObject == v then
                        GuiService.SelectedCoreObject = u59
                    end

                    v:Destroy()
                end
            end

            resizeFriendButton(v1, a2, Utility:IsPortrait(), nil)
        end
    end

    LocalPlayer.FriendStatusChanged:connect(function(a1, a2)
        -- Line: 504
        -- upvalues: u8 (val), friendStatusCreate (val)
        if a1 then
            local v1 = u8.Page:FindFirstChild("PlayerLabel" .. a1.Name)

            if v1 then
                friendStatusCreate(v1, a1)
            end
        end
    end)

    local resizeBlockButton = nil
    local trySelection = nil
    local u95 = BlockingAnalytics.new(
        LocalPlayer.UserId,
        {EventStream = RbxAnalyticsService}
    )

    local function createBlockButton(a1, a2, a3, a4)
        -- Line: 517
        -- upvalues: BlockingUtility (upval), resizeBlockButton (ref), resizeFriendButton (val), trySelection (ref)
        -- upvalues: GuiService (upval), onBlockButtonActivated (upval), u95 (val), Constants_2 (upval), Utility (upval)
        -- upvalues: RobloxTranslator (upval), Theme (upval)
        local v1 = BlockingUtility:IsPlayerBlockedByUserId(a2.UserId)

        local function updateBlockButton(a1_2)
            -- Line: 520
            -- upvalues: resizeBlockButton (upval), a1 (val), a2 (val), a3 (val), resizeFriendButton (upval)
            -- upvalues: trySelection (upval)
            local v1 = resizeBlockButton(a1, a2, a3, not a3)
            resizeFriendButton(a1, a2, a3, not a3)

            if a1_2 then
                trySelection(v1)
            end
        end

        if v1 then
            return Utility:MakeStyledButton(
                "BlockButton",
                RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.Unblock"),
                UDim2.new(0, 110, 0, Theme.ButtonHeight),
                function()
                    -- Line: 535
                    -- upvalues: BlockingUtility (upval), a2 (val), u95 (upval), resizeBlockButton (upval), a1 (val)
                    -- upvalues: a3 (val), resizeFriendButton (upval)
                    if BlockingUtility:UnblockPlayerAsync(a2) then
                        u95:action(
                            "SettingsHub",
                            "unblockUser",
                            {blockeeUserId = a2.UserId}
                        )

                        resizeBlockButton(a1, a2, a3, not a3)
                        resizeFriendButton(a1, a2, a3, not a3)
                    end
                end
            )
        end

        return Utility:MakeStyledImageButton(
            "BlockButton",
            "icons/actions/block",
            UDim2.new(0, Theme.ButtonHeight, 0, Theme.ButtonHeight),
            UDim2.new(0, 28, 0, 28),
            function()
                -- Line: 528
                -- upvalues: GuiService (upval), onBlockButtonActivated (upval), a2 (val), u95 (upval)
                -- upvalues: Constants_2 (upval), resizeBlockButton (upval), a1 (val), a3 (val)
                -- upvalues: resizeFriendButton (upval), trySelection (upval)
                local u6 = true

                if GuiService.SelectedCoreObject == nil then
                    u6 = GuiService.SelectedObject ~= nil
                end

                ;(onBlockButtonActivated(a2, u95, Constants_2.AnalyticsInGameMenuName)):andThen(function()
                    -- Line: 530
                    -- upvalues: u6 (val), resizeBlockButton (upval), a1 (upval), a2 (upval), a3 (upval)
                    -- upvalues: resizeFriendButton (upval), trySelection (upval)
                    local v1 = resizeBlockButton(a1, a2, a3, not a3)
                    resizeFriendButton(a1, a2, a3, not a3)

                    if u6 then
                        trySelection(v1)
                    end
                end)
            end
        )
    end

    function trySelection(a1) -- Line: 564; upvalues: GuiService (upval)
        if a1 and not a1.Selectable then
            GuiService:Select(a1)
            return
        end

        GuiService.SelectedCoreObject = a1
    end

    function resizeBlockButton(a1, a2, a3, a4)
        -- Line: 572
        -- upvalues: LocalPlayer (upval), createBlockButton (val), Utility (upval)
        local BlockButton = a1:FindFirstChild("BlockButton")

        if BlockButton and a3 == a4 then
            return BlockButton
        end

        if BlockButton then
            BlockButton:Destroy()

            BlockButton = nil
        end

        local v1 = a2

        if v1 then
            v1 = false

            if a2 ~= LocalPlayer then
                v1 = false

                if 0 < a2.UserId then
                    v1 = 0 < LocalPlayer.UserId
                end
            end
        end

        if v1 then
            BlockButton = createBlockButton(a1, a2, a3, a4)
        end

        if BlockButton then
            BlockButton.Name = "BlockButton"
            BlockButton.LayoutOrder = 4
            BlockButton.Selectable = true
            v1 = "utility-focus-state" .. "-blockbutton-" .. a2.Name

            Utility:MakeFocusState(BlockButton, v1)

            BlockButton.Parent = a1
        end

        return BlockButton
    end

    local u99 = false
    local u100 = false

    local function muteButtonUpdate(a1, a2)
        -- Line: 601
        -- upvalues: MuteStatusIcons (upval), u298 (upval), EngineFeature_2 (upval), default (upval), u63 (val)
        -- upvalues: Utility (upval), Theme (upval), u68 (val), Constants (upval)
        local v1
        local v2 = nil

        if a1 then
            v2 = a1:FindFirstChild("RightSideButtons")
        end

        if not v2 then
            return
        end

        local MuteStatusButton = v2:FindFirstChild("MuteStatusButton")

        if a2 == nil then
            if MuteStatusButton then
                MuteStatusButton:Destroy()
            end

            return
        end

        local v3 = UDim2.fromOffset(36, 36)
        local v4 = UDim2.fromOffset(0, 0)
        local v5 = 0
        local MicOff = a2.isMuted and MuteStatusIcons.MicOff or MuteStatusIcons.MicOn

        if a2.subscriptionFailed then
            MicOff = MuteStatusIcons.Error
            v3 = UDim2.fromOffset(36, 36)
            v4 = UDim2.fromOffset(2, -2)

            if u298 and EngineFeature_2 then
                v5 = 0.5
            end
        elseif a2.isMutedLocally then
            MicOff = MuteStatusIcons.MicDisabled
            v5 = 0.5
        elseif not a2.subscriptionCompleted then
            MicOff = MuteStatusIcons.Loading
        elseif a2.isSignalActive then
            v1 = math.floor(0.5 + 5 * (math.random())) * 20
            MicOff = default:GetIcon("Unmuted" .. tostring(v1), "SpeakerLight")
        end

        if MuteStatusButton then
            local MuteStatusImageLabel = u63[a2.userId]
                or v2:FindFirstChild("MuteStatusImageLabel", true)
            MuteStatusImageLabel.Image = MicOff
            MuteStatusImageLabel.Size = v3
            MuteStatusImageLabel.ImageTransparency = v5

            return
        end

        if default.voiceUIVisible then
            local v6
            v6, v1 = Utility:MakeStyledImageButton(
                "MuteStatus",
                MicOff,
                UDim2.fromOffset(Theme.ButtonHeight, Theme.ButtonHeight),
                v3,
                function()
                    -- Line: 661
                    -- upvalues: default (upval), a2 (val), u68 (upval), Constants (upval), u298 (upval)
                    -- upvalues: EngineFeature_2 (upval)
                    local v1 = default.participants[tostring(a2.userId)]

                    if v1.subscriptionCompleted then
                        if u68 then
                            u68:onToggleMutePlayer(a2.userId, not v1.isMutedLocally)
                        end

                        default:ToggleMutePlayer(a2.userId, Constants.VOICE_CONTEXT_TYPE.IN_GAME_MENU)

                        return
                    end

                    if v1.subscriptionFailed then
                        if not u298 then
                            default:SubscribeRetry(a2.userId)
                        elseif not EngineFeature_2 then
                            default:SubscribeRetry(a2.userId)
                        end
                    end
                end
            )
            u63[a2.userId] = v1
            v1.ZIndex = 3
            v1.Position = v1.Position + v4
            v1.ImageTransparency = v5
            local v7 = "utility-focus-state" .. "-mutestatusbutton-" .. a2.userId

            Utility:MakeFocusState(v6, v7)

            v6.Parent = v2
        end
    end

    local u114 = Create("Frame")({
        Name = "ButtonsContainer",
        BackgroundTransparency = 1,
        Visible = false,
        Size = UDim2.new(1, 0, 0, Theme.ButtonHeight),
        Parent = u8.Page,
    })
    u8.ButtonsContainer = u114

    if isSideSheetEnabled then
        u114.Parent = nil
    end

    Create("UIPadding")({
        PaddingBottom = UDim.new(0, 1),
        PaddingTop = UDim.new(0, 1),
        PaddingLeft = UDim.new(0, 1),
        PaddingRight = UDim.new(0, 1),
        Parent = u114,
    })

    local function pollImage() -- Line: 717; upvalues: default (upval), PlayerMuteStatusIcons (upval)
        local localMuted = default.localMuted

        if localMuted == nil then
            return PlayerMuteStatusIcons.Loading
        end

        if localMuted then
            return PlayerMuteStatusIcons.MicOff
        end

        if not default.isTalking then
            return PlayerMuteStatusIcons.MicOn
        end

        local v1 = math.floor(0.5 + 5 * (math.random())) * 20

        return (default:GetIcon("Unmuted" .. tostring(v1), "MicLight"))
    end

    local function muteButtonReset() -- Line: 734; upvalues: u114 (val)
        local PlayerMuteButtonButton = u114:FindFirstChild("PlayerMuteButtonButton", true)

        if PlayerMuteButtonButton then
            PlayerMuteButtonButton:Destroy()
        end
    end

    local function resetButtonRow() -- Line: 741; upvalues: u114 (val)
        local PlayerMuteButtonButton = u114:FindFirstChild("PlayerMuteButtonButton", true)

        if PlayerMuteButtonButton then
            PlayerMuteButtonButton:Destroy()
        end
    end

    local function updateMuteSelfButtonIcon()
        -- Line: 745
        -- upvalues: GetFFlagCleanupMuteSelfButton (upval), u73 (ref), pollImage (val)
        local v1 = nil

        if not GetFFlagCleanupMuteSelfButton() or u73 then
            v1 = u73:FindFirstChild("MuteSelfButtonImageLabel", true)
        end

        if not v1 then
            return
        end

        v1.Image = pollImage()
    end

    Utility:OnResized(
        u114,
        function(a1, a2) -- Line: 762; upvalues: Utility (upval), Theme (upval), u114 (val)
            if not a2 and not Utility:IsSmallTouchScreen() then
                u114.Visible = false
                u114.Size = UDim2.new(1, 0, 0, 0)

                return
            end

            if not Theme.AlwaysShowBottomBar() then
                u114.Visible = true
                u114.Size = UDim2.new(1, 0, 0, Theme.ButtonHeight)

                return
            end

            u114.Visible = false
            u114.Size = UDim2.new(1, 0, 0, 0)
        end
    )

    local function reportAbuseButtonCreate(a1, a2)
        -- Line: 772
        -- upvalues: LocalPlayer (upval), ReportAbuseMenuContainerPage (upval), Utility (upval), Theme (upval)
        local RightSideButtons = a1:FindFirstChild("RightSideButtons")

        if RightSideButtons then
            local ReportPlayer = RightSideButtons:FindFirstChild("ReportPlayer")

            if ReportPlayer then
                ReportPlayer:Destroy()
            end

            local v1 = a2

            if v1 then
                v1 = false

                if a2 ~= LocalPlayer then
                    v1 = false

                    if 0 < a2.UserId then
                        v1 = 0 < LocalPlayer.UserId
                    end
                end
            end

            if v1 then
                local v2 = Utility:MakeStyledImageButton(
                    "ReportPlayer",
                    "icons/actions/feedback",
                    UDim2.new(0, Theme.ButtonHeight, 0, Theme.ButtonHeight),
                    UDim2.new(0, 28, 0, 28),
                    function() -- Line: 781; upvalues: ReportAbuseMenuContainerPage (upval), a2 (val)
                        ReportAbuseMenuContainerPage:ReportPlayer(a2, "MenuPlayerList")
                    end
                )
                v2.Name = "ReportPlayer"
                v2.Position = UDim2.new(1, -260, 0, 7)
                v2.LayoutOrder = 3
                v2.Selectable = true
                local v3 = "utility-focus-state" .. "-reportplayer-" .. a2.Name

                Utility:MakeFocusState(v2, v3)

                v2.Parent = RightSideButtons
            end
        end
    end

    local u178 = nil
    local u156 = false
    local u157 = nil

    local function muteAllButtonRemove() -- Line: 812; upvalues: u60 (ref), u76 (ref)
        if u60 then
            u60.Visible = false
            u60:Destroy()

            u60 = nil
        end

        u76()
    end

    local function muteSelfButtonRemove() -- Line: 821; upvalues: u61 (ref), u157 (ref), u76 (ref)
        if u61 then
            u61.Visible = false
            u61:Destroy()

            u61 = nil
        end

        if u157 then
            u157:Disconnect()

            u157 = nil
        end

        u76()
    end

    local function joinVoiceButtonRemove() -- Line: 834; upvalues: u62 (ref), u76 (ref)
        if u62 then
            u62.Visible = false
            u62:Destroy()

            u62 = nil
        end

        u76()
    end

    local function shouldShowJoinVoiceButton()
        -- Line: 843
        -- upvalues: GetFFlagEnableConsoleJoinVoice (upval), u156 (ref), u342 (upval), default (upval)
        local EngineFeature = GetFFlagEnableConsoleJoinVoice()

        if EngineFeature then
            EngineFeature = game:GetEngineFeature("VoiceChatSupported")

            if EngineFeature then
                EngineFeature = not u156

                if EngineFeature then
                    EngineFeature = not u342

                    if EngineFeature then
                        EngineFeature = default:verifyUniverseAndPlaceCanUseVoice()

                        if EngineFeature then
                            EngineFeature = default:ShouldShowJoinVoiceOnDisconnect()

                            if EngineFeature then
                                EngineFeature = false

                                if default:GetVoiceConnectCookie() == "" then
                                    EngineFeature = default:HasSeamlessVoiceFeature("InitialJoinVoice")
                                end
                            end
                        end
                    end
                end
            end
        end

        return EngineFeature
    end

    local function createRow(a1, a2, a3) -- Line: 854; upvalues: Theme (upval), Create (upval); types: a3: boolean?
        local v1
        local v2 = Instance.new(a1)
        v2.Size = UDim2.new(1, 0, 0, 62)
        v2.Position = UDim2.new(0, 0, 0, 0)
        v2.ZIndex = 2
        v2.BackgroundColor3 = Theme.color("PlayerRowFrame")
        v2.BackgroundTransparency = Theme.transparency("PlayerRowFrame")

        Create("UICorner")({CornerRadius = Theme.DefaultCornerRadius, Parent = v2})

        if not a3 then
            v1 = Instance.new("ImageLabel")
        else
            v1 = Instance.new("TextLabel")
            v1.TextColor3 = Color3.new(1, 1, 1)
            v1.TextSize = 24
        end

        v1.Name = "Icon"
        v1.BackgroundTransparency = 1
        v1.Size = UDim2.new(0, 36, 0, 36)
        v1.Position = UDim2.new(0, 12, 0, 12)
        v1.ZIndex = 3
        v1.Parent = v2
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Text = ""
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.Font = Theme.font(Enum.Font.SourceSans, "DisplayName")
        local v3 = a2 and Theme.fontSize(Enum.FontSize.Size36, "DisplayName")
            or Theme.fontSize(Enum.FontSize.Size24, "DisplayName")
        TextLabel.FontSize = v3
        TextLabel.TextColor3 = Color3.new(1, 1, 1)
        TextLabel.BackgroundTransparency = 1
        v3 = a2 and UDim2.new(0, 60, 0.5, -10) or UDim2.new(0, 60, 0.5, 0)
        TextLabel.Position = v3
        TextLabel.Size = UDim2.new(0, 0, 0, 0)
        TextLabel.ZIndex = 3
        TextLabel.Parent = v2

        if a2 then
            local TextLabel_2 = Instance.new("TextLabel")
            TextLabel_2.Text = ""
            TextLabel_2.Name = "SecondRow"
            TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
            TextLabel_2.Font = Theme.font(Enum.Font.SourceSans)
            TextLabel_2.FontSize = Theme.fontSize(Enum.FontSize.Size24, "Username")
            TextLabel_2.TextColor3 = Color3.fromRGB(162, 162, 162)
            TextLabel_2.BackgroundTransparency = 1
            TextLabel_2.Position = UDim2.new(0, 60, 0.5, 12)
            TextLabel_2.Size = UDim2.new(0, 0, 0, 0)
            TextLabel_2.ZIndex = 3
            TextLabel_2.Parent = v2
        end

        return v2
    end

    local function u167()
        -- Line: 913
        -- upvalues: createRow (val), u156 (ref), GetFFlagEnableConsoleJoinVoice (upval)
        -- upvalues: shouldShowJoinVoiceButton (val), u237 (upval), Theme (upval), u20 (val), RobloxLocaleId (val)
        -- upvalues: Constants_2 (upval), uiblox (upval), BuilderIcons (upval), Utility (upval)
        local u4 = createRow("ImageButton", nil, true)
        u4.Size = UDim2.new(1, 0, 0, 52)
        local TextLabel = u4.TextLabel
        local Icon = u4.Icon

        if u156 or GetFFlagEnableConsoleJoinVoice() and shouldShowJoinVoiceButton() then
            u4.Size = u237
            TextLabel.Size = UDim2.new(1, -60, 0, 0)
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
            u4.AnchorPoint = Vector2.new(0, 0)
        end

        TextLabel.Font = Theme.font(Enum.Font.SourceSansSemibold, "Semibold")
        TextLabel.AutoLocalize = false
        TextLabel.Text = u20[RobloxLocaleId]:Format(Constants_2.InviteFriendsLocalizedKey)
        Icon.AnchorPoint = Vector2.new(0, 0.5)
        Icon.Position = UDim2.new(0, 18, 0.5, 0)
        local v1 = uiblox["icons/actions/friends/friendInvite"]
        local v2 = if not v1 then
            Theme.Images["icons/actions/friends/friendInvite"]
        else
            uiblox["icons/actions/friends/friendInvite"]

        if v2 then
            if not v1 then
                Icon.Image = v2.Image
                Icon.ImageRectOffset = v2.ImageRectOffset
                Icon.ImageRectSize = v2.ImageRectSize
            else
                Icon.Text = v2.name
                Icon.FontFace = BuilderIcons.Font[v2.variant]
            end
        end

        local function setIsHighlighted(a1) -- Line: 947; upvalues: u4 (val)
            if a1 then
                u4.ImageTransparency = 0.65
                return
            end

            u4.ImageTransparency = 0.85
        end

        u4.InputBegan:Connect(function() -- Line: 955; upvalues: u4 (val)
            u4.ImageTransparency = 0.65
        end)

        u4.InputEnded:Connect(function() -- Line: 958; upvalues: u4 (val)
            u4.ImageTransparency = 0.85
        end)

        u4.Activated:Connect(function() -- Line: 961; upvalues: u4 (val)
            u4.ImageTransparency = 0.85
        end)

        u4.TouchPan:Connect(function(a1, a2) -- Line: 964; upvalues: u4 (val)
            if 20 < (math.abs(a2.Y)) then
                u4.ImageTransparency = 0.85
            end
        end)

        u4.SelectionGained:connect(function() -- Line: 970; upvalues: u4 (val)
            u4.ImageTransparency = 0.65
        end)

        u4.SelectionLost:connect(function() -- Line: 973; upvalues: u4 (val)
            u4.ImageTransparency = 0.85
        end)

        u4.SelectionImageObject = u4:Clone()
        Utility:MakeFocusState(u4, "utility-focus-state-sharegame")

        return u4
    end

    local function u170()
        -- Line: 984
        -- upvalues: createRow (val), u59 (ref), Theme (upval), RobloxTranslator (upval), default (upval)
        -- upvalues: Utility (upval)
        local ImageButton = createRow("ImageButton")
        ImageButton.Size = UDim2.new(if not u59 then 1 else 0.5, -10, 0, 52)
        ImageButton.Position = UDim2.new(1, 0, 0, 0)
        ImageButton.AnchorPoint = Vector2.new(1, 0)
        local TextLabel = ImageButton.TextLabel
        local Icon = ImageButton.Icon
        TextLabel.Size = UDim2.new(1, -60, 0, 0)
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
        TextLabel.Font = Theme.font(Enum.Font.SourceSansSemibold, "Semibold")
        TextLabel.AutoLocalize = false
        TextLabel.Text = RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.MuteAll")
        Icon.Size = UDim2.new(0, 32, 0, 32)
        Icon.Position = UDim2.new(0, 18, 0, 16)
        Icon.Image = default:GetIcon("UnmuteAll", "Misc")
        Icon.AnchorPoint = Vector2.new(0, 0.5)
        Icon.Position = UDim2.new(0, 18, 0.5, 0)

        local function setIsHighlighted(a1) -- Line: 1004; upvalues: ImageButton (val)
            if a1 then
                ImageButton.ImageTransparency = 0.65
                return
            end

            ImageButton.ImageTransparency = 0.85
        end

        ImageButton.InputBegan:Connect(function() -- Line: 1012; upvalues: ImageButton (val)
            ImageButton.ImageTransparency = 0.65
        end)

        ImageButton.InputEnded:Connect(function() -- Line: 1015; upvalues: ImageButton (val)
            ImageButton.ImageTransparency = 0.85
        end)

        ImageButton.Activated:Connect(function() -- Line: 1018; upvalues: ImageButton (val)
            ImageButton.ImageTransparency = 0.85
        end)

        ImageButton.TouchPan:Connect(function(a1, a2) -- Line: 1021; upvalues: ImageButton (val)
            if 20 < (math.abs(a2.Y)) then
                ImageButton.ImageTransparency = 0.85
            end
        end)

        ImageButton.SelectionGained:connect(function() -- Line: 1027; upvalues: ImageButton (val)
            ImageButton.ImageTransparency = 0.65
        end)

        ImageButton.SelectionLost:connect(function() -- Line: 1030; upvalues: ImageButton (val)
            ImageButton.ImageTransparency = 0.85
        end)

        ImageButton.SelectionImageObject = ImageButton:Clone()
        Utility:MakeFocusState(ImageButton, "utility-focus-state-muteall")

        return ImageButton
    end

    local function u172()
        -- Line: 1041
        -- upvalues: createRow (val), Theme (upval), pollImage (val), Utility (upval), u20 (val), RobloxLocaleId (val)
        -- upvalues: default (upval), u157 (ref), u99 (ref), GetFFlagCleanupMuteSelfButton (upval), u73 (ref), u68 (val)
        -- upvalues: u61 (ref)
        local ImageButton = createRow("ImageButton")
        ImageButton.Name = "MuteSelfButton"
        ImageButton.Size = UDim2.new(0, Theme.ButtonHeight, 0, Theme.ButtonHeight)
        ImageButton.Position = UDim2.new(1, 0, 0, 0)
        ImageButton.AnchorPoint = Vector2.new(1, 0)
        local TextLabel = ImageButton.TextLabel
        local Icon = ImageButton.Icon
        TextLabel.Size = UDim2.new(1, -60, 0, 0)
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
        TextLabel.Font = Theme.font(Enum.Font.SourceSansSemibold, "Semibold")
        TextLabel.AutoLocalize = false
        Icon.Name = "MuteSelfButtonImageLabel"
        Icon.Size = UDim2.new(0, 32, 0, 32)
        Icon.Position = UDim2.new(0, 18, 0, 16)
        Icon.Image = pollImage()
        Icon.AnchorPoint = Vector2.new(0, 0.5)
        Icon.Position = UDim2.new(0, 18, 0.5, 0)

        local function setIsHighlighted(a1) -- Line: 1062; upvalues: ImageButton (val)
            if a1 then
                ImageButton.ImageTransparency = 0.65
                return
            end

            ImageButton.ImageTransparency = 0.85
        end

        ImageButton.InputBegan:Connect(function() -- Line: 1070; upvalues: ImageButton (val)
            ImageButton.ImageTransparency = 0.65
        end)

        ImageButton.InputEnded:Connect(function() -- Line: 1073; upvalues: ImageButton (val)
            ImageButton.ImageTransparency = 0.85
        end)

        ImageButton.Activated:Connect(function() -- Line: 1076; upvalues: ImageButton (val)
            ImageButton.ImageTransparency = 0.85
        end)

        ImageButton.TouchPan:Connect(function(a1, a2) -- Line: 1079; upvalues: ImageButton (val)
            if 20 < (math.abs(a2.Y)) then
                ImageButton.ImageTransparency = 0.85
            end
        end)

        ImageButton.SelectionGained:connect(function() -- Line: 1085; upvalues: ImageButton (val)
            ImageButton.ImageTransparency = 0.65
        end)

        ImageButton.SelectionLost:connect(function() -- Line: 1088; upvalues: ImageButton (val)
            ImageButton.ImageTransparency = 0.85
        end)

        ImageButton.SelectionImageObject = ImageButton:Clone()
        Utility:MakeFocusState(ImageButton, "utility-focus-state-playermute")

        local function updatePlayerMuteText(a1)
            -- Line: 1096
            -- upvalues: TextLabel (val), u20 (upval), RobloxLocaleId (upval)
            TextLabel.Text = u20[RobloxLocaleId]:Format(if not a1 then "CoreScripts.InGameMenu.QuickActions.MuteSelf" else "CoreScripts.InGameMenu.QuickActions.UnmuteSelf")
        end

        local v1 = if not default.localMuted then
            "CoreScripts.InGameMenu.QuickActions.MuteSelf"
        else
            "CoreScripts.InGameMenu.QuickActions.UnmuteSelf"
        TextLabel.Text = u20[RobloxLocaleId]:Format(v1)
        u157 = default.muteChanged.Event:Connect(function(a1)
            -- Line: 1103
            -- upvalues: u99 (upval), GetFFlagCleanupMuteSelfButton (upval), u73 (upval), pollImage (upval)
            -- upvalues: TextLabel (val), u20 (upval), RobloxLocaleId (upval)
            u99 = a1
            local v1 = nil

            if not GetFFlagCleanupMuteSelfButton() or u73 then
                v1 = u73:FindFirstChild("MuteSelfButtonImageLabel", true)
            end

            if v1 then
                v1.Image = pollImage()
            end

            TextLabel.Text = u20[RobloxLocaleId]:Format(if not a1 then "CoreScripts.InGameMenu.QuickActions.MuteSelf" else "CoreScripts.InGameMenu.QuickActions.UnmuteSelf")
        end)

        ImageButton.Activated:Connect(function() -- Line: 1109; upvalues: default (upval), u68 (upval), u99 (upval)
            default:ToggleMic("InGameMenuPlayers")

            if u68 then
                u68:onToggleMuteSelf(u99)
            end
        end)

        if GetFFlagCleanupMuteSelfButton() then
            return ImageButton
        end

        u61 = ImageButton
    end

    local function addMuteButtonExperience()
        -- Line: 1124
        -- upvalues: u342 (upval), GetFFlagCleanupMuteSelfButton (upval), u61 (ref), u172 (ref)
        if u342 then
            return
        end

        if GetFFlagCleanupMuteSelfButton() then
            u61 = u172()
            return
        end

        u172()
    end

    if GetFFlagEnableConsoleJoinVoice() then
        function u178()
            -- Line: 1137
            -- upvalues: createRow (val), u237 (upval), Theme (upval), u276 (upval), u20 (val), RobloxLocaleId (val)
            -- upvalues: uiblox (upval), BuilderIcons (upval), Utility (upval), default (upval), Constants (upval)
            local u4 = createRow("ImageButton", nil, true)
            u4.Size = UDim2.new(1, 0, 0, 52)
            u4.Size = u237
            u4.AnchorPoint = Vector2.new(0, 0)
            local TextLabel = u4.TextLabel
            TextLabel.Size = UDim2.new(1, -60, 0, 0)
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
            TextLabel.Font = Theme.font(Enum.Font.SourceSansSemibold, "Semibold")
            TextLabel.AutoLocalize = false

            if not u276 then
                TextLabel.Text = "Connect Voice Chat"
            else
                TextLabel.Text = u20[RobloxLocaleId]:Format("Feature.SettingsHub.Action.ConnectVoiceChat")
            end

            local Icon = u4.Icon
            Icon.AnchorPoint = Vector2.new(0, 0.5)
            Icon.Position = UDim2.new(0, 18, 0.5, 0)
            local v1 = uiblox["icons/controls/publicAudioJoin"]
            local v2 = if not v1 then
                Theme.Images["icons/controls/publicAudioJoin"]
            else
                uiblox["icons/controls/publicAudioJoin"]

            if v2 then
                if not v1 then
                    Icon.Image = v2.Image
                    Icon.ImageRectOffset = v2.ImageRectOffset
                    Icon.ImageRectSize = v2.ImageRectSize
                else
                    Icon.Text = v2.name
                    Icon.FontFace = BuilderIcons.Font[v2.variant]
                end
            end

            local function setIsHighlighted(a1) -- Line: 1172; upvalues: u4 (val)
                if a1 then
                    u4.ImageTransparency = 0.65
                    return
                end

                u4.ImageTransparency = 0.85
            end

            u4.InputBegan:Connect(function() -- Line: 1180; upvalues: u4 (val)
                u4.ImageTransparency = 0.65
            end)

            u4.InputEnded:Connect(function() -- Line: 1183; upvalues: u4 (val)
                u4.ImageTransparency = 0.85
            end)

            u4.Activated:Connect(function() -- Line: 1186; upvalues: u4 (val)
                u4.ImageTransparency = 0.85
            end)

            u4.TouchPan:Connect(function(a1, a2) -- Line: 1189; upvalues: u4 (val)
                if 20 < (math.abs(a2.Y)) then
                    u4.ImageTransparency = 0.85
                end
            end)

            u4.SelectionGained:connect(function() -- Line: 1195; upvalues: u4 (val)
                u4.ImageTransparency = 0.65
            end)

            u4.SelectionLost:connect(function() -- Line: 1198; upvalues: u4 (val)
                u4.ImageTransparency = 0.85
            end)

            u4.SelectionImageObject = u4:Clone()
            Utility:MakeFocusState(u4, "utility-focus-state-joinVoice")

            u4.Activated:Connect(function() -- Line: 1206; upvalues: default (upval), Constants (upval)
                default.pendingConnectionSource = Constants.VOICE_CONNECTION_SOURCE.SETTINGS_TOGGLE_ON
                default:JoinVoice()
            end)

            return u4
        end
    end

    local function addJoinVoiceButton()
        -- Line: 1215
        -- upvalues: shouldShowJoinVoiceButton (val), u62 (ref), u178 (ref)
        if shouldShowJoinVoiceButton() and not u62 then
            u62 = u178()
        end
    end

    local function createInspectButtonImage(a1) -- Line: 1223; upvalues: Utility (upval), Theme (upval)
        return (Utility:MakeStyledImageButton("InspectButton", "icons/actions/zoomIn", UDim2.new(0, Theme.ButtonHeight, 0, Theme.ButtonHeight), UDim2.new(0, 28, 0, 28), a1))
    end

    local function resizeInspectButton(a1, a2, a3, a4)
        -- Line: 1234
        -- upvalues: RbxAnalyticsService (upval), Constants_2 (upval), u8 (val), GuiService (upval), Utility (upval)
        -- upvalues: Theme (upval)
        local Inspect = a1:FindFirstChild("Inspect")

        if Inspect and a3 == a4 then
            return
        end

        if Inspect then
            Inspect:Destroy()
        end

        local v1 = Utility:MakeStyledImageButton(
            "InspectButton",
            "icons/actions/zoomIn",
            UDim2.new(0, Theme.ButtonHeight, 0, Theme.ButtonHeight),
            UDim2.new(0, 28, 0, 28),
            function()
                -- Line: 1244
                -- upvalues: RbxAnalyticsService (upval), Constants_2 (upval), u8 (upval), GuiService (upval), a2 (val)
                RbxAnalyticsService:SetRBXEventStream(
                    Constants_2.AnalyticsTargetName,
                    Constants_2.AnalyticsExamineAvatarName,
                    Constants_2.AnalyticsMenuActionName,
                    {
                        playsessionid = u8.playSessionId,
                        universeid = tostring(game.GameId),
                    }
                )

                GuiService:InspectPlayerFromUserIdWithCtx(a2.UserId, "escapeMenu")
                u8.HubRef:SetVisibility(false)
            end
        )
        v1.Name = "Inspect"
        v1.LayoutOrder = 2
        v1.Selectable = true
        v1.Parent = a1
        local v2 = "utility-focus-state" .. "-inspect-" .. a2.Name

        Utility:MakeFocusState(v1, v2)
    end

    local function resizePlatformName(a1, a2, a3)
        -- Line: 1267
        -- upvalues: err (upval), Utility (upval), Theme (upval), Create (upval)
        local PlatformNameContainer = a1:FindFirstChild("PlatformNameContainer")

        if PlatformNameContainer then
            PlatformNameContainer:Destroy()
        end

        if a2 == nil then
            return
        end

        local v1 = Instance.new("Frame")
        v1.Name = "PlatformNameContainer"
        v1.BackgroundTransparency = 1
        v1.ZIndex = 3
        v1.Position = UDim2.new(0, 0, 0, 0)
        v1.Size = UDim2.new(0, 0, 1, 0)
        v1.AutomaticSize = Enum.AutomaticSize.X
        v1.Selectable = false
        v1.LayoutOrder = -1
        v1.Parent = a1
        local v2 = nil

        if game:GetEngineFeature("PlatformFriendsService")
            and game:GetEngineFeature("PlatformFriendsProfile")
            and err
            and err:IsProfileEnabled()
            and a3
            and a3 ~= "" then
            function v2() -- Line: 1300; upvalues: err (upval), a3 (val)
                err:ShowProfile(a3)
            end
        end

        local v3, v4 = Utility:MakeStyledButton("consoleNameContainer", a2, UDim2.new(0, 0, 0, Theme.ButtonHeight), v2)
        v3.AnchorPoint = Vector2.new(0, 0.5)
        v3.Position = UDim2.fromScale(0, 0.5)
        v3.AutomaticSize = Enum.AutomaticSize.X
        v3.Parent = v1
        v4.Size = UDim2.fromScale(0, 1)
        v4.AutoLocalize = false
        v4.TextSize = Theme.platformNameTextSize
        v4.TextScaled = false
        v4.TextWrapped = false
        v4.AutomaticSize = Enum.AutomaticSize.X
        local v5 = Create("ImageLabel")({
            Name = "iconLabel",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = "rbxasset://textures/ui/Shell/Icons/PlatformLogo@3x.png",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = Theme.platformNameIconSize,
            ImageColor3 = Color3.new(1, 1, 1),
        })
        v5.Parent = v3
        local UIListLayout = Create("UIListLayout")
        local v6 = {
            Name = "PLatformNameUIListLayout",
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 12),
        }
        UIListLayout(v6).Parent = v3
        v5.LayoutOrder = 1
        v4.LayoutOrder = 2

        Create("UIPadding")({PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), Parent = v3})

        return v1
    end

    local function u188()
        -- Line: 1362
        -- upvalues: createRow (val), GetFFlagLuaAppEnableOpenTypeSupport (upval), OpenTypeSupport (upval)
        -- upvalues: GuiService (upval)
        local u3 = createRow("ImageLabel", true)
        u3.TextLabel.Name = "DisplayNameLabel"
        u3.SecondRow.Name = "NameLabel"
        u3.Selectable = false
        u3.SelectionGroup = true

        if GetFFlagLuaAppEnableOpenTypeSupport() then
            u3.NameLabel.OpenTypeFeatures = OpenTypeSupport:getUserNameStylisticAlternative()
        end

        local Frame = Instance.new("Frame")
        Frame.Name = "RightSideButtons"
        Frame.BackgroundTransparency = 1
        Frame.ZIndex = 2
        Frame.Position = UDim2.new(0, 0, 0, 0)
        Frame.Size = UDim2.new(1, -12, 1, 0)
        Frame.Parent = u3

        local function v1(a1) -- Line: 1381; upvalues: u3 (val), GuiService (upval), Frame (val)
            if u3 then
                if GuiService.SelectedCoreObject
                    and GuiService.SelectedCoreObject ~= a1
                    and GuiService.SelectedCoreObject.Parent == Frame then
                    u3.ImageTransparency = 0.65
                    return
                end

                u3.ImageTransparency = 0.85
            end
        end

        local u37 = nil

        Frame.ChildAdded:connect(function(a1)
            -- Line: 1396
            -- upvalues: u37 (ref), u3 (val), GuiService (upval), Frame (val)
            if a1:IsA("GuiObject") then
                if u37 and a1 ~= u37 then
                    u37:Destroy()

                    u37 = nil
                end

                a1.SelectionGained:connect(function()
                    -- Line: 1402
                    -- upvalues: u3 (upval), GuiService (upval), Frame (upval)
                    if u3 then
                        if GuiService.SelectedCoreObject
                            and GuiService.SelectedCoreObject ~= nil
                            and GuiService.SelectedCoreObject.Parent == Frame then
                            u3.ImageTransparency = 0.65
                            return
                        end

                        u3.ImageTransparency = 0.85
                    end
                end)

                a1.SelectionLost:connect(function()
                    -- Line: 1405
                    -- upvalues: a1 (val), u3 (upval), GuiService (upval), Frame (upval)
                    if u3 then
                        if GuiService.SelectedCoreObject
                            and GuiService.SelectedCoreObject ~= a1
                            and GuiService.SelectedCoreObject.Parent == Frame then
                            u3.ImageTransparency = 0.65
                            return
                        end

                        u3.ImageTransparency = 0.85
                    end
                end)
            end
        end)

        u37 = Instance.new("Frame")
        u37.Selectable = true
        u37.Size = UDim2.new(1, 0, 1, 0)
        u37.BackgroundTransparency = 1
        u37.SelectionImageObject = u37:Clone()
        u37.Parent = Frame
        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.Name = "RightSideListLayout"
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal
        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Padding = UDim.new(0, 12)
        UIListLayout.Parent = Frame

        pcall(function() -- Line: 1427; upvalues: u3 (val)
            u3.NameLabel.Localize = false
            u3.DisplayNameLabel.Localize = false
        end)

        return u3
    end

    local function managePlayerNameCutoff(a1, a2)
        -- Line: 1439
        -- upvalues: u334 (upval), UserProfileStore (upval), isEngineTruncationEnabledForIngameSettings (upval)
        -- upvalues: Utility (upval), u304 (upval), formatUsername (upval)
        local u2 = nil
        local u3 = nil

        local function reportFlagChanged(a1_2, a2_2, a3) -- Line: 1442; upvalues: u2 (ref), a1 (val), a2 (val)
            if a2_2 == "AbsolutePosition" and u2 then
                local v1
                local v2 = a1_2.AbsolutePosition.X - 20
                    - a1.NameLabel.AbsolutePosition.X
                a1.NameLabel.Text = "@" .. a2.Name
                a1.DisplayNameLabel.Text = a2.DisplayName

                if a3 then
                    a1.DisplayNameLabel.Text = a3
                end

                local v3 = utf8.len(a2.DisplayName)

                if a3 then
                    v3 = utf8.len(a3)
                end

                local v4 = a3

                while v2 < a1.NameLabel.TextBounds.X do
                    if not (v3 > 0) then
                        break
                    end

                    if not v4 then
                        v1 = utf8.offset(a2.DisplayName, v3)
                        a1.NameLabel.Text = (string.sub(a2.DisplayName, 1, v1)) .. "..."
                    else
                        v1 = utf8.offset(v4, v3)
                        a1.NameLabel.Text = (string.sub(v4, 1, v1)) .. "..."
                    end

                    v3 = v3 - 1
                end

                v1 = "@" .. a2.Name
                local v5 = string.len(v1)

                while v2 < a1.NameLabel.TextBounds.X do
                    if not (v5 > 0) then
                        break
                    end

                    a1.NameLabel.Text = (string.sub(v1, 1, v5)) .. "..."
                    v5 = v5 - 1
                end
            end
        end

        local function reportFlagChangedWithCombinedName(a1_2, a2_2, a3)
            -- Line: 1476
            -- upvalues: u334 (upval), a2 (val), reportFlagChanged (val), UserProfileStore (upval), a1 (val)
            if u334 and not a2.UserId then
                reportFlagChanged(a1_2, "AbsolutePosition")
                return
            end

            ;(UserProfileStore.get()).fetchNamesByUserIds(
                {(tostring(a2.UserId))},
                function(a1_3) -- Line: 1480; upvalues: a1 (upval), reportFlagChanged (upval), a1_2 (val), a2 (upval)
                    local v1
                    local v2 = a1

                    if (if not v2 then
                        nil
                    else
                        if not v2.Parent then nil else v2:FindFirstChild("DisplayNameLabel"))
                        == nil then
                        return
                    end

                    local data = a1_3.data

                    if #data ~= 0 then
                        local v3 = data[1]

                        if v3 ~= nil then
                            local names = v3.names
                            v2 = if names ~= nil then names.getInExperienceCombinedName(false) else ""
                        else
                            v2 = ""
                        end
                    else
                        v2 = ""
                    end

                    if 0 < (string.len(v2)) and v2 ~= v1.Text then
                        reportFlagChanged(a1_2, "AbsolutePosition", v2)
                        return
                    end

                    if a2.DisplayName ~= v1.Text then
                        reportFlagChanged(a1_2, "AbsolutePosition")
                    end
                end
            )
        end

        if not isEngineTruncationEnabledForIngameSettings() then
            Utility:OnResized(
                a1.NameLabel,
                function(a1_2, a2_2)
                    -- Line: 1500
                    -- upvalues: u2 (ref), Utility (upval), u3 (ref), a1 (val), reportFlagChangedWithCombinedName (val)
                    -- upvalues: a2 (val), u334 (upval), UserProfileStore (upval)
                    if u2 ~= nil and u2 == a2_2 then
                        return
                    end

                    local v1 = a2_2

                    if v1 then
                        local v2 = Utility:IsSmallTouchScreen() and Utility:IsPortrait()
                        v1 = not v2
                    end

                    local v3 = v1
                    u2 = v3

                    if v3 then
                        if u3 == nil then
                            u3 = a1.RightSideButtons.ChildAdded:connect(function(a1)
                                -- Line: 1509
                                -- upvalues: reportFlagChangedWithCombinedName (upval)
                                if a1.Name == "Inspect" then
                                    a1.Changed:connect(function(a1_2)
                                        -- Line: 1511
                                        -- upvalues: reportFlagChangedWithCombinedName (upval), a1 (val)
                                        reportFlagChangedWithCombinedName(a1, "AbsolutePosition")
                                    end)

                                    reportFlagChangedWithCombinedName(a1, "AbsolutePosition")
                                end
                            end)
                        end

                        local Inspect = a1.RightSideButtons:FindFirstChild("Inspect")

                        if not Inspect then
                            return
                        end

                        Inspect.Changed:connect(function(a1)
                            -- Line: 1520
                            -- upvalues: reportFlagChangedWithCombinedName (upval), Inspect (val)
                            reportFlagChangedWithCombinedName(Inspect, a1)
                        end)

                        reportFlagChangedWithCombinedName(Inspect, "AbsolutePosition")

                        return
                    end

                    if not a1:FindFirstChild("NameLabel") then
                        return
                    end

                    a1.NameLabel.Text = "@" .. a2.Name

                    if u334 and not a2.UserId then
                        a1.DisplayNameLabel.Text = a2.DisplayName
                        return
                    end

                    UserProfileStore.get().fetchNamesByUserIds(
                        {(tostring(a2.UserId))},
                        function(a1_2) -- Line: 1534; upvalues: a1 (upval), a2 (upval)
                            local v1
                            local v2 = a1

                            if (if not v2 then
                                nil
                            else
                                if not v2.Parent then nil else v2:FindFirstChild("DisplayNameLabel"))
                                == nil then
                                return
                            end

                            local data = a1_2.data

                            if #data ~= 0 then
                                local v3 = data[1]

                                if v3 ~= nil then
                                    local names = v3.names
                                    v2 = if names ~= nil then
                                        names.getInExperienceCombinedName(false)
                                    else
                                        ""
                                else
                                    v2 = ""
                                end
                            else
                                v2 = ""
                            end

                            if 0 < (string.len(v2)) and v2 ~= v1.Text then
                                v1.Text = v2
                                return
                            end

                            local DisplayName = a2.DisplayName

                            if DisplayName ~= v1.Text then
                                v1.Text = DisplayName
                            end
                        end
                    )
                end
            )
        end

        local function getNearestRightSideButtonXPosition() -- Line: 1554; upvalues: a1 (val)
            local X = nil

            for k, v in pairs(a1.RightSideButtons:GetChildren()) do
                if v:IsA("ImageButton") then
                    if not X or v.AbsolutePosition.X < X then
                        X = v.AbsolutePosition.X
                    end
                end
            end

            return X
        end

        local u16 = nil

        local function rightSideButtonsChanged()
            -- Line: 1569
            -- upvalues: getNearestRightSideButtonXPosition (val), u16 (ref), a1 (val), u304 (upval)
            -- upvalues: formatUsername (upval), a2 (val), u334 (upval), UserProfileStore (upval)
            local v1 = getNearestRightSideButtonXPosition()

            if v1 == u16 then
                return
            end

            u16 = v1
            local v2 = if not v1 then
                UDim2.new(1, -20, 0, 0)
            else
                UDim2.new(0, v1 - a1.NameLabel.AbsolutePosition.X - 20, 0, 0)
            a1.NameLabel.Size = v2
            a1.DisplayNameLabel.Size = v2
            local NameLabel = a1.NameLabel
            local v3 = if not u304 then "@" .. a2.Name else formatUsername(a2.Name)
            NameLabel.Text = v3

            if u334 and not a2.UserId then
                a1.DisplayNameLabel.Text = a2.DisplayName
                return
            end

            ;(UserProfileStore.get()).fetchNamesByUserIds(
                {(tostring(a2.UserId))},
                function(a1_2) -- Line: 1599; upvalues: a1 (upval), a2 (upval)
                    local v1
                    local v2 = a1

                    if (if not v2 then
                        nil
                    else
                        if not v2.Parent then nil else v2:FindFirstChild("DisplayNameLabel"))
                        == nil then
                        return
                    end

                    local data = a1_2.data

                    if #data ~= 0 then
                        local v3 = data[1]

                        if v3 ~= nil then
                            local names = v3.names
                            v2 = if names ~= nil then names.getInExperienceCombinedName(false) else ""
                        else
                            v2 = ""
                        end
                    else
                        v2 = ""
                    end

                    if 0 < (string.len(v2)) and v2 ~= v1.Text then
                        v1.Text = v2
                        return
                    end

                    local DisplayName = a2.DisplayName

                    if DisplayName ~= v1.Text then
                        v1.Text = DisplayName
                    end
                end
            )
        end

        if isEngineTruncationEnabledForIngameSettings() then
            u3 = (a1.RightSideButtons.ChildAdded:connect(function(a1)
                -- Line: 1618
                -- upvalues: rightSideButtonsChanged (val)
                rightSideButtonsChanged()
                ;(a1:GetPropertyChangedSignal("AbsolutePosition")):Connect(rightSideButtonsChanged)
            end))
            rightSideButtonsChanged()
        end
    end

    local function canShareCurrentGame() -- Line: 1627; upvalues: LocalPlayer (upval)
        return 0 < LocalPlayer.UserId
    end

    local u192 = nil
    local u193 = {}
    local u194 = {}
    local u195 = false

    local function updateAllMuteButtons()
        -- Line: 1637
        -- upvalues: u60 (ref), default (upval), Players (upval), u193 (val), muteButtonUpdate (val), u100 (ref)
        -- upvalues: RobloxTranslator (upval)
        local v1, v2

        if not u60 or not default.voiceUIVisible then
            return
        end

        local v3 = true

        for i, v in ipairs((Players:GetPlayers())) do
            v1 = u193[v.Name]

            if v and v1 then
                v2 = default.participants[tostring(v.UserId)]

                if v2 and not v2.isMutedLocally then
                    v3 = false
                end

                muteButtonUpdate(v1, v2)
            end
        end

        u100 = not not v3
        local v4 = u100 and RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.UnmuteAll")
            or RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.MuteAll")

        if u60 and u60:FindFirstChild("TextLabel") then
            u60.TextLabel.Text = v4
            local v5 = if not u100 then "UnmuteAll" else "MuteAll"
            u60.Icon.Image = default:GetIcon(v5, "Misc")
        end
    end

    local function destroyAllUserMuteButtons()
        -- Line: 1680
        -- upvalues: Players (upval), u193 (val), GuiService (upval), UserInputService (upval), u59 (ref)
        local MuteStatusButton, RightSideButtons, v1
        local v2 = Players:GetPlayers()
        local v3 = nil
        local v4 = nil

        for i, j in v2, v3, v4 do
            v1 = u193[j.Name]

            if v1 then
                RightSideButtons = v1:FindFirstChild("RightSideButtons")

                if RightSideButtons then
                    MuteStatusButton = RightSideButtons:FindFirstChild("MuteStatusButton")

                    if MuteStatusButton then
                        if GuiService.SelectedCoreObject == MuteStatusButton then
                            if not UserInputService.GamepadEnabled then
                                GuiService.SelectedCoreObject = nil
                            else
                                GuiService.SelectedCoreObject = u59
                            end
                        end

                        MuteStatusButton:Destroy()
                    end
                end
            end
        end
    end

    local function u204(a1)
        -- Line: 1703
        -- upvalues: u8 (val), FFlagIEMTabFocusNav (upval), u192 (ref), Players (upval), u342 (upval)
        -- upvalues: LocalPlayer (upval), Utility (upval), u156 (ref), u60 (ref), default (upval)
        -- upvalues: FFlagHidePeoplePageInviteFriends (upval), FFlagAddInviteFriendsIntegration (upval)
        -- upvalues: isSideSheetEnabled (upval), u59 (ref), RunService (upval), u73 (ref), Create (upval), u74 (ref)
        -- upvalues: u237 (upval), GameInviteAnalyticsManager (upval), u167 (ref)
        -- upvalues: GetFFlagEnableConsoleJoinVoice (upval), shouldShowJoinVoiceButton (val), u62 (ref), u178 (ref)
        -- upvalues: u76 (ref), GuiService (upval), u193 (val), u194 (val), u188 (ref), muteButtonUpdate (val)
        -- upvalues: SocialUtil (upval), u304 (upval), formatUsername (upval)
        -- upvalues: isEngineTruncationEnabledForIngameSettings (upval), managePlayerNameCutoff (val)
        -- upvalues: friendStatusCreate (val), resizeFriendButton (val), resizeBlockButton (ref)
        -- upvalues: resizeInspectButton (val), reportAbuseButtonCreate (val), u170 (ref), u100 (ref)
        -- upvalues: RobloxTranslator (upval), GetFFlagVoiceChatUILogging (upval), u164 (upval), u68 (val)
        -- upvalues: Constants (upval), updateAllMuteButtons (val), u310 (upval), u334 (upval), Cryo (upval)
        -- upvalues: UserProfileStore (upval), resizePlatformName (val), FFlagUserProfilePlatformProfile (upval)
        -- upvalues: u195 (ref), GetFFlagCleanupMuteSelfButton (upval), pollImage (val), UserInputService (upval)
        -- upvalues: u316 (upval)
        local NameLabel, RightSideButtons, RightSideButtons_2, v1, v2
        u8.LastSelectableObjects = {}

        if FFlagIEMTabFocusNav and not u8.ButtonsContainer.Visible then
            u8.FirstSelectableObjects = {}
        end

        u192 = Players:GetPlayers()

        if not u342 then
            table.sort(
                u192,
                function(a1, a2) -- Line: 1724
                    return (a1.Name:lower()) < a2.Name:lower()
                end
            )
        else
            table.sort(
                u192,
                function(a1, a2) -- Line: 1711; upvalues: LocalPlayer (upval)
                    local v1 = a1.Name:lower()
                    local v2 = a2.Name:lower()

                    if a1 == LocalPlayer then
                        v1 = " "
                    end

                    if a2 == LocalPlayer then
                        v2 = " "
                    end

                    return v1 < v2
                end
            )
        end

        local v3 = 20

        if Utility:IsSmallTouchScreen() or Utility:IsPortrait() then
            v3 = 85
        end

        local voiceUIVisible = u156 and not u60 and default.voiceUIVisible
        local v4 = FFlagHidePeoplePageInviteFriends
            and FFlagAddInviteFriendsIntegration and isSideSheetEnabled
        local v5 = 0 < LocalPlayer.UserId
            and not u59 and not RunService:IsStudio() and not v4

        if v5 then
            if not u73 then
                u73 = Create("Frame")({
                    Name = "Holder",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Parent = u8.Page,
                })
                u74 = Create("UIListLayout")({
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 20),
                    Parent = u73,
                })
            end
        elseif voiceUIVisible and not u73 then
            u73 = Create("Frame")({
                Name = "Holder",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = u8.Page,
            })
            u74 = Create("UIListLayout")({
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 20),
                Parent = u73,
            })
        end

        local function layoutMuteAll()
            -- Line: 1765
            -- upvalues: u73 (upval), Create (upval), u8 (upval), u59 (upval), u237 (upval), u60 (upval)
            if not u73 then
                u73 = Create("Frame")({
                    Name = "Holder",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, 52),
                    Parent = u8.Page,
                })
            end

            u59.Parent = u73
            u59.Size = u237
            u60.Parent = u73
        end

        local v6 = not RunService:IsStudio()

        if 0 < LocalPlayer.UserId and not u59 and v6 and not v4 then
            local u112 = GameInviteAnalyticsManager:withButtonName(GameInviteAnalyticsManager.ButtonName.SettingsHub)
            u59 = u167()

            u59.Activated:connect(function() -- Line: 1789; upvalues: u112 (val), u8 (upval)
                u112:inputShareGameEntryPoint()
                u8.HubRef:InviteToGame()
            end)

            u59.LayoutOrder = 1

            if not voiceUIVisible then
                u59.Parent = u8.Page
            else
                u59.Parent = u73
            end
        end

        if GetFFlagEnableConsoleJoinVoice() and shouldShowJoinVoiceButton() then
            if shouldShowJoinVoiceButton() and not u62 then
                u62 = u178()
            end

            u76()
        end

        if FFlagIEMTabFocusNav then
            local v7

            if voiceUIVisible then
                v7 = u60
                table.insert(u8.FirstSelectableObjects, v7)
            end

            if v5 then
                v7 = u59
                table.insert(u8.FirstSelectableObjects, v7)
            end

            if voiceUIVisible or v5 then
                u8.FirstSelectableObjectsUpdated:fire()
            end
        end

        local InspectMenuEnabled = GuiService:GetInspectMenuEnabled()
        local v8 = #u192

        for i = 1, v8 do
            local u183 = u192[i]
            local u200 = u193[u183.Name]

            if u183 then
                u194[u183.Name] = true

                if not u200 or not u200.Parent then
                    u200 = u188((i - 1) * 80 + v3)
                    u200.Parent = u8.Page
                    u193[u183.Name] = u200
                end

                u200.Name = "PlayerLabel" .. u183.Name

                if u156 then
                    v1 = default.participants[tostring(u183.UserId)]
                    muteButtonUpdate(u200, v1)
                end

                v1 = SocialUtil.GetPlayerImage(math.max(1, u183.UserId), Enum.ThumbnailSize.Size100x100, Enum.ThumbnailType.AvatarThumbnail)
                u200.Icon.Image = v1
                NameLabel = u200.NameLabel
                v2 = if not u304 then "@" .. u183.Name else formatUsername(u183.Name)
                NameLabel.Text = v2
                u200.ImageTransparency = 0.85
                u200.LayoutOrder = i + 1

                if isEngineTruncationEnabledForIngameSettings() then
                    u200.NameLabel.TextTruncate = Enum.TextTruncate.AtEnd
                    u200.DisplayNameLabel.TextTruncate = Enum.TextTruncate.AtEnd
                end

                managePlayerNameCutoff(u200, u183)
                friendStatusCreate(u200, u183)

                local u267 = nil
                Utility:OnResized(
                    u200,
                    function(a1, a2)
                        -- Line: 1871
                        -- upvalues: u200 (ref), Utility (upval), resizeFriendButton (upval), u183 (val), u267 (ref)
                        -- upvalues: resizeBlockButton (upval), InspectMenuEnabled (val), resizeInspectButton (upval)
                        local RightSideButtons = u200:FindFirstChild("RightSideButtons")
                        local DisplayNameLabel = u200:FindFirstChild("DisplayNameLabel")
                        local NameLabel = u200:FindFirstChild("NameLabel")
                        local RightSideListLayout = RightSideButtons
                            and RightSideButtons:FindFirstChild("RightSideListLayout")
                        local v1 = Utility:IsSmallTouchScreen() and Utility:IsPortrait()

                        if not v1 then
                            u200.Size = UDim2.new(1, 0, 0, 62)

                            if DisplayNameLabel then
                                if not NameLabel then
                                    DisplayNameLabel.Position = UDim2.new(0, 60, 0.5, 0)
                                else
                                    DisplayNameLabel.Position = UDim2.new(0, 60, 0.5, -10)
                                    NameLabel.Position = UDim2.new(0, 60, 0.5, 12)
                                end
                            end

                            if RightSideButtons then
                                RightSideButtons.Position = UDim2.new(0, 0, 0, 0)
                                RightSideButtons.Size = UDim2.new(1, -12, 1, 0)
                            end

                            if RightSideListLayout then
                                RightSideListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
                                RightSideListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
                            end
                        else
                            u200.Size = UDim2.new(1, 0, 0, 105)

                            if DisplayNameLabel then
                                if not NameLabel then
                                    DisplayNameLabel.Position = UDim2.new(0, 60, 0.275, 0)
                                else
                                    DisplayNameLabel.Position = UDim2.new(0, 60, 0.275, -10)
                                    NameLabel.Position = UDim2.new(0, 60, 0.275, 12)
                                end
                            end

                            if RightSideButtons then
                                RightSideButtons.Position = UDim2.new(0, 57, 0, -2)
                                RightSideButtons.Size = UDim2.new(1, -12, 0.99, -8)
                            end

                            if RightSideListLayout then
                                RightSideListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
                                RightSideListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
                            end
                        end

                        if RightSideButtons then
                            resizeFriendButton(RightSideButtons, u183, a2, u267)
                            resizeBlockButton(RightSideButtons, u183, a2, u267)

                            if InspectMenuEnabled then
                                resizeInspectButton(RightSideButtons, u183, a2, u267)
                            end

                            u267 = a2
                        end
                    end
                )

                reportAbuseButtonCreate(u200, u183)

                if i == #u192 then
                    RightSideButtons = u200:FindFirstChild("RightSideButtons")

                    if RightSideButtons then
                        for j, k in RightSideButtons:GetChildren() do
                            if k:IsA("ImageButton") then
                                table.insert(u8.LastSelectableObjects, k)
                            end
                        end

                        u8.LastSelectableObjectsUpdated:fire()
                    end
                end

                if FFlagIEMTabFocusNav and i == 1 and #u8.FirstSelectableObjects == 0 then
                    RightSideButtons_2 = u200:FindFirstChild("RightSideButtons")

                    if RightSideButtons_2 then
                        for n, m in RightSideButtons_2:GetChildren() do
                            if m:IsA("ImageButton") then
                                table.insert(u8.FirstSelectableObjects, m)
                            end
                        end

                        u8.FirstSelectableObjectsUpdated:fire()
                    end
                end
            end
        end

        if voiceUIVisible then
            u60 = u170()
            u60.Activated:connect(function()
                -- Line: 1970
                -- upvalues: u100 (upval), RobloxTranslator (upval), u60 (upval), default (upval)
                -- upvalues: GetFFlagVoiceChatUILogging (upval), u164 (upval), u68 (upval), Constants (upval)
                -- upvalues: updateAllMuteButtons (upval)
                u100 = not u100
                local v1 = u100 and RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.UnmuteAll")
                    or RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.MuteAll")
                u60.TextLabel.Text = v1
                local v2 = if not u100 then "UnmuteAll" else "MuteAll"
                u60.Icon.Image = default:GetIcon(v2, "Misc")

                if GetFFlagVoiceChatUILogging() then
                    u164:debug("{} all players", if not u100 then "Unmuting" else "Muting")
                end

                if u68 then
                    u68:onToggleMuteAll(u100)
                end

                default:MuteAll(u100, Constants.VOICE_CONTEXT_TYPE.IN_GAME_MENU)
                updateAllMuteButtons()
            end)

            u60.LayoutOrder = 1

            if not (if not u310 then true else u59 ~= nil) then
                u60.Parent = u73
            else
                layoutMuteAll()
            end

            u76()
        end

        for i2, v in ipairs(u192) do
            u193[v.Name].DisplayNameLabel.Text = v.DisplayName
        end

        ;(UserProfileStore.get()).fetchNamesByUserIds(
            if not u334 then
                Cryo.List.filter(
                    u192,
                    function(a1) -- Line: 2012
                        return (tostring(a1.UserId))
                    end
                )
            else
                Cryo.List.filterMap(
                    u192,
                    function(a1) -- Line: 2004
                        if not a1.UserId then
                            return nil
                        end

                        return (tostring(a1.UserId))
                    end
                ),
            function(a1) -- Line: 2021; upvalues: u193 (upval), resizePlatformName (upval)
                local RightSideButtons, v1, v2, v3, v4
                local v5 = nil
                local v6 = nil

                for i, j in a1.data, v5, v6 do
                    v2 = j.names.getUsername(false)
                    v3 = u193[v2]

                    if v3 then
                        v4 = j.names.getInExperienceCombinedName(false)

                        if 0 < (string.len(v4)) and v4 ~= v3.DisplayNameLabel.Text then
                            v3.DisplayNameLabel.Text = v4
                        end

                        RightSideButtons = v3:FindFirstChild("RightSideButtons")
                        v1 = nil

                        if j.names.getPlatformName(false) ~= "" then
                            v1 = j.names.getPlatformName(false)
                        end

                        if not game:GetEngineFeature("PlatformFriendsService")
                            or not game:GetEngineFeature("PlatformFriendsProfile") then
                            resizePlatformName(RightSideButtons, v1)
                        else
                            resizePlatformName(RightSideButtons, v1, j.getPlatformProfileId(false))
                        end
                    end
                end
            end,
            FFlagUserProfilePlatformProfile
        )

        local u507 = 0

        if u156 and not u195 then
            u164:debug("Setting Up Playerlist Mic Update Renderstep Hook")

            RunService:BindToRenderStep(
                "player-list-mute-update",
                Enum.RenderPriority.Last.Value,
                function()
                    -- Line: 2053
                    -- upvalues: u507 (ref), updateAllMuteButtons (upval), GetFFlagCleanupMuteSelfButton (upval)
                    -- upvalues: u73 (upval), pollImage (upval)
                    u507 = u507 + 1

                    if u507 % 3 == 0 then
                        updateAllMuteButtons()

                        local v1 = nil

                        if not GetFFlagCleanupMuteSelfButton() or u73 then
                            v1 = u73:FindFirstChild("MuteSelfButtonImageLabel", true)
                        end

                        if not v1 then
                            return
                        end

                        v1.Image = pollImage()
                    end
                end
            )

            u195 = true
        end

        for k2, i5 in pairs(u193) do
            if not u194[k2] then
                i5:Destroy()

                u193[k2] = nil
            end
        end

        if UserInputService.GamepadEnabled then
            if not FFlagIEMTabFocusNav or not GuiService.SelectedCoreObject then
                if not GetFFlagCleanupMuteSelfButton() then
                    GuiService.SelectedCoreObject = u59
                else
                    pcall(function()
                        -- Line: 2073
                        -- upvalues: u316 (upval), u8 (upval), GuiService (upval), u59 (upval)
                        if not u316 then
                            GuiService.SelectedCoreObject = u59
                            return
                        end

                        if not u8.Active then
                            return
                        end

                        GuiService.SelectedCoreObject = u59
                    end)
                end
            end
        end

        Utility:OnResized(
            "MenuPlayerListExtraPageSize",
            function(a1, a2) -- Line: 2087; upvalues: Utility (upval), u192 (upval), u8 (upval)
                local v1 = 20

                if Utility:IsSmallTouchScreen() or Utility:IsPortrait() then
                    v1 = 85
                end

                local v2 = #u192 + 1
                local v3 = Utility:IsSmallTouchScreen() and Utility:IsPortrait()

                if v3 then
                    u8.Page.Size = UDim2.new(1, 0, 0, v1 + v2 * 123 - 5)
                    return
                end

                u8.Page.Size = UDim2.new(1, 0, 0, v1 + v2 * 80 - 5)
            end
        )
    end

    if game:GetEngineFeature("VoiceChatSupported") and not u156 then
        ((default:asyncInit()):andThen(function()
            -- Line: 2113
            -- upvalues: u156 (ref), default (upval), u342 (upval), GetFFlagCleanupMuteSelfButton (upval), u61 (ref)
            -- upvalues: u172 (ref), updateAllMuteButtons (val), u63 (val), u60 (ref), u76 (ref), u157 (ref)
            -- upvalues: GetFFlagEnableConsoleJoinVoice (upval), u62 (ref), u204 (val), u114 (val)
            -- upvalues: destroyAllUserMuteButtons (val)
            u156 = true
            default:SetupParticipantListeners()

            if not u342 then
                if not GetFFlagCleanupMuteSelfButton() then
                    u172()
                else
                    u61 = u172()
                end
            end

            default.participantsUpdate.Event:Connect(function() -- Line: 2118; upvalues: updateAllMuteButtons (upval)
                updateAllMuteButtons()
            end)

            default.participantLeft.Event:Connect(function(a1, a2)
                -- Line: 2121
                -- upvalues: updateAllMuteButtons (upval), u63 (upval)
                updateAllMuteButtons()

                u63[a2] = nil
            end)

            ;(default:getService()).StateChanged:Connect(function(a1, a2)
                -- Line: 2126
                -- upvalues: u60 (upval), u76 (upval), u61 (upval), u157 (upval), GetFFlagEnableConsoleJoinVoice (upval)
                -- upvalues: u62 (upval), u156 (upval), u204 (upval)
                if a2 ~= Enum.VoiceChatState.Ended then
                    if a2 == Enum.VoiceChatState.Joined and u156 == false then
                        u156 = true

                        if GetFFlagEnableConsoleJoinVoice() then
                            if u62 then
                                u62.Visible = false
                                u62:Destroy()

                                u62 = nil
                            end

                            u76()
                        end

                        u204()
                    end

                    return
                end

                if u60 then
                    u60.Visible = false
                    u60:Destroy()

                    u60 = nil
                end

                u76()

                if u61 then
                    u61.Visible = false
                    u61:Destroy()

                    u61 = nil
                end

                if u157 then
                    u157:Disconnect()

                    u157 = nil
                end

                u76()

                if GetFFlagEnableConsoleJoinVoice() then
                    if u62 then
                        u62.Visible = false
                        u62:Destroy()

                        u62 = nil
                    end

                    u76()
                end

                u156 = false
            end)

            if not GetFFlagCleanupMuteSelfButton() then
                u204()
            end

            default.showVoiceUI.Event:Connect(function()
                -- Line: 2150
                -- upvalues: GetFFlagCleanupMuteSelfButton (upval), u61 (upval), u342 (upval), u172 (upval)
                -- upvalues: u114 (upval), GetFFlagEnableConsoleJoinVoice (upval), u62 (upval), u76 (upval)
                -- upvalues: u204 (upval)
                if not GetFFlagCleanupMuteSelfButton() then
                    if not u114:FindFirstChild("MuteSelfButton", true) and not u342 then
                        if not GetFFlagCleanupMuteSelfButton() then
                            u172()
                        else
                            u61 = u172()
                        end
                    end
                elseif not u61 and not u342 then
                    if not GetFFlagCleanupMuteSelfButton() then
                        u172()
                    else
                        u61 = u172()
                    end
                end

                if GetFFlagEnableConsoleJoinVoice() then
                    if u62 then
                        u62.Visible = false
                        u62:Destroy()

                        u62 = nil
                    end

                    u76()
                end

                u204()
            end)

            default.hideVoiceUI.Event:Connect(function()
                -- Line: 2165
                -- upvalues: u60 (upval), u76 (upval), u61 (upval), u157 (upval), destroyAllUserMuteButtons (upval)
                -- upvalues: u204 (upval), u114 (upval)
                if u60 then
                    if u60 then
                        u60.Visible = false
                        u60:Destroy()

                        u60 = nil
                    end

                    u76()
                end

                if u61 then
                    u61.Visible = false
                    u61:Destroy()

                    u61 = nil
                end

                if u157 then
                    u157:Disconnect()

                    u157 = nil
                end

                u76()
                destroyAllUserMuteButtons()
                u204()

                local PlayerMuteButtonButton = u114:FindFirstChild("PlayerMuteButtonButton", true)

                if PlayerMuteButtonButton then
                    PlayerMuteButtonButton:Destroy()
                end
            end)

            default.muteAllChanged.Event:Connect(function() -- Line: 2174; upvalues: updateAllMuteButtons (upval)
                updateAllMuteButtons()
            end)
        end)):catch(function(a1) -- Line: 2178; upvalues: GetFFlagVoiceChatUILogging (upval), u164 (upval)
            if GetFFlagVoiceChatUILogging() then
                u164:warning("Failed to init VoiceChatServiceManager")
            end
        end)
    end

    u8.Displayed.Event:connect(u204)

    u8.Hidden.Event:connect(function() -- Line: 2103; upvalues: u195 (ref), u164 (upval), RunService (upval)
        if u195 then
            u164:debug("Unbinding Playerlist Mic Update Renderstep Hook")

            u195 = false
            RunService:UnbindFromRenderStep("player-list-mute-update")
        end
    end)

    Players.PlayerRemoving:Connect(function(a1)
        -- Line: 2188
        -- upvalues: u194 (val), u193 (val), GuiService (upval), UserInputService (upval), u59 (ref)
        -- upvalues: GetFFlagDestroyPlayerCardOnLeave (upval)
        u194[a1.Name] = nil
        local v1 = u193[a1.Name]

        if not v1 then
            return
        end

        local RightSideButtons = v1:FindFirstChild("RightSideButtons")

        if not RightSideButtons then
            return
        end

        local FriendStatus = RightSideButtons:FindFirstChild("FriendStatus")

        if FriendStatus then
            if GuiService.SelectedCoreObject == FriendStatus then
                if not UserInputService.GamepadEnabled then
                    GuiService.SelectedCoreObject = nil
                else
                    GuiService.SelectedCoreObject = u59
                end
            end

            FriendStatus:Destroy()
        end

        local ReportPlayer = RightSideButtons:FindFirstChild("ReportPlayer")

        if ReportPlayer then
            if GuiService.SelectedCoreObject == ReportPlayer then
                if not UserInputService.GamepadEnabled then
                    GuiService.SelectedCoreObject = nil
                else
                    GuiService.SelectedCoreObject = u59
                end
            end

            ReportPlayer:Destroy()
        end

        local MuteStatusButton = RightSideButtons:FindFirstChild("MuteStatusButton")

        if MuteStatusButton then
            if GuiService.SelectedCoreObject == MuteStatusButton then
                if not UserInputService.GamepadEnabled then
                    GuiService.SelectedCoreObject = nil
                else
                    GuiService.SelectedCoreObject = u59
                end
            end

            MuteStatusButton:Destroy()
        end

        local BlockButton = RightSideButtons:FindFirstChild("BlockButton")

        if BlockButton then
            if GuiService.SelectedCoreObject == BlockButton then
                if not UserInputService.GamepadEnabled then
                    GuiService.SelectedCoreObject = nil
                else
                    GuiService.SelectedCoreObject = u59
                end
            end

            BlockButton:Destroy()
        end

        local Inspect = RightSideButtons:FindFirstChild("Inspect")

        if Inspect then
            if GuiService.SelectedCoreObject == Inspect then
                GuiService.SelectedCoreObject = nil
            end

            Inspect:Destroy()
        end

        if GetFFlagDestroyPlayerCardOnLeave() then
            u193[a1.Name] = nil
            v1:Destroy()
        end
    end)

    local function removeInspectButtons() -- Line: 2265; upvalues: u193 (val), GuiService (upval)
        local Inspect, RightSideButtons

        for k, v in pairs(u193) do
            RightSideButtons = v:FindFirstChild("RightSideButtons")

            if RightSideButtons then
                Inspect = RightSideButtons:FindFirstChild("Inspect")

                if Inspect then
                    if GuiService.SelectedCoreObject == Inspect then
                        GuiService.SelectedCoreObject = nil
                    end

                    Inspect:Destroy()
                end
            end
        end
    end

    GuiService.InspectMenuEnabledChangedSignal:Connect(function(a1)
        -- Line: 2282
        -- upvalues: removeInspectButtons (val)
        if not a1 then
            removeInspectButtons()
        end
    end)

    function u8.CreateMenuButtonsContainer(a1)
        -- Line: 2288
        -- upvalues: u8 (val), ReactRoblox (upval), u114 (val), React (upval), MenuButtonsContainer (upval)
        if u8.buttonsContainerRoot then
            return
        end

        u8.buttonsContainerRoot = ReactRoblox.createRoot(u114)
        local ExperienceControlStore = u8.HubRef:GetExperienceControlStore()

        u8.buttonsContainerRoot:render(
            (React.createElement(
                MenuButtonsContainer,
                {
                    onLeaveGame = ExperienceControlStore.onLeaveGame,
                    onRespawn = ExperienceControlStore.onRespawn,
                    onResume = ExperienceControlStore.onResume,
                    setAddMenuKeyBindings = function() -- Line: 2299
                    end,
                    setRemoveMenuKeyBindings = function() -- Line: 2300
                    end,
                    getVisibility = function() -- Line: 2301
                        return true
                    end,
                    getCanRespawn = ExperienceControlStore.getCanRespawn,
                }
            ))
        )
    end

    function u8.UnmountMenuButtonsContainer(a1) -- Line: 2308; upvalues: u8 (val)
        if u8.buttonsContainerRoot then
            u8.buttonsContainerRoot:unmount()

            u8.buttonsContainerRoot = nil
        end
    end

    return u8
end)())