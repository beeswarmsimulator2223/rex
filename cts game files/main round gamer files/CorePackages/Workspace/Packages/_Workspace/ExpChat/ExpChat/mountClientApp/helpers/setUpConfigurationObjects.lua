-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.mountClientApp.helpers.setUpConfigurationObjects
-- Decompile time: 54.33 ms

local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local ExpChat = script:FindFirstAncestor("ExpChat")
local isTenFootInterface = require(ExpChat.Parent.AppCommonLib).isTenFootInterface
local ExpChatShared = require(ExpChat.Parent.ExpChatShared)
local Analytics = ExpChatShared.Analytics
local Config = require(ExpChat.Config)
local Actions = ExpChat.Actions
local ConfigurationObjectsLoaded = require(Actions.ConfigurationObjectsLoaded)
local ChatInputBarConfigurationEnabled = require(Actions.ChatInputBarConfigurationEnabled)
local ChatWindowConfigurationEnabled = require(Actions.ChatWindowConfigurationEnabled)
local ChannelTabsConfigurationEnabled = require(Actions.ChannelTabsConfigurationEnabled)
local LocalTextChannelParticipantAdded = require(Actions.LocalTextChannelParticipantAdded)
local TargetTextChannelPropertyChanged = ExpChatShared.Actions.TargetTextChannelPropertyChanged
local BubbleChatSettingsChanged = require(Actions.BubbleChatSettingsChanged)
local ChatLayoutVerticalAlignmentChanged = require(Actions.ChatLayoutVerticalAlignmentChanged)
local ChatLayoutHorizontalAlignmentChanged = require(Actions.ChatLayoutHorizontalAlignmentChanged)
local ChatWindowSettingsChanged = require(Actions.ChatWindowSettingsChanged)
local ChatInputBarSettingsChanged = require(Actions.ChatInputBarSettingsChanged)
local ChannelTabsSettingsChanged = require(Actions.ChannelTabsSettingsChanged)
local DevTextBoxEnabledChanged = require(Actions.DevTextBoxEnabledChanged)
local setUpBubbleChatConfigurationChildren = require(script.Parent.setUpBubbleChatConfigurationChildren)
local syncFriendsTabVisibility = require(script.Parent.syncFriendsTabVisibility)
local getEnableChatInputBarConfigurationAutocompleteEnabled = require(ExpChat.Flags.getEnableChatInputBarConfigurationAutocompleteEnabled)
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local isGlobalTabFirst = require(ExpChat.isGlobalTabFirst)
local getFFlagExpChatFixChannelTabsMidExperienceToggle = require(ExpChat.Flags.getFFlagExpChatFixChannelTabsMidExperienceToggle)
local GetTransparencyStore = require(ExpChat.Stores.GetTransparencyStore)
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local GetChatConfigurationStore = require(ExpChat.Stores.GetChatConfigurationStore)
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local Parent = ExpChat.Parent
local GetFFlagTextChatEnableUniverseChatTabs = (require(Parent.ExpChatShared)).Flags.GetFFlagTextChatEnableUniverseChatTabs
local SharedFlags = require(Parent.SharedFlags)
local isStickyTabRestoreEnabled = require(ExpChat.isStickyTabRestoreEnabled)
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local FFlagExpChatUseChatConfigStore = SharedFlags.FFlagExpChatUseChatConfigStore
local FFlagExpChatTabShortcutNav = SharedFlags.FFlagExpChatTabShortcutNav
local u128 = nil

local function isKeyboardKeyCodeSanitized(a1) -- Line: 53; upvalues: UserInputService (val)
    local StringForKeyCode = UserInputService:GetStringForKeyCode(a1)

    if StringForKeyCode ~= nil and StringForKeyCode ~= "" and a1 ~= Enum.KeyCode.None then
        return true
    end

    warn("ChatInputBarConfiguration.KeyboardKeyCode has an unsupported keycode for rendering UI:" .. tostring(a1))

    return false
end

