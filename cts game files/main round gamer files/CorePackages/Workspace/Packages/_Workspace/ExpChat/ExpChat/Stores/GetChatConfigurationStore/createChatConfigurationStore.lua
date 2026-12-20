-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetChatConfigurationStore.createChatConfigurationStore
-- Decompile time: 7.28 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Signals = require(Parent.Signals)
local tutils = require(Parent.tutils)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local DefaultSettings = require(ExpChat.installReducer.BubbleChat.DefaultSettings)

return function()
    -- Line: 111
    -- upvalues: DefaultSettings (val), ExpChat (val), createSignal (val), tutils (val), createComputed (val)
    local v1 = table.clone(DefaultSettings)
    local Config = require(ExpChat.Config)
    local v2 = {
        HeightScale = 1,
        WidthScale = 1,
        FontFace = Config.ChatWindowFont,
        TextColor3 = Config.ChatWindowTextColor3,
        TextSize = Config.ChatWindowTextSize,
        TextStrokeColor3 = Config.ChatWindowTextStrokeColor,
        TextStrokeTransparency = Config.ChatWindowTextStrokeTransparency,
        BackgroundColor3 = Config.ChatWindowBackgroundColor3,
        BackgroundTransparency = Config.ChatWindowBackgroundTransparency,
        SpatialPanelTextSize = Config.ChatWindowSpatialPanelTextSize,
    }
    local v3 = {
        BackgroundTransparency = Config.ChatInputBarBackgroundTransparency,
        BackgroundColor3 = Config.ChatInputBarBackgroundColor,
        TextSize = Config.ChatInputBarTextSize,
        TextColor3 = Config.ChatInputBarTextColor3,
        SpatialPanelTextSize = Config.ChatInputBarSpatialPanelTextSize,
        TextStrokeColor3 = Config.ChatInputBarTextStrokeColor,
        TextStrokeTransparency = Config.ChatInputBarTextStrokeTransparency,
        FontFace = Config.ChatInputBarFontFace,
        PlaceholderColor3 = Config.ChatInputBarPlaceholderColor,
        KeyboardKeyCode = Config.ChatInputBarDefaultFocusKeyCode,
        AutocompleteEnabled = Config.ChatInputBarDefaultAutocompleteEnabled,
    }
    local v4 = {
        BackgroundTransparency = Config.ChannelTabsSettings.BackgroundTransparency,
        BackgroundColor3 = Config.ChannelTabsSettings.BackgroundColor3,
        HoverBackgroundColor3 = Config.ChannelTabsSettings.HoverBackgroundColor3,
        FontFace = Config.ChannelTabsSettings.FontFace,
        TextSize = Config.ChannelTabsSettings.TextSize,
        TextColor3 = Config.ChannelTabsSettings.TextColor3,
        SelectedTabTextColor3 = Config.ChannelTabsSettings.SelectedTabTextColor3,
        TextStrokeColor3 = Config.ChannelTabsSettings.TextStrokeColor3,
        TextStrokeTransparency = Config.ChannelTabsSettings.TextStrokeTransparency,
    }
    local u51, u52 = createSignal(v1, tutils.deepEqual)
    local v5, u58 = createSignal(v2, tutils.deepEqual)
    local v6, u64 = createSignal(v3, tutils.deepEqual)
    local v7, u70 = createSignal(v4, tutils.deepEqual)
    local v8 = createComputed(function(a1) -- Line: 157; upvalues: u51 (val)
        return u51(a1).Enabled or false
    end)

    return {
        getBubbleChatSettings = u51,
        getChatWindowSettings = v5,
        getChatInputBarSettings = v6,
        getChannelTabsSettings = v7,
        setBubbleChatSettings = u52,
        setChatWindowSettings = u58,
        setChatInputBarSettings = u64,
        setChannelTabsSettings = u70,
        mergeBubbleChatSettings = function(a1) -- Line: 163; upvalues: u52 (val); types: a1: table
            u52(function(a1_2) -- Line: 164; upvalues: a1 (val)
                local v1 = table.clone(a1_2)

                for k, v in pairs(a1) do
                    v1[k] = v
                end

                return v1
            end)
        end,
        mergeChatWindowSettings = function(a1) -- Line: 173; upvalues: u58 (val); types: a1: table
            u58(function(a1_2) -- Line: 174; upvalues: a1 (val)
                local v1 = table.clone(a1_2)

                for k, v in pairs(a1) do
                    v1[k] = v
                end

                return v1
            end)
        end,
        mergeChatInputBarSettings = function(a1) -- Line: 183; upvalues: u64 (val); types: a1: table
            u64(function(a1_2) -- Line: 184; upvalues: a1 (val)
                local v1 = table.clone(a1_2)

                for k, v in pairs(a1) do
                    v1[k] = v
                end

                return v1
            end)
        end,
        mergeChannelTabsSettings = function(a1) -- Line: 193; upvalues: u70 (val); types: a1: table
            u70(function(a1_2) -- Line: 194; upvalues: a1 (val)
                local v1 = table.clone(a1_2)

                for k, v in pairs(a1) do
                    v1[k] = v
                end

                return v1
            end)
        end,
        setBubbleChatProperty = function(a1, a2) -- Line: 203; upvalues: u52 (val); types: a1: string
            u52(function(a1_2) -- Line: 204; upvalues: a1 (val), a2 (val)
                local v1 = table.clone(a1_2)
                v1[a1] = a2

                return v1
            end)
        end,
        setChatWindowProperty = function(a1, a2) -- Line: 211; upvalues: u58 (val); types: a1: string
            u58(function(a1_2) -- Line: 212; upvalues: a1 (val), a2 (val)
                local v1 = table.clone(a1_2)
                v1[a1] = a2

                return v1
            end)
        end,
        setChatInputBarProperty = function(a1, a2) -- Line: 219; upvalues: u64 (val); types: a1: string
            u64(function(a1_2) -- Line: 220; upvalues: a1 (val), a2 (val)
                local v1 = table.clone(a1_2)
                v1[a1] = a2

                return v1
            end)
        end,
        setChannelTabsProperty = function(a1, a2) -- Line: 227; upvalues: u70 (val); types: a1: string
            u70(function(a1_2) -- Line: 228; upvalues: a1 (val), a2 (val)
                local v1 = table.clone(a1_2)
                v1[a1] = a2

                return v1
            end)
        end,
        getIsBubbleChatEnabled = v8,
    }
end