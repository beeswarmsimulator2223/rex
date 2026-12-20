-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.FriendsChatExperimentExposureEventReceiver
-- Decompile time: 5.52 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local SharedFlags = require(Parent.SharedFlags)
local FStringAppChatFriendsTabIxpLayer = require(AppChat.Flags.FStringAppChatFriendsTabIxpLayer)
local FFlagFriendsChatUseViewRecyclerConversationList = require(AppChat.Flags.FFlagFriendsChatUseViewRecyclerConversationList)
local GetFriendsChatSettingsStore = require(AppChat.Stores.GetFriendsChatSettingsStore)
local IXPNavigationUtils = require(AppChat.Utils.IXPNavigationUtils)
local FFlagExpChatFriendsTabRequireDefaultChannels = SharedFlags.FFlagExpChatFriendsTabRequireDefaultChannels
local FFlagFriendsChatHasFriendsGate = SharedFlags.FFlagFriendsChatHasFriendsGate
local Players = game:GetService("Players")
local u42 = SharedFlags.FFlagFriendsChatSuggestedUsers and FFlagFriendsChatUseViewRecyclerConversationList
local GetAppPolicyStore = require(Parent.UniversalAppPolicy).GetAppPolicyStore
local u55 = nil

if FFlagFriendsChatHasFriendsGate then
    u55 = require(Parent.DataHydration).Friends.FriendsStore.get()
end

local u60 = IXPNavigationUtils.createExposureHandler(FStringAppChatFriendsTabIxpLayer)

return function()
    -- Line: 31
    -- upvalues: GetFriendsChatSettingsStore (val), React (val), Signals (val), GetAppPolicyStore (val)
    -- upvalues: FFlagFriendsChatHasFriendsGate (val), Players (val), u55 (ref), u42 (val)
    -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (val), SignalsReact (val), u60 (val)
    local u2 = GetFriendsChatSettingsStore(false)
    local u7 = React.useMemo(
        function() -- Line: 36
            return game:GetService("TextChatService").CreateDefaultTextChannels
        end,
        {}
    )
    local v1 = {u2, u7}
    local u18 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 39
                -- upvalues: Signals (upval), GetAppPolicyStore (upval), FFlagFriendsChatHasFriendsGate (upval)
                -- upvalues: Players (upval), u55 (upval), u42 (upval), u2 (val)
                -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (upval), u7 (val)
                return Signals.createComputed(function(a1)
                    -- Line: 40
                    -- upvalues: GetAppPolicyStore (upval), FFlagFriendsChatHasFriendsGate (upval), Players (upval)
                    -- upvalues: u55 (upval), u42 (upval), u2 (upval)
                    -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (upval), u7 (upval)
                    local v1 = GetAppPolicyStore(false).getAppPolicy(a1).getCanSeeFriendsTab()
                    local v2 = true

                    if FFlagFriendsChatHasFriendsGate then
                        v2 = false
                        local LocalPlayer = Players.LocalPlayer

                        if LocalPlayer then
                            local v3 = u55.GetFriendsCountByUserId((tostring(LocalPlayer.UserId)))
                            local v4 = if not v3 then nil else v3.data(a1)
                            local v5 = false

                            if v4 ~= nil then
                                v5 = u42 or v4 > 0
                            end

                            v2 = v5
                        end
                    end

                    local v6 = v1

                    if v6 then
                        v6 = v2

                        if v6 then
                            v6 = u2.getChatEnabled(a1)

                            if v6 then
                                v6 = false

                                if u2.getChatUserMessagesEnabled(a1) ~= false then
                                    v6 = not FFlagExpChatFriendsTabRequireDefaultChannels or u7
                                end
                            end
                        end
                    end

                    return v6
                end)
            end,
            v1
        ))
    )
    local v2 = {u18}

    React.useEffect(
        function() -- Line: 68; upvalues: u18 (val), u60 (upval)
            if u18 then
                u60()
            end
        end,
        v2
    )

    return nil
end