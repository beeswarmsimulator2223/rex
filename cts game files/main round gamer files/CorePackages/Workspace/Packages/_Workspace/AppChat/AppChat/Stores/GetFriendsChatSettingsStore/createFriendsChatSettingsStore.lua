-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetFriendsChatSettingsStore.createFriendsChatSettingsStore
-- Decompile time: 10.79 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local GetFriendsChatMetadataStore = require(AppChat.Stores.GetFriendsChatMetadataStore)
local FFlagAppChatUseSignalsForChatSettings = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)
local u32 = (require(AppChat.Logger)):new(script.Name)

return function()
    -- Line: 28
    -- upvalues: GetFriendsChatMetadataStore (val), Signals (val), FFlagAppChatUseSignalsForChatSettings (val)
    -- upvalues: RetrievalStatus (val), SharedFlags (val), u32 (val)
    local u2 = GetFriendsChatMetadataStore(false)
    local u6, u7 = Signals.createSignal(Enum.ChatRestrictionStatus.Unknown)
    local u11, u12 = Signals.createSignal(nil)
    local u16, u17 = Signals.createSignal(false)
    local u25 = Signals.createComputed(function(a1)
        -- Line: 63
        -- upvalues: u2 (val), u6 (val), FFlagAppChatUseSignalsForChatSettings (upval), u11 (val)
        local v1 = u2.getCachedFriendsChatMetadata(a1).data(a1)
        local v2 = u6(a1)

        if FFlagAppChatUseSignalsForChatSettings and v2 == Enum.ChatRestrictionStatus.Unknown then
            v2 = u11(a1) or v2
        end

        local v3 = false

        if v1 ~= nil then
            v3 = false

            if v2 ~= Enum.ChatRestrictionStatus.Unknown then
                v3 = false

                if v1.isChatEnabled == true then
                    v3 = v2 == Enum.ChatRestrictionStatus.NotRestricted
                end
            end
        end

        return v3
    end)
    local v1 = Signals.createComputed(function(a1) -- Line: 75; upvalues: u2 (val), u16 (val)
        local v1 = u2.getCachedFriendsChatMetadata(a1).data(a1)
        local v2 = false

        if v1 ~= nil then
            v2 = false

            if v1.isChatEnabled == true then
                v2 = v1.isGroupChatEnabledByPrivacySetting == "enabled"
            end
        end

        return v2 ~= u16(a1)
    end)
    local u33 = Signals.createComputed(function(a1) -- Line: 83; upvalues: u2 (val)
        local v1 = u2.getCachedFriendsChatMetadata(a1).data(a1)

        if v1 then
            return v1.isChatUserMessagesEnabled
        end

        return nil
    end)
    local v2 = Signals.createComputed(function(a1) -- Line: 88; upvalues: u2 (val), u11 (val), RetrievalStatus (upval)
        if u2.getCachedFriendsChatMetadata(a1).data(a1) ~= nil and u11(a1) ~= nil then
            return RetrievalStatus.Done
        end

        return RetrievalStatus.NotStarted
    end)
    local v3 = Signals.createComputed(function(a1) -- Line: 95; upvalues: u2 (val)
        local v1 = u2.getCachedFriendsChatMetadata(a1).data(a1)
        local v2 = false

        if v1 ~= nil then
            v2 = v1.isChatEnabledByPrivacySetting == "enabled"
        end

        return v2
    end)
    local v4 = Signals.createComputed(function(a1) -- Line: 100; upvalues: u2 (val)
        local v1 = u2.getCachedFriendsChatMetadata(a1).data(a1)
        local v2 = false

        if v1 ~= nil then
            v2 = v1.isChatEnabledByGlobalRules == "enabled"
        end

        return v2
    end)
    local v5 = Signals.createComputed(function(a1) -- Line: 105; upvalues: u6 (val)
        return (u6(a1)) == Enum.ChatRestrictionStatus.NotRestricted
    end)
    local v6 = if not SharedFlags.FFlagDebugFriendsChat then
        function() -- Line: 121
        end
    else
        Signals.createEffect(function(a1)
            -- Line: 110
            -- upvalues: u2 (val), u32 (upval), u25 (val), u6 (val), u33 (val)
            local v1 = u2.getCachedFriendsChatMetadata(a1).data(a1)
            u32:debug((("Friends Chat eligibility: chatEnabled=%*"):format((tostring((u25(a1)))))) .. ((" (accountChatEnabled=%*,"):format((tostring(if not v1 then nil else v1.isChatEnabled)))) .. ((" privacySetting=%*,"):format((tostring(if not v1 then nil else v1.isChatEnabledByPrivacySetting)))) .. ((" globalRules=%*,"):format((tostring(if not v1 then nil else v1.isChatEnabledByGlobalRules)))) .. ((" thirdPartyStatus=%*);"):format((tostring((u6(a1)))))) .. ((" chatUserMessagesEnabled=%*"):format((tostring((u33(a1)))))))
        end)

    return {
        getThirdPartyChatRestrictionStatus = u6,
        getChatEnabled = u25,
        getGroupChatEnabled = v1,
        getChatUserMessagesEnabled = u33,
        getRetrievalStatus = v2,
        getPrivacySettingsEnabled = v3,
        getGlobalRulesEnabled = v4,
        getThirdPartyPrivacySettingsEnabled = v5,
        setThirdPartyChatRestrictionStatus = function(a1) -- Line: 40; upvalues: u7 (val), u12 (val), u2 (val); types: a1: userdata
            u7(a1)

            if a1 ~= Enum.ChatRestrictionStatus.Unknown then
                u12(a1)
                return
            end

            if u2.getCachedFriendsChatMetadata(false).data(false) == nil then
                u12(nil)
            end
        end,
        toggleDebugGroupChatEnabled = function() -- Line: 49; upvalues: u17 (val), u16 (val)
            u17(not u16(false))
        end,
        clearDebugGroupChatToggle = function() -- Line: 53; upvalues: u17 (val)
            u17(false)
        end,
        reset = function() -- Line: 57; upvalues: u7 (val), u12 (val), u17 (val)
            u7(Enum.ChatRestrictionStatus.Unknown)
            u12(nil)
            u17(false)
        end,
        dispose = v6,
    }
end