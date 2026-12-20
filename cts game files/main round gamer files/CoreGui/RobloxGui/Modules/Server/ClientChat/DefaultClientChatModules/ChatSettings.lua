-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.ChatSettings
-- Decompile time: 3.02 ms

local Players = game:GetService("Players")
local ChatConstants = require(script.Parent:WaitForChild("ChatConstants"))
local u13 = {
    WindowDraggable = false,
    WindowResizable = false,
    ShowChannelsBar = false,
    GamepadNavigationEnabled = false,
    AllowMeCommand = false,
    ShowUserOwnFilteredMessage = true,
    ChatOnWithTopBarOff = false,
    ScreenGuiDisplayOrder = 6,
    ShowFriendJoinNotification = true,
    BubbleChatEnabled = Players.BubbleChat,
    ClassicChatEnabled = Players.ClassicChat,
    ChatWindowTextSize = 18,
    ChatChannelsTabTextSize = 18,
    ChatBarTextSize = 18,
    ChatWindowTextSizePhone = 14,
    ChatChannelsTabTextSizePhone = 18,
    ChatBarTextSizePhone = 14,
    DefaultFont = Enum.Font.SourceSansBold,
    ChatBarFont = Enum.Font.SourceSansBold,
}
u13.BackGroundColor = Color3.new(0, 0, 0)
u13.DefaultMessageColor = Color3.new(1, 1, 1)
u13.DefaultNameColor = Color3.new(1, 1, 1)
u13.ChatBarBackGroundColor = Color3.new(0, 0, 0)
u13.ChatBarBoxColor = Color3.new(1, 1, 1)
u13.ChatBarTextColor = Color3.new(0, 0, 0)
u13.ChannelsTabUnselectedColor = Color3.new(0, 0, 0)
u13.ChannelsTabSelectedColor = Color3.new(0.11764705882352941, 0.11764705882352941, 0.11764705882352941)
u13.DefaultChannelNameColor = Color3.fromRGB(35, 76, 142)
u13.WhisperChannelNameColor = Color3.fromRGB(102, 14, 102)
u13.ErrorMessageTextColor = Color3.fromRGB(245, 50, 50)
u13.MinimumWindowSize = UDim2.new(0.3, 0, 0.25, 0)
u13.MaximumWindowSize = UDim2.new(1, 0, 1, 0)
u13.DefaultWindowPosition = UDim2.new(0, 0, 0, 0)
u13.DefaultWindowSizePhone = UDim2.new(0.5, 0, 0.5, 24)
u13.DefaultWindowSizeTablet = UDim2.new(0.4, 0, 0.3, 24)
u13.DefaultWindowSizeDesktop = UDim2.new(0.3, 0, 0.25, 24)
u13.ChatWindowBackgroundFadeOutTime = 3.5
u13.ChatWindowTextFadeOutTime = 30
u13.ChatDefaultFadeDuration = 0.8
u13.ChatShouldFadeInFromNewInformation = false
u13.ChatAnimationFPS = 20
u13.GeneralChannelName = "All"
u13.EchoMessagesInGeneralChannel = true
u13.ChannelsBarFullTabSize = 4
u13.MaxChannelNameLength = 12
u13.MaxChannelNameCheckLength = 50
u13.RightClickToLeaveChannelEnabled = false
u13.MessageHistoryLengthPerChannel = 50
u13.ShowJoinAndLeaveHelpText = false
u13.MaximumMessageLength = 200
u13.DisallowedWhiteSpace = {"\n", "\r", "\t", "\011", "\012"}
u13.ClickOnPlayerNameToWhisper = true
u13.ClickOnChannelNameToSetMainChannel = true
u13.BubbleChatMessageTypes = {ChatConstants.MessageTypeDefault, ChatConstants.MessageTypeWhisper}
u13.WhisperCommandAutoCompletePlayerNames = true
u13.PlayerDisplayNamesEnabled = true
u13.WhisperByDisplayName = true
local BindableEvent = Instance.new("BindableEvent")
local v1 = {
    __index = function(a1, a2) -- Line: 107; upvalues: u13 (val)
        return u13[a2]
    end,
    __newindex = function(a1, a2, a3) -- Line: 110; upvalues: u13 (val), BindableEvent (val)
        u13[a2] = a3
        BindableEvent:Fire(a2, a3)
    end,
}
local v2 = setmetatable(
    {},
    v1
)
local Event = BindableEvent.Event

rawset(v2, "SettingsChanged", Event)

return v2