local function shouldReorderTabs(a1, a2)
    -- Line: 66
    -- upvalues: TextChatService (val), Config (val), FFlagExpChatUseChannelTabsStore (val)
    -- types: a1: table, a2: userdata?
    local v1

    if (if not a2 then nil else a1[a2.Name]) == nil then
        return false
    end

    local v2 = 0

    for k in pairs(a1) do
        v2 = v2 + 1
    end

    local ChannelTabsConfiguration = TextChatService:FindFirstChildOfClass("ChannelTabsConfiguration")

    if not ChannelTabsConfiguration then
        return false
    end

    local X = ChannelTabsConfiguration.AbsoluteSize.X
    local v3 = not (X < v2 * Config.ChannelTabsSettings.MinTabWidth) and v2
        or math.floor((X - Config.ChannelTabsSettings.DropdownIconContainerWidth) / Config.ChannelTabsSettings.MinTabWidth)
    local tabIndex = if not FFlagExpChatUseChannelTabsStore then v1.TabIndex else v1.tabIndex

    return v3 < tabIndex
end

return function(a1, a2)
    -- Line: 98
    -- upvalues: Analytics (val), TextChatService (val), GetTransparencyStore (val)
    -- upvalues: ChatInputBarConfigurationEnabled (val), FFlagExpChatUseChannelTabsStore (val)
    -- upvalues: GetChannelTabsStore (val), shouldReorderTabs (val), FFlagExpChatTabShortcutNav (val)
    -- upvalues: isStickyTabRestoreEnabled (val), FFlagExpChatGlobalTabDefault (val), isGlobalTabFirst (val)
    -- upvalues: TargetTextChannelPropertyChanged (val), DevTextBoxEnabledChanged (val)
    -- upvalues: getEnableChatInputBarConfigurationAutocompleteEnabled (val), UserInputService (val)
    -- upvalues: isTenFootInterface (val), FFlagExpChatUseChatConfigStore (val), GetChatConfigurationStore (val)
    -- upvalues: ChatInputBarSettingsChanged (val), ChatWindowConfigurationEnabled (val)
    -- upvalues: ChatLayoutHorizontalAlignmentChanged (val), ChatLayoutVerticalAlignmentChanged (val)
    -- upvalues: ChatWindowSettingsChanged (val), BubbleChatSettingsChanged (val)
    -- upvalues: setUpBubbleChatConfigurationChildren (val), Players (val), LocalTextChannelParticipantAdded (val)
    -- upvalues: u128 (ref), syncFriendsTabVisibility (val), ChannelTabsConfigurationEnabled (val)
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), GetMessagesStore (val)
    -- upvalues: getFFlagExpChatFixChannelTabsMidExperienceToggle (val), ChannelTabsSettingsChanged (val)
    -- upvalues: ConfigurationObjectsLoaded (val)
    if a2.analytics then
        Analytics.with(a2.analytics)
    end

    local function u7(a1, a2, a3) -- Line: 103; upvalues: Analytics (upval); types: a1: string, a2: string
        local v1

        if type(a3) ~= "number" and type(a3) ~= "boolean" and typeof(a3) ~= "EnumItem" then
            if typeof(a3) == "Color3" then
                assert(a3:ToHex(), "should exist")

                Analytics.FireClientAnalyticsWithEventName(
                    a1,
                    {[a2] = v1}
                )

                return
            end

            if typeof(a3) ~= "Font" then
                return
            end

            assert((tostring((string.gsub(a3.Family, "rbxasset://fonts/families/", "")))) .. " " .. (tostring(a3.Weight)) .. " " .. tostring(a3.Style), "should exist")

            Analytics.FireClientAnalyticsWithEventName(
                a1,
                {[a2] = v1}
            )

            return
        end

        assert(tostring(a3), "should exist")

        Analytics.FireClientAnalyticsWithEventName(
            a1,
            {[a2] = v1}
        )
    end

    local u8 = false

    local function v1()
        -- Line: 126
        -- upvalues: TextChatService (upval), GetTransparencyStore (upval), a1 (val)
        -- upvalues: ChatInputBarConfigurationEnabled (upval), FFlagExpChatUseChannelTabsStore (upval)
        -- upvalues: GetChannelTabsStore (upval), shouldReorderTabs (upval), FFlagExpChatTabShortcutNav (upval)
        -- upvalues: isStickyTabRestoreEnabled (upval), u8 (ref), FFlagExpChatGlobalTabDefault (upval)
        -- upvalues: isGlobalTabFirst (upval), TargetTextChannelPropertyChanged (upval), a2 (val)
        -- upvalues: DevTextBoxEnabledChanged (upval), getEnableChatInputBarConfigurationAutocompleteEnabled (upval)
        -- upvalues: UserInputService (upval), u7 (val), isTenFootInterface (upval)
        -- upvalues: FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStore (upval)
        -- upvalues: ChatInputBarSettingsChanged (upval)
        local StringForKeyCode, v1, v2
        local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
        local v3 = {}

        if not ChatInputBarConfiguration then
            return {}
        end

        local u8_2 = GetTransparencyStore(false)
        a1:dispatch((ChatInputBarConfigurationEnabled(ChatInputBarConfiguration.Enabled)))

        if ChatInputBarConfiguration.Enabled then
            u8_2.resetAllTransparency()
        end

        ;(ChatInputBarConfiguration:GetPropertyChangedSignal("Enabled")):Connect(function()
            -- Line: 135
            -- upvalues: a1 (upval), ChatInputBarConfigurationEnabled (upval), ChatInputBarConfiguration (val)
            -- upvalues: u8_2 (val)
            a1:dispatch((ChatInputBarConfigurationEnabled(ChatInputBarConfiguration.Enabled)))

            if ChatInputBarConfiguration.Enabled then
                u8_2.resetAllTransparency()
            end
        end)

        ;(ChatInputBarConfiguration:GetPropertyChangedSignal("TargetTextChannel")):Connect(function()
            -- Line: 142
            -- upvalues: ChatInputBarConfiguration (val), FFlagExpChatUseChannelTabsStore (upval)
            -- upvalues: GetChannelTabsStore (upval), a1 (upval), shouldReorderTabs (upval)
            -- upvalues: FFlagExpChatTabShortcutNav (upval), isStickyTabRestoreEnabled (upval), u8 (upval)
            -- upvalues: FFlagExpChatGlobalTabDefault (upval), isGlobalTabFirst (upval)
            -- upvalues: TargetTextChannelPropertyChanged (upval)
            local TargetTextChannel = ChatInputBarConfiguration.TargetTextChannel
            local allChannelTabs = if not FFlagExpChatUseChannelTabsStore then
                a1:getState().ChannelTabs.allChannelTabs
            else
                GetChannelTabsStore(false).getChannelTabsState(false).allChannelTabs
            local v1 = shouldReorderTabs(allChannelTabs, TargetTextChannel)

            if FFlagExpChatTabShortcutNav and v1 and TargetTextChannel ~= nil then
                local selectedTabName = if not FFlagExpChatUseChannelTabsStore then
                    a1:getState().ChannelTabs.selectedTabName
                else
                    GetChannelTabsStore(false).getChannelTabsState(false).selectedTabName

                if selectedTabName == TargetTextChannel.Name then
                    v1 = false
                end
            end

            if if not isStickyTabRestoreEnabled() then
                FFlagExpChatGlobalTabDefault and u8 and isGlobalTabFirst()
            else
                u8 then
                local hasUserSelectedTab, selectedTabName_2
                u8 = false

                if not FFlagExpChatUseChannelTabsStore then
                    local ChannelTabs = a1:getState().ChannelTabs
                    local hasUserSelectedTab_2 = false

                    if ChannelTabs ~= nil then
                        hasUserSelectedTab_2 = ChannelTabs.hasUserSelectedTab
                    end

                    hasUserSelectedTab = hasUserSelectedTab_2
                    selectedTabName_2 = if ChannelTabs == nil then nil else ChannelTabs.selectedTabName
                else
                    local v2 = GetChannelTabsStore(false).getChannelTabsState(false)
                    hasUserSelectedTab = v2.hasUserSelectedTab
                    selectedTabName_2 = v2.selectedTabName
                end

                if if not isStickyTabRestoreEnabled() then
                    not hasUserSelectedTab and selectedTabName_2 == "RBXGlobal"
                else
                    hasUserSelectedTab
                        or FFlagExpChatGlobalTabDefault
                            and isGlobalTabFirst() and selectedTabName_2 == "RBXGlobal" then
                    if isStickyTabRestoreEnabled() then
                        ChatInputBarConfiguration.TargetTextChannel = if not selectedTabName_2 then
                            nil
                        else
                            a1:getState().TextChannels.allTextChannels[selectedTabName_2]
                    end

                    return
                end
            end

            a1:dispatch((TargetTextChannelPropertyChanged(TargetTextChannel, v1)))

            if FFlagExpChatUseChannelTabsStore then
                GetChannelTabsStore(false).setTargetChannel(TargetTextChannel and TargetTextChannel.Name, v1)
            end
        end)

        if a2.defaultTargetTextChannel then
            ChatInputBarConfiguration.TargetTextChannel = a2.defaultTargetTextChannel
        elseif TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService then
            ((game:GetService("Chat")):GetPropertyChangedSignal("IsAutoMigrated")):Once(function()
                -- Line: 210
                -- upvalues: TextChatService (upval), isStickyTabRestoreEnabled (upval), ChatInputBarConfiguration (val)
                -- upvalues: u8 (upval), FFlagExpChatGlobalTabDefault (upval)
                local RBXGeneral = TextChatService:FindFirstChild("RBXGeneral", true)

                if RBXGeneral and RBXGeneral:IsA("TextChannel") then
                    if isStickyTabRestoreEnabled() then
                        u8 = not (ChatInputBarConfiguration.TargetTextChannel == RBXGeneral)
                    elseif FFlagExpChatGlobalTabDefault then
                        u8 = true
                    end

                    ChatInputBarConfiguration.TargetTextChannel = RBXGeneral
                end
            end)
        end

        a1:dispatch((DevTextBoxEnabledChanged(ChatInputBarConfiguration.TextBox ~= nil)))

        ;(ChatInputBarConfiguration:GetPropertyChangedSignal("TextBox")):Connect(function()
            -- Line: 226
            -- upvalues: a1 (upval), DevTextBoxEnabledChanged (upval), ChatInputBarConfiguration (val)
            a1:dispatch((DevTextBoxEnabledChanged(ChatInputBarConfiguration.TextBox ~= nil)))
        end)

        a1.changed:connect(function(a1, a2) -- Line: 231; upvalues: ChatInputBarConfiguration (val)
            if a1.TextChannels ~= a2.TextChannels
                and a1.TextChannels.targetTextChannel ~= a2.TextChannels.targetTextChannel then
                ChatInputBarConfiguration.TargetTextChannel = a1.TextChannels.targetTextChannel
            end
        end)

        local v4 = {
            "BackgroundTransparency",
            "BackgroundColor3",
            "TextSize",
            "TextColor3",
            "TextStrokeColor3",
            "TextStrokeTransparency",
            "FontFace",
            "PlaceholderColor3",
            "KeyboardKeyCode",
        }

        if getEnableChatInputBarConfigurationAutocompleteEnabled()
            and ChatInputBarConfiguration.AutocompleteEnabled ~= nil then
            table.insert(v4, "AutocompleteEnabled")
        end

        for i, v in ipairs(v4) do
            if ChatInputBarConfiguration[v] then
                v2 = ChatInputBarConfiguration[v]

                if v ~= "KeyboardKeyCode" then
                    v3[v] = v2
                    u7("ChatInputBarConfigurationLoaded", v, v2)
                else
                    StringForKeyCode = UserInputService:GetStringForKeyCode(v2)

                    if StringForKeyCode == nil or StringForKeyCode == "" then
                        warn("ChatInputBarConfiguration.KeyboardKeyCode has an unsupported keycode for rendering UI:" .. tostring(v2))

                        v1 = false
                    elseif v2 ~= Enum.KeyCode.None then
                        v1 = true
                    else
                        warn("ChatInputBarConfiguration.KeyboardKeyCode has an unsupported keycode for rendering UI:" .. tostring(v2))

                        v1 = false
                    end

                    if v1 then
                        v3[v] = v2
                        u7("ChatInputBarConfigurationLoaded", v, v2)
                    else
                        ChatInputBarConfiguration.KeyboardKeyCode = Enum.KeyCode.Slash
                        v3[v] = Enum.KeyCode.Slash
                    end
                end
            end
        end

        if isTenFootInterface() then
            v3.TextSize = math.floor(0.5 + v3.TextSize * 1.5)
        end

        ChatInputBarConfiguration.Changed:Connect(function(a1_2)
            -- Line: 283
            -- upvalues: ChatInputBarConfiguration (val), UserInputService (upval), a1 (upval)
            -- upvalues: FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStore (upval)
            -- upvalues: ChatInputBarSettingsChanged (upval), u7 (upval)
            local v1 = ChatInputBarConfiguration[a1_2]

            if a1_2 == "KeyboardKeyCode" then
                local v2
                local StringForKeyCode = UserInputService:GetStringForKeyCode(v1)

                if StringForKeyCode == nil or StringForKeyCode == "" then
                    warn("ChatInputBarConfiguration.KeyboardKeyCode has an unsupported keycode for rendering UI:" .. tostring(v1))

                    v2 = false
                elseif v1 ~= Enum.KeyCode.None then
                    v2 = true
                else
                    warn("ChatInputBarConfiguration.KeyboardKeyCode has an unsupported keycode for rendering UI:" .. tostring(v1))

                    v2 = false
                end

                if not v2 then
                    ChatInputBarConfiguration.KeyboardKeyCode = a1:getState().ChatLayout.ChatInputBarSettings.KeyboardKeyCode
                    return
                end
            end

            if not FFlagExpChatUseChatConfigStore then
                a1:dispatch((ChatInputBarSettingsChanged(a1_2, v1)))
            else
                GetChatConfigurationStore(false).setChatInputBarProperty(a1_2, v1)
            end

            u7("ChatInputBarConfigurationChanged", a1_2, v1)
        end)

        return v3
    end

    local function v2()
        -- Line: 308
        -- upvalues: TextChatService (upval), a1 (val), ChatWindowConfigurationEnabled (upval)
        -- upvalues: ChatLayoutHorizontalAlignmentChanged (upval), ChatLayoutVerticalAlignmentChanged (upval), u7 (val)
        -- upvalues: isTenFootInterface (upval), FFlagExpChatUseChatConfigStore (upval)
        -- upvalues: GetChatConfigurationStore (upval), ChatWindowSettingsChanged (upval)
        local v1
        local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
        local v2 = {}

        if not ChatWindowConfiguration then
            return {}
        end

        a1:dispatch((ChatWindowConfigurationEnabled(ChatWindowConfiguration.Enabled)))

        ;(ChatWindowConfiguration:GetPropertyChangedSignal("Enabled")):Connect(function()
            -- Line: 314
            -- upvalues: a1 (upval), ChatWindowConfigurationEnabled (upval), ChatWindowConfiguration (val)
            a1:dispatch((ChatWindowConfigurationEnabled(ChatWindowConfiguration.Enabled)))
        end)

        a1:dispatch((ChatLayoutHorizontalAlignmentChanged(ChatWindowConfiguration.HorizontalAlignment)))

        ;(ChatWindowConfiguration:GetPropertyChangedSignal("HorizontalAlignment")):Connect(function()
            -- Line: 319
            -- upvalues: a1 (upval), ChatLayoutHorizontalAlignmentChanged (upval), ChatWindowConfiguration (val)
            a1:dispatch((ChatLayoutHorizontalAlignmentChanged(ChatWindowConfiguration.HorizontalAlignment)))
        end)

        a1:dispatch((ChatLayoutVerticalAlignmentChanged(ChatWindowConfiguration.VerticalAlignment)))

        ;(ChatWindowConfiguration:GetPropertyChangedSignal("VerticalAlignment")):Connect(function()
            -- Line: 324
            -- upvalues: a1 (upval), ChatLayoutVerticalAlignmentChanged (upval), ChatWindowConfiguration (val)
            a1:dispatch((ChatLayoutVerticalAlignmentChanged(ChatWindowConfiguration.VerticalAlignment)))
        end)

        for i, v in ipairs({
            "BackgroundColor3",
            "BackgroundTransparency",
            "FontFace",
            "TextColor3",
            "TextSize",
            "TextStrokeColor3",
            "TextStrokeTransparency",
            "HeightScale",
            "WidthScale",
            "HorizontalAlignment",
            "VerticalAlignment",
        }) do
            if ChatWindowConfiguration[v] then
                v1 = ChatWindowConfiguration[v]
                v2[v] = v1

                u7("ChatWindowConfigurationLoaded", v, v1)
            end
        end

        if isTenFootInterface() then
            v2.TextSize = math.floor(0.5 + v2.TextSize * 1.5)
        end

        ChatWindowConfiguration.Changed:Connect(function(a1_2)
            -- Line: 361
            -- upvalues: ChatWindowConfiguration (val), FFlagExpChatUseChatConfigStore (upval)
            -- upvalues: GetChatConfigurationStore (upval), a1 (upval), ChatWindowSettingsChanged (upval), u7 (upval)
            local v1 = ChatWindowConfiguration[a1_2]

            if not FFlagExpChatUseChatConfigStore then
                a1:dispatch((ChatWindowSettingsChanged(a1_2, v1)))
            else
                GetChatConfigurationStore(false).setChatWindowProperty(a1_2, v1)
            end

            u7("ChatWindowConfigurationChanged", a1_2, v1)
        end)

        return v2
    end

    local function v3()
        -- Line: 379
        -- upvalues: TextChatService (upval), u7 (val), isTenFootInterface (upval)
        -- upvalues: FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStore (upval), a1 (val)
        -- upvalues: BubbleChatSettingsChanged (upval), setUpBubbleChatConfigurationChildren (upval)
        local v1
        local BubbleChatConfiguration = TextChatService:FindFirstChildOfClass("BubbleChatConfiguration")
        local v2 = {}

        if not BubbleChatConfiguration then
            return {}
        end

        for i, v in ipairs({
            "Enabled",
            "AdorneeName",
            "BubbleDuration",
            "BubblesSpacing",
            "VerticalStudsOffset",
            "LocalPlayerStudsOffset",
            "MinimizeDistance",
            "MaxDistance",
            "BackgroundColor3",
            "TextColor3",
            "TextSize",
            "FontFace",
            "MaxBubbles",
            "TailVisible",
            "BackgroundTransparency",
        }) do
            if BubbleChatConfiguration[v] ~= nil then
                v1 = BubbleChatConfiguration[v]
                v2[v] = v1

                u7("BubbleChatConfigurationLoaded", v, v1)
            end
        end

        if isTenFootInterface() then
            v2.TextSize = math.floor(0.5 + v2.TextSize * 1.5)
        end

        BubbleChatConfiguration.Changed:Connect(function(a1_2)
            -- Line: 420
            -- upvalues: BubbleChatConfiguration (val), FFlagExpChatUseChatConfigStore (upval)
            -- upvalues: GetChatConfigurationStore (upval), a1 (upval), BubbleChatSettingsChanged (upval), u7 (upval)
            local v1 = BubbleChatConfiguration[a1_2]

            if not FFlagExpChatUseChatConfigStore then
                a1:dispatch((BubbleChatSettingsChanged(a1_2, v1)))
            else
                GetChatConfigurationStore(false).setBubbleChatProperty(a1_2, v1)
            end

            u7("BubbleChatConfigurationChanged", a1_2, v1)
        end)

        local v3 = setUpBubbleChatConfigurationChildren(a1)

        for k, i2 in pairs(v3) do
            if i2 then
                v2[k] = v3[k]
            end
        end

        return v2
    end

    local function u14()
        -- Line: 445
        -- upvalues: Players (upval), TextChatService (upval), FFlagExpChatUseChannelTabsStore (upval)
        -- upvalues: GetChannelTabsStore (upval), a1 (val), LocalTextChannelParticipantAdded (upval)
        local Parent
        local LocalPlayer = Players.LocalPlayer

        if not LocalPlayer then
            return
        end

        for i, j in TextChatService:GetDescendants() do
            if j:IsA("TextSource") and j.UserId == LocalPlayer.UserId then
                Parent = j.Parent

                if Parent and Parent:IsA("TextChannel") then
                    if not FFlagExpChatUseChannelTabsStore then
                        a1:dispatch((LocalTextChannelParticipantAdded(Parent)))
                    else
                        GetChannelTabsStore(false).handleLocalTextChannelParticipantAdded(Parent)
                    end
                end
            end
        end
    end

    local function v4()
        -- Line: 469
        -- upvalues: TextChatService (upval), u128 (upval), syncFriendsTabVisibility (upval), a1 (val)
        -- upvalues: ChannelTabsConfigurationEnabled (upval), GetFFlagTextChatEnableUniverseChatTabs (upval)
        -- upvalues: GetMessagesStore (upval), FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStore (upval)
        -- upvalues: getFFlagExpChatFixChannelTabsMidExperienceToggle (upval), u14 (val), u7 (val)
        -- upvalues: isTenFootInterface (upval), FFlagExpChatUseChatConfigStore (upval)
        -- upvalues: GetChatConfigurationStore (upval), ChannelTabsSettingsChanged (upval)
        local v1
        local ChannelTabsConfiguration = TextChatService:FindFirstChildOfClass("ChannelTabsConfiguration")
        local v2 = {}

        if u128 then
            u128()
        end

        u128 = syncFriendsTabVisibility(a1)

        if not ChannelTabsConfiguration then
            return {}
        end

        a1:dispatch((ChannelTabsConfigurationEnabled(ChannelTabsConfiguration.Enabled)))

        if GetFFlagTextChatEnableUniverseChatTabs() then
            local v3 = GetMessagesStore(false)

            if v3 then
                v3.setChannelTabsConfigurationEnabled(ChannelTabsConfiguration.Enabled)
            end
        end

        if FFlagExpChatUseChannelTabsStore then
            GetChannelTabsStore(false).setChannelTabsConfigurationEnabled(ChannelTabsConfiguration.Enabled)
        end

        ;(ChannelTabsConfiguration:GetPropertyChangedSignal("Enabled")):Connect(function()
            -- Line: 488
            -- upvalues: a1 (upval), ChannelTabsConfigurationEnabled (upval), ChannelTabsConfiguration (val)
            -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), GetMessagesStore (upval)
            -- upvalues: FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStore (upval)
            -- upvalues: getFFlagExpChatFixChannelTabsMidExperienceToggle (upval), u14 (upval)
            a1:dispatch((ChannelTabsConfigurationEnabled(ChannelTabsConfiguration.Enabled)))

            if GetFFlagTextChatEnableUniverseChatTabs() then
                local v1 = GetMessagesStore(false)

                if v1 then
                    v1.setChannelTabsConfigurationEnabled(ChannelTabsConfiguration.Enabled)
                end
            end

            if FFlagExpChatUseChannelTabsStore then
                GetChannelTabsStore(false).setChannelTabsConfigurationEnabled(ChannelTabsConfiguration.Enabled)
            end

            if getFFlagExpChatFixChannelTabsMidExperienceToggle()
                and GetFFlagTextChatEnableUniverseChatTabs()
                and ChannelTabsConfiguration.Enabled then
                u14()
            end
        end)

        for i, v in ipairs({
            "BackgroundTransparency",
            "BackgroundColor3",
            "HoverBackgroundColor3",
            "FontFace",
            "TextSize",
            "TextColor3",
            "SelectedTabTextColor3",
            "TextStrokeColor3",
            "TextStrokeTransparency",
        }) do
            if ChannelTabsConfiguration[v] then
                v1 = ChannelTabsConfiguration[v]
                v2[v] = v1

                u7("ChannelTabsConfigurationLoaded", v, v1)
            end
        end

        if isTenFootInterface() then
            v2.TextSize = math.floor(0.5 + v2.TextSize * 1.5)
        end

        ChannelTabsConfiguration.Changed:Connect(function(a1_2)
            -- Line: 542
            -- upvalues: ChannelTabsConfiguration (val), FFlagExpChatUseChatConfigStore (upval)
            -- upvalues: GetChatConfigurationStore (upval), a1 (upval), ChannelTabsSettingsChanged (upval), u7 (upval)
            local v1 = ChannelTabsConfiguration[a1_2]

            if not FFlagExpChatUseChatConfigStore then
                a1:dispatch((ChannelTabsSettingsChanged(a1_2, v1)))
            else
                GetChatConfigurationStore(false).setChannelTabsProperty(a1_2, v1)
            end

            u7("ChannelTabsConfigurationChanged", a1_2, v1)
        end)

        return v2
    end

    local v5 = v2()
    local v6 = v3()
    local v7 = v1()
    local v8 = v4()

    if not FFlagExpChatUseChatConfigStore then
        a1:dispatch(
            (ConfigurationObjectsLoaded({
                bubbleChatSettings = v6,
                chatWindowSettings = v5,
                chatInputBarSettings = v7,
                channelTabsSettings = v8,
            }))
        )
    else
        local v9 = GetChatConfigurationStore(false)
        v9.mergeBubbleChatSettings(v6)
        v9.mergeChatWindowSettings(v5)
        v9.mergeChatInputBarSettings(v7)
        v9.mergeChannelTabsSettings(v8)
    end
end