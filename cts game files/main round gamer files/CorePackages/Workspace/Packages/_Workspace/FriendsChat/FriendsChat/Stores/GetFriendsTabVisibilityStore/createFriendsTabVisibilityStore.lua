-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Stores.GetFriendsTabVisibilityStore.createFriendsTabVisibilityStore
-- Decompile time: 8.89 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local DataHydration = require(Parent.DataHydration)
local Signals = require(Parent.Signals)
local SharedFlags = require(Parent.SharedFlags)
local GetFriendsChatSettingsStore = require(Parent.AppChat.GetFriendsChatSettingsStore)
local getLocalUserId = require(script.Parent.Parent.Parent.Utils.getLocalUserId)
local FFlagExpChatFriendsRespectWindowEnabled = require(FriendsChat.Flags.FFlagExpChatFriendsRespectWindowEnabled)
local FFlagFriendsChatSuggestedUsers = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsers)
local FIntFriendsChatSuggestedUsersFriendCountThreshold = require(FriendsChat.Flags.FIntFriendsChatSuggestedUsersFriendCountThreshold)
local FFlagExpChatCanShowFriendsTab = SharedFlags.FFlagExpChatCanShowFriendsTab
local FFlagExpChatFriendsTabRequireDefaultChannels = SharedFlags.FFlagExpChatFriendsTabRequireDefaultChannels
local FFlagFriendsChatHasFriendsGate = SharedFlags.FFlagFriendsChatHasFriendsGate
local FFlagExpChatFriendsTabFewFriendsUserExposure = SharedFlags.FFlagExpChatFriendsTabFewFriendsUserExposure
local TextChatService = game:GetService("TextChatService")
local GetAppPolicyStore = require(Parent.UniversalAppPolicy).GetAppPolicyStore
local u60 = nil

if FFlagFriendsChatHasFriendsGate then
    u60 = require(Parent.DataHydration).Friends.FriendsStore.get()
end

local function getLocalUserFriendsCount(a1, a2) -- Line: 40; upvalues: getLocalUserId (val)
    if a1 == nil then
        return nil
    end

    local v1 = getLocalUserId()

    if v1 == nil then
        return nil
    end

    local v2 = a1.GetFriendsCountByUserId((tostring(v1)))

    if v2 then
        return (v2.data(a2))
    end

    return nil
end

