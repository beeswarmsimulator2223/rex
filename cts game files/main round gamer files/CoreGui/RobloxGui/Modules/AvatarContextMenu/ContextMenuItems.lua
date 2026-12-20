-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarContextMenu.ContextMenuItems
-- Decompile time: 17.90 ms

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local Chat = game:GetService("Chat")
local RunService = game:GetService("RunService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local GuiService = game:GetService("GuiService")
local CorePackages = game:GetService("CorePackages")
local TextChatService = game:GetService("TextChatService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Modules = RobloxGui:WaitForChild("Modules")
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local GameTranslator = require(RobloxGui.Modules.GameTranslator)
local AvatarContextMenu = Modules:WaitForChild("AvatarContextMenu")
local ContextMenuUtil = require(AvatarContextMenu:WaitForChild("ContextMenuUtil"))
local ThemeHandler = require(AvatarContextMenu.ThemeHandler)
local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local t = require(CorePackages.Packages.t)
local ArgCheck = require(CorePackages.Workspace.Packages.ArgCheck)
local ExpChat = require(CorePackages.Workspace.Packages.ExpChat)
local FFlagAvatarContextMenuItemsChatButtonRefactor = require(Modules.Flags.FFlagAvatarContextMenuItemsChatButtonRefactor)
local FFlagWhisperEmoteOnAvatarContextMenuWithExpChat = require(Modules.Common.Flags.FFlagWhisperEmoteOnAvatarContextMenuWithExpChat)
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players.PlayerAdded:wait()

    LocalPlayer = Players.LocalPlayer
end

local u111 = {
    [Enum.AvatarContextMenuOption.Chat] = true,
    [Enum.AvatarContextMenuOption.Friend] = true,
    [Enum.AvatarContextMenuOption.Emote] = true,
    [Enum.AvatarContextMenuOption.InspectMenu] = true,
}
local u120 = {}
local u121 = 0
local u122 = {}
u122.__index = u122

function u122.UpdateInspectMenuEnabled(a1) -- Line: 72; upvalues: GuiService (val), u111 (val)
    local InspectMenuEnabled = GuiService:GetInspectMenuEnabled()

    if InspectMenuEnabled ~= u111[Enum.AvatarContextMenuOption.InspectMenu] then
        u111[Enum.AvatarContextMenuOption.InspectMenu] = InspectMenuEnabled
    end
end

function u122:ClearMenuItems() -- Line: 80
    local Children = self.MenuItemFrame:GetChildren()
    local v1 = #Children

    for i = 1, v1 do
        if Children[i]:IsA("GuiObject") then
            Children[i]:Destroy()
        end
    end
end

function u122.AddCustomAvatarMenuItem(a1, a2, a3) -- Line: 89; upvalues: u121 (ref), u120 (val)
    u121 = u121 + 1
    u120[a2] = {event = a3, layoutOrder = u121}
end

function u122.RemoveCustomAvatarMenuItem(a1, a2) -- Line: 97; upvalues: u120 (val)
    u120[a2] = nil
end

function u122.IsContextAvatarEnumItem(a1, a2) -- Line: 101
    local EnumItems = Enum.AvatarContextMenuOption:GetEnumItems()
    local v1 = #EnumItems

    for i = 1, v1 do
        if a2 == EnumItems[i] then
            return true
        end
    end

    return false
end

function u122.EnableDefaultMenuItem(a1, a2) -- Line: 111; upvalues: u111 (val)
    u111[a2] = true
end

function u122.RemoveDefaultMenuItem(a1, a2) -- Line: 115; upvalues: u111 (val)
    u111[a2] = false
end

function u122.RegisterCoreMethods(a1) -- Line: 119; upvalues: StarterGui (val)
    StarterGui:RegisterSetCore(
        "AddAvatarContextMenuOption",
        function(a1_2) -- Line: 120; upvalues: a1 (val)
            if type(a1_2) ~= "table" then
                if typeof(a1_2) == "EnumItem" then
                    if a1:IsContextAvatarEnumItem(a1_2) then
                        a1:EnableDefaultMenuItem(a1_2)
                        return
                    end

                    error("AddAvatarContextMenuOption given EnumItem is not valid")

                    return
                end

                error("AddAvatarContextMenuOption first argument must be a table or Enum.AvatarContextMenuOption")

                return
            end

            local v1 = ""

            if not a1_2[1] or type(a1_2[1]) ~= "string" then
                error("AddAvatarContextMenuOption first argument must be a table or Enum.AvatarContextMenuOption")
            else
                v1 = a1_2[1]
            end

            if a1_2[2]
                and typeof(a1_2[2]) == "Instance"
                and a1_2[2].ClassName == "BindableEvent" then
                a1:AddCustomAvatarMenuItem(v1, a1_2[2])
                return
            end

            error("AddAvatarContextMenuOption second table entry must be a BindableEvent")
        end
    )

    StarterGui:RegisterSetCore(
        "RemoveAvatarContextMenuOption",
        function(a1_2) -- Line: 145; upvalues: a1 (val)
            if type(a1_2) == "string" then
                a1:RemoveCustomAvatarMenuItem(a1_2)
                return
            end

            if typeof(a1_2) ~= "EnumItem" then
                error("RemoveAvatarContextMenuOption first argument must be a string or Enum.AvatarContextMenuOption")
                return
            end

            if a1:IsContextAvatarEnumItem(a1_2) then
                a1:RemoveDefaultMenuItem(a1_2)
                return
            end

            error("RemoveAvatarContextMenuOption given EnumItem is not valid")
        end
    )
end

function u122:CreateCustomMenuItems()
    -- Line: 161
    -- upvalues: u120 (val), RbxAnalyticsService (val), GameTranslator (val), ContextMenuUtil (val), ThemeHandler (val)
    local Theme, v1, v2, v3

    for k, v in pairs(u120) do
        RbxAnalyticsService:TrackEvent("Game", "AvatarContextMenuCustomButton", "name: " .. (tostring(k)))

        v2 = GameTranslator:TranslateGameText(self.MenuItemFrame, k)
        v1 = UDim2.new(0.96, 0, 0, 52)
        Theme = ThemeHandler:GetTheme()
        v3 = ContextMenuUtil:MakeStyledButton(
            "CustomButton",
            v2,
            v1,
            function() -- Line: 164; upvalues: self (val), v (val)
                if self.CloseMenuFunc then
                    self:CloseMenuFunc()
                end

                v.event:Fire(self.SelectedPlayer)
            end,
            Theme
        )
        v3.Name = "CustomButton"
        v3.LayoutOrder = v.layoutOrder
        v3.Parent = self.MenuItemFrame
    end
end

local u138 = "Add Friend"
local u139 = "Friends"
local u140 = "Friend Request Pending"
local u141 = "Accept Friend Request"
local u142 = "Player Blocked"

function u122:CreateFriendButton(a2, a3)
    -- Line: 195
    -- upvalues: u138 (ref), RobloxTranslator (val), u139 (ref), u140 (ref), u141 (ref), u142 (ref)
    -- upvalues: RbxAnalyticsService (val), LocalPlayer (ref), ContextMenuUtil (val), ThemeHandler (val), u121 (ref)
    u138 = RobloxTranslator:FormatByKey("Corescripts.AvatarContextMenu.AddFriend")
    u139 = RobloxTranslator:FormatByKey("Corescripts.AvatarContextMenu.Friends")
    u140 = RobloxTranslator:FormatByKey("Corescripts.AvatarContextMenu.FriendRequestPending")
    u141 = RobloxTranslator:FormatByKey("Corescripts.AvatarContextMenu.AcceptFriendRequest")
    u142 = RobloxTranslator:FormatByKey("Corescripts.AvatarContextMenu.PlayerBlocked")
    local FriendStatus = self.MenuItemFrame:FindFirstChild("FriendStatus")

    if FriendStatus then
        FriendStatus:Destroy()

        FriendStatus = nil
    end

    local u37 = nil
    local v1 = u138
    local v2 = UDim2.new(0.96, 0, 0, 52)
    local Theme = ThemeHandler:GetTheme()
    local v3, v4 = ContextMenuUtil:MakeStyledButton(
        "FriendStatus",
        v1,
        v2,
        function()
            -- Line: 212
            -- upvalues: u37 (ref), FriendStatus (ref), u140 (upval), RbxAnalyticsService (upval), LocalPlayer (upval)
            -- upvalues: self (val)
            if u37 and FriendStatus.Selectable then
                FriendStatus.Selectable = false
                u37.TextTransparency = 0.75
                u37.Text = u140

                RbxAnalyticsService:ReportCounter("AvatarContextMenu-RequestFriendship")
                RbxAnalyticsService:TrackEvent("Game", "RequestFriendship", "AvatarContextMenu")
                LocalPlayer:RequestFriendship(self.SelectedPlayer)
            end
        end,
        Theme
    )
    FriendStatus = v3
    u37 = v4

    if a3 then
        FriendStatus.Selectable = false
        u37.TextTransparency = 0.75
        u37.Text = u142
    elseif a2 == Enum.FriendStatus.Friend then
        FriendStatus.Selectable = false
        u37.TextTransparency = 0.75
        u37.Text = u139
    elseif a2 == Enum.FriendStatus.FriendRequestSent then
        FriendStatus.Selectable = false
        u37.TextTransparency = 0.75
        u37.Text = u140
    elseif a2 ~= Enum.FriendStatus.FriendRequestReceived then
        FriendStatus.Selectable = true
        u37.TextTransparency = 0
    else
        u37.Text = u141
    end

    FriendStatus.LayoutOrder = u121 + 1
    FriendStatus.Parent = self.MenuItemFrame
end

function u122.UpdateFriendButton(a1, a2, a3) -- Line: 254
    if a1.MenuItemFrame:FindFirstChild("FriendStatus") then
        a1:CreateFriendButton(a2, a3)
    end
end

function u122:CreateInspectAndBuyButton()
    -- Line: 261
    -- upvalues: u111 (val), GuiService (val), ContextMenuUtil (val), RobloxTranslator (val), ThemeHandler (val)
    -- upvalues: u121 (ref)
    local v1 = RobloxTranslator:FormatByKey("InGame.InspectMenu.Action.View")
    local v2 = UDim2.new(0.96, 0, 0, 52)
    local Theme = ThemeHandler:GetTheme()
    local v3 = ContextMenuUtil:MakeStyledButton(
        "View",
        v1,
        v2,
        function() -- Line: 262; upvalues: self (val), u111 (upval), GuiService (upval)
            if self.CloseMenuFunc then
                self:CloseMenuFunc()
            end

            if not u111[Enum.AvatarContextMenuOption.InspectMenu] then
                warn("The Inspect Menu is not currently available.")
                return
            end

            GuiService:InspectPlayerFromUserIdWithCtx(self.SelectedPlayer.UserId, "avatarContextMenu")
        end,
        Theme
    )
    v3.LayoutOrder = u121 + 4
    v3.Parent = self.MenuItemFrame
end

local function findFirstTextChannel() -- Line: 287; upvalues: TextChatService (val), Players (val)
    local Parent
    local RBXGeneral = TextChatService:FindFirstChild("RBXGeneral", true)

    if RBXGeneral then
        return RBXGeneral
    end

    for i, v in ipairs(TextChatService:GetDescendants()) do
        if v:IsA("TextSource")
            and v.UserId == Players.LocalPlayer.UserId
            and v.CanSend == true then
            Parent = v.Parent

            if Parent:IsA("TextChannel") then
                return Parent
            end
        end
    end

    return nil
end

local function isExperienceChatOn(a1) -- Line: 308; types: a1: userdata
    if (pcall(function() -- Line: 309
            local LegacyChatService = Enum.ChatVersion.LegacyChatService
        end))
        and a1.ChatVersion == Enum.ChatVersion.TextChatService then
        return true
    end

    return false
end

function u122:CreateEmoteButton()
    -- Line: 321
    -- upvalues: RbxAnalyticsService (val), Players (val), findFirstTextChannel (val), RobloxTranslator (val)
    -- upvalues: ContextMenuUtil (val), ThemeHandler (val), u121 (ref)
    local v1 = RobloxTranslator:FormatByKey("Corescripts.AvatarContextMenu.Wave")
    local v2 = UDim2.new(0.96, 0, 0, 52)
    local Theme = ThemeHandler:GetTheme()
    local v3 = ContextMenuUtil:MakeStyledButton(
        "Wave",
        v1,
        v2,
        function()
            -- Line: 322
            -- upvalues: self (val), RbxAnalyticsService (upval), Players (upval), findFirstTextChannel (upval)
            if self.CloseMenuFunc then
                self:CloseMenuFunc()
            end

            RbxAnalyticsService:ReportCounter("AvatarContextMenu-Wave")
            RbxAnalyticsService:TrackEvent("Game", "AvatarContextMenuWave", "placeId: " .. (tostring(game.PlaceId)))
            Players:Chat("/e wave")

            local TextChatService = self.TextChatService
            local v1 = if not (pcall(function() -- Line: 309
                local LegacyChatService = Enum.ChatVersion.LegacyChatService
            end)) then
                false
            else
                not (TextChatService.ChatVersion ~= Enum.ChatVersion.TextChatService)

            if v1 then
                v1 = findFirstTextChannel()

                if v1 then
                    v1:SendAsync("/e wave")
                end
            end
        end,
        Theme
    )
    v3.LayoutOrder = u121 + 5
    v3.Parent = self.MenuItemFrame
end

local u156 = t.interface({localPlayerChatEnabled = t.boolean, localPlayerCanChatWithSelectedPlayer = t.boolean})

function u122:CreateChatButton(a2)
    -- Line: 357
    -- upvalues: FFlagWhisperEmoteOnAvatarContextMenuWithExpChat (val), RbxAnalyticsService (val)
    -- upvalues: findFirstTextChannel (val), ExpChat (val), RobloxGui (val), LocalPlayer (ref), RobloxTranslator (val)
    -- upvalues: ContextMenuUtil (val), ThemeHandler (val), u121 (ref)
    -- upvalues: FFlagAvatarContextMenuItemsChatButtonRefactor (val), ArgCheck (val), u156 (val), Chat (val)
    -- upvalues: RunService (val)
    local localPlayerChatEnabled
    local u2 = FFlagWhisperEmoteOnAvatarContextMenuWithExpChat

    if not u2 then
        local TextChatService = self.TextChatService

        if if not (pcall(function() -- Line: 309
            local LegacyChatService = Enum.ChatVersion.LegacyChatService
        end)) then
            false
        else
            not (TextChatService.ChatVersion ~= Enum.ChatVersion.TextChatService) then
            return
        end
    end

    local u13 = false
    local v1 = RobloxTranslator:FormatByKey("Corescripts.AvatarContextMenu.Chat")
    local v2 = UDim2.new(0.96, 0, 0, 52)
    local Theme = ThemeHandler:GetTheme()
    local v3, v4 = ContextMenuUtil:MakeStyledButton(
        "ChatStatus",
        v1,
        v2,
        function()
            -- Line: 364
            -- upvalues: u13 (ref), self (val), RbxAnalyticsService (upval), u2 (val), findFirstTextChannel (upval)
            -- upvalues: ExpChat (upval), RobloxGui (upval), LocalPlayer (upval)
            if u13 then
                return
            end

            if self.CloseMenuFunc then
                self:CloseMenuFunc()
            end

            RbxAnalyticsService:ReportCounter("AvatarContextMenu-Chat")
            RbxAnalyticsService:TrackEvent("Game", "AvatarContextMenuChat", "placeId: " .. (tostring(game.PlaceId)))

            if u2 then
                local TextChatService = self.TextChatService

                if if not (pcall(function() -- Line: 309
                    local LegacyChatService = Enum.ChatVersion.LegacyChatService
                end)) then
                    false
                else
                    not (TextChatService.ChatVersion ~= Enum.ChatVersion.TextChatService) then
                    local u37 = findFirstTextChannel()

                    if u37 then
                        task.spawn(function() -- Line: 379; upvalues: u37 (val), self (upval)
                            u37:SendAsync("/w @" .. self.SelectedPlayer.Name)
                        end)

                        if ExpChat.Events and ExpChat.Events.AvatarContextMenuWhisperSelected then
                            ExpChat.Events.AvatarContextMenuWhisperSelected()
                            return
                        end
                    end

                    return
                end
            end

            local ChatSelector = require(RobloxGui.Modules.ChatSelector)
            ChatSelector:SetVisible(true)

            if not ChatSelector:EnterWhisperState(self.SelectedPlayer) then
                local u64 = nil
                pcall(function() -- Line: 393; upvalues: u64 (ref), LocalPlayer (upval)
                    u64 = LocalPlayer.PlayerGui.Chat.Frame.ChatBarParentFrame.Frame.BoxFrame.Frame.ChatBar
                end)

                if u64 then
                    u64.Text = "/w " .. self.SelectedPlayer.Name
                end

                ChatSelector:FocusChatBar()
            end
        end,
        Theme
    )
    v3.LayoutOrder = u121 + 3

    if not FFlagAvatarContextMenuItemsChatButtonRefactor then
        local success_2, err_2 = pcall(function() -- Line: 419; upvalues: Chat (upval), LocalPlayer (upval)
            return Chat:CanUserChatAsync(LocalPlayer.UserId)
        end)
        localPlayerChatEnabled = success_2 and (RunService:IsStudio() or err_2)
    else
        ArgCheck.assert(u156(a2))

        localPlayerChatEnabled = a2.localPlayerChatEnabled
    end

    if not localPlayerChatEnabled then
        v3.Parent = nil
    else
        v3.Parent = self.MenuItemFrame

        if not (if not FFlagAvatarContextMenuItemsChatButtonRefactor then
            ContextMenuUtil:GetCanChatWith(self.SelectedPlayer)
        else
            a2.localPlayerCanChatWithSelectedPlayer) then
            u13 = true
            v3.Selectable = false
            v4.TextTransparency = 0.75
            v4.Text = RobloxTranslator:FormatByKey("Corescripts.AvatarContextMenu.ChatDisabled")
        end
    end
end

function u122:RemoveLastButtonUnderline() -- Line: 446
    local v1 = nil
    local LayoutOrder = -1

    for k, v in pairs((self.MenuItemFrame:GetChildren())) do
        if v:IsA("GuiObject") and LayoutOrder < v.LayoutOrder then
            LayoutOrder = v.LayoutOrder
            v1 = v
        end
    end

    if v1 then
        local Underline = v1:FindFirstChild("Underline")

        if Underline then
            Underline:Destroy()
        end
    end
end

function u122.BuildContextMenuItems(a1, a2, a3)
    -- Line: 464
    -- upvalues: ContextMenuUtil (val), BlockingUtility (val), u111 (val)
    if not a2 then
        return
    end

    local FriendStatus = ContextMenuUtil:GetFriendStatus(a2)
    local v1 = BlockingUtility:IsPlayerBlockedByUserId(a2.UserId)

    a1:ClearMenuItems()
    a1:SetSelectedPlayer(a2)

    if u111[Enum.AvatarContextMenuOption.Friend] then
        a1:CreateFriendButton(FriendStatus, v1)
    end

    if u111[Enum.AvatarContextMenuOption.Chat] then
        a1:CreateChatButton(a3)
    end

    if u111[Enum.AvatarContextMenuOption.Emote] then
        a1:CreateEmoteButton()
    end

    if u111[Enum.AvatarContextMenuOption.InspectMenu] then
        a1:CreateInspectAndBuyButton()
    end

    a1:CreateCustomMenuItems()
    a1:RemoveLastButtonUnderline()
end

function u122:SetSelectedPlayer(a2) -- Line: 491
    self.SelectedPlayer = a2
end

function u122.SetCloseMenuFunc(a1, a2) -- Line: 495
    a1.CloseMenuFunc = a2
end

function u122.new(a1, a2) -- Line: 499; upvalues: u122 (val), TextChatService (val)
    local v1 = setmetatable(
        {},
        u122
    )
    v1.MenuItemFrame = a1
    v1.SelectedPlayer = nil
    v1.TextChatService = a2 and a2.TextChatService or TextChatService

    v1:RegisterCoreMethods()
    u122:UpdateInspectMenuEnabled()

    return v1
end

GuiService.InspectMenuEnabledChangedSignal:Connect(function(a1) -- Line: 513; upvalues: u122 (val)
    if not a1 then
        u122:RemoveDefaultMenuItem(Enum.AvatarContextMenuOption.InspectMenu)
        return
    end

    u122:EnableDefaultMenuItem(Enum.AvatarContextMenuOption.InspectMenu)
end)

return u122