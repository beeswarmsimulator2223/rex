-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatPlatform.ChatPlatformProvider
-- Decompile time: 4.54 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local RoactUtils = require(Parent.RoactUtils)
local SharedFlags = require(Parent.SharedFlags)
local ChatUIPrimitives = require(Parent.ChatUIPrimitives)
local Config = require(ExpChat.Config)
local ClientSettings = require(ExpChat.ClientSettings)
local ClientSettingsUtility = require(ExpChat.ClientSettings.ClientSettingsUtility)
local GetChatConfigurationStore = require(ExpChat.Stores.GetChatConfigurationStore)
local GetTransparencyStore = require(ExpChat.Stores.GetTransparencyStore)
local GetChatLayoutStore = require(ExpChat.Stores.GetChatLayoutStore)
local Provider = (require(Parent.ExpChatIntegration.ChatPlatformContext)).Provider
local usePropSignal = ChatUIPrimitives.Hooks.usePropSignal
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local FFlagExpChatUseChatConfigStore = SharedFlags.FFlagExpChatUseChatConfigStore
local FFlagFriendsChatSuggestedUsersXSmallRows = SharedFlags.FFlagFriendsChatSuggestedUsersXSmallRows
local u55 = {
    ChatWindowBackgroundColor3 = Config.ChatWindowBackgroundColor3,
    ChatWindowBackgroundTransparency = Config.ChatWindowBackgroundTransparency,
    ChatWindowMaxWidth = Config.ChatWindowMaxWidth,
    ChatWindowMaxHeight = Config.ChatWindowMaxHeight,
}

local function makeInterpolators(a1) -- Line: 62; upvalues: ClientSettingsUtility (val)
    return {
        getBackgroundColor = function(a1_2) -- Line: 64; upvalues: ClientSettingsUtility (upval), a1 (val)
            return ClientSettingsUtility.getBackgroundColor(a1_2, a1)
        end,
        getBackgroundTransparency = function(a1_2) -- Line: 67; upvalues: ClientSettingsUtility (upval), a1 (val)
            return ClientSettingsUtility.getBackgroundTransparency(a1_2, a1)
        end,
    }
end

return function(a1)
    -- Line: 73
    -- upvalues: React (val), ClientSettings (val), FFlagExpChatUseChatConfigStore (val), SignalsReact (val)
    -- upvalues: GetChatConfigurationStore (val), useSelector (val), makeInterpolators (val), usePropSignal (val)
    -- upvalues: FFlagFriendsChatSuggestedUsersXSmallRows (val), GetChatLayoutStore (val), u55 (val)
    -- upvalues: GetTransparencyStore (val), Provider (val)
    -- types: a1: table
    local u4 = React.useContext(ClientSettings)
    local v1 = {u4}
    local v2 = React.useMemo(
        function() -- Line: 87; upvalues: makeInterpolators (upval), u4 (val)
            return (makeInterpolators(u4))
        end,
        v1
    )
    local u29 = usePropSignal(
        if not FFlagExpChatUseChatConfigStore then
            useSelector(function(a1) -- Line: 80
                return a1.ChatLayout.ChatInputBarSettings
            end)
        else
            SignalsReact.useSignalState(GetChatConfigurationStore(false).getChatInputBarSettings)
    )
    local u32 = usePropSignal(v2)

    return React.createElement(
        Provider,
        {
            value = React.useMemo(
                function()
                    -- Line: 94
                    -- upvalues: FFlagFriendsChatSuggestedUsersXSmallRows (upval), GetChatLayoutStore (upval), u29 (val)
                    -- upvalues: u55 (upval), u32 (val), GetTransparencyStore (upval)
                    return {
                        getChatWindowWidth = if not FFlagFriendsChatSuggestedUsersXSmallRows then
                            nil
                        else
                            GetChatLayoutStore(false).getChatWindowWidth,
                        getChatInputBarSettings = u29,
                        chatWindowSettings = u55,
                        getInterpolators = u32,
                        getTransparencyStore = GetTransparencyStore,
                    }
                end,
                {u29, u32}
            ),
        },
        a1.children
    )
end