return function()
    -- Line: 52
    -- upvalues: GetFriendsChatSettingsStore (val), TextChatService (val), FFlagExpChatFriendsRespectWindowEnabled (val)
    -- upvalues: Signals (val), GetAppPolicyStore (val), FFlagFriendsChatHasFriendsGate (val)
    -- upvalues: FFlagExpChatCanShowFriendsTab (val), getLocalUserId (val), u60 (ref)
    -- upvalues: FFlagFriendsChatSuggestedUsers (val), FFlagExpChatFriendsTabRequireDefaultChannels (val)
    -- upvalues: FFlagExpChatFriendsTabFewFriendsUserExposure (val), DataHydration (val)
    -- upvalues: FIntFriendsChatSuggestedUsersFriendCountThreshold (val)
    local u2 = GetFriendsChatSettingsStore(false)
    local CreateDefaultTextChannels = TextChatService.CreateDefaultTextChannels
    local u21 = nil
    local u31 = nil

    if FFlagExpChatFriendsRespectWindowEnabled then
        local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
        local createSignal = Signals.createSignal
        local Enabled = true

        if ChatWindowConfiguration ~= nil then
            Enabled = ChatWindowConfiguration.Enabled
        end

        local v1, u20 = createSignal(Enabled)
        u21 = v1

        if ChatWindowConfiguration then
            u31 = (ChatWindowConfiguration:GetPropertyChangedSignal("Enabled")):Connect(function()
                -- Line: 66
                -- upvalues: u20 (val), ChatWindowConfiguration (val)
                u20(ChatWindowConfiguration.Enabled)
            end)
        end
    end

    local v2 = Signals.createComputed(function(a1)
        -- Line: 74
        -- upvalues: FFlagExpChatFriendsRespectWindowEnabled (upval), u21 (ref), GetAppPolicyStore (upval)
        -- upvalues: FFlagFriendsChatHasFriendsGate (upval), FFlagExpChatCanShowFriendsTab (upval)
        -- upvalues: getLocalUserId (upval), u60 (upval), FFlagFriendsChatSuggestedUsers (upval), u2 (val)
        -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (upval), CreateDefaultTextChannels (val)
        local v1

        if FFlagExpChatFriendsRespectWindowEnabled and not u21(a1) then
            return false
        end

        local v2 = GetAppPolicyStore(false).getAppPolicy(a1).getCanSeeFriendsTab()
        local v3 = true

        if FFlagFriendsChatHasFriendsGate and FFlagExpChatCanShowFriendsTab then
            v3 = false
            v1 = getLocalUserId()

            if v1 ~= nil then
                local v4 = u60.GetFriendsCountByUserId((tostring(v1)))
                local v5 = if not v4 then nil else v4.data(a1)
                local v6 = false

                if v5 ~= nil then
                    v6 = FFlagFriendsChatSuggestedUsers or v5 > 0
                end

                v3 = v6
            end
        end

        v1 = FFlagExpChatCanShowFriendsTab

        if v1 then
            v1 = v2

            if v1 then
                v1 = v3

                if v1 then
                    v1 = u2.getChatEnabled(a1)

                    if v1 then
                        v1 = false

                        if u2.getChatUserMessagesEnabled(a1) ~= false then
                            v1 = not FFlagExpChatFriendsTabRequireDefaultChannels or CreateDefaultTextChannels
                        end
                    end
                end
            end
        end

        return v1
    end)

    local function isFriendsTabEligible(a1, a2, a3)
        -- Line: 109
        -- upvalues: FFlagExpChatFriendsRespectWindowEnabled (upval), u21 (ref), GetAppPolicyStore (upval)
        -- upvalues: getLocalUserId (upval), FFlagExpChatCanShowFriendsTab (upval), u2 (val)
        -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (upval), CreateDefaultTextChannels (val)
        -- types: a3: function?
        local v1

        if FFlagExpChatFriendsRespectWindowEnabled and not u21(a1) then
            return false
        end

        local v2 = GetAppPolicyStore(false).getAppPolicy(a1).getCanSeeFriendsTab()
        local v3 = true

        if a3 ~= nil then
            if a2 ~= nil then
                local v4 = getLocalUserId()

                if v4 ~= nil then
                    local v5 = a2.GetFriendsCountByUserId((tostring(v4)))
                    v1 = if not v5 then nil else v5.data(a1)
                else
                    v1 = nil
                end
            else
                v1 = nil
            end

            v3 = a3(v1)
        end

        v1 = FFlagExpChatCanShowFriendsTab

        if v1 then
            v1 = v2

            if v1 then
                v1 = v3

                if v1 then
                    v1 = u2.getChatEnabled(a1)

                    if v1 then
                        v1 = false

                        if u2.getChatUserMessagesEnabled(a1) ~= false then
                            v1 = not FFlagExpChatFriendsTabRequireDefaultChannels or CreateDefaultTextChannels
                        end
                    end
                end
            end
        end

        return v1
    end

    if FFlagExpChatFriendsTabFewFriendsUserExposure then
        v2 = Signals.createComputed(function(a1)
            -- Line: 139
            -- upvalues: isFriendsTabEligible (val), u60 (upval), FFlagFriendsChatHasFriendsGate (upval)
            -- upvalues: FFlagExpChatCanShowFriendsTab (upval), FFlagFriendsChatSuggestedUsers (upval)
            return (isFriendsTabEligible(
                a1,
                u60,
                if not FFlagFriendsChatHasFriendsGate then
                    nil
                else
                    if not FFlagExpChatCanShowFriendsTab then
                        nil
                    else
                        function(a1)
                            -- Line: 145
                            -- upvalues: FFlagFriendsChatSuggestedUsers (upval)
                            -- types: a1: number?
                            local v1 = false

                            if a1 ~= nil then
                                v1 = FFlagFriendsChatSuggestedUsers or a1 > 0
                            end

                            return v1
                        end
            ))
        end)
    end

    return {
        getIsFriendsTabVisible = v2,
        getIsEligibleForFewFriendsUserExposure = Signals.createComputed(function(a1)
            -- Line: 157
            -- upvalues: u60 (upval), DataHydration (upval), isFriendsTabEligible (val)
            -- upvalues: FIntFriendsChatSuggestedUsersFriendCountThreshold (upval)
            return (isFriendsTabEligible(
                a1,
                u60 or DataHydration.Friends.FriendsStore.get(),
                function(a1)
                    -- Line: 159
                    -- upvalues: FIntFriendsChatSuggestedUsersFriendCountThreshold (upval)
                    -- types: a1: number?
                    local v1 = false

                    if a1 ~= nil then
                        v1 = a1 < FIntFriendsChatSuggestedUsersFriendCountThreshold
                    end

                    return v1
                end
            ))
        end),
        dispose = function() -- Line: 167; upvalues: u31 (ref)
            if u31 then
                u31:Disconnect()

                u31 = nil
            end
        end,
    }
end