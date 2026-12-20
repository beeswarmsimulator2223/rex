-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useChatTimeoutDetailsFromHydration
-- Decompile time: 9.17 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydration = require(Parent.DataHydration)
local LuauPolyfill = require(Parent.LuauPolyfill)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local createCurrentTimeSignal = require(Parent.SignalsUtils).createCurrentTimeSignal
local clearTimeout = LuauPolyfill.clearTimeout
local setTimeout = LuauPolyfill.setTimeout

require(AppChat.Models.ConversationChannels)

local GetChatModerationStatusDataHydration = require(AppChat.Stores.GetChatModerationStatusDataHydration)
local getEffectiveChatTimeoutDetails = require(AppChat.Utils.getEffectiveChatTimeoutDetails)
local toTimeoutEntry = require(AppChat.Utils.toTimeoutEntry)
local FFlagAppChatReactiveFeatureRestrictions = require(Parent.SharedFlags).FFlagAppChatReactiveFeatureRestrictions
local u51 = (require(AppChat.Logger)):new(script.Name)

local function areChatTimeoutDetailsEqual(a1, a2) -- Line: 31; upvalues: FFlagAppChatReactiveFeatureRestrictions (val)
    local v1 = false

    if a1.isTimedOut == a2.isTimedOut then
        v1 = false

        if a1.timeoutEndTimestamp == a2.timeoutEndTimestamp then
            v1 = false

            if a1.decisionEventId == a2.decisionEventId then
                v1 = false

                if a1.duration == a2.duration then
                    v1 = not FFlagAppChatReactiveFeatureRestrictions
                        or a1.requiresAcknowledgement == a2.requiresAcknowledgement
                end
            end
        end
    end

    return v1
end

return function(a1)
    -- Line: 42
    -- upvalues: React (val), FFlagAppChatReactiveFeatureRestrictions (val), createCurrentTimeSignal (val)
    -- upvalues: GetChatModerationStatusDataHydration (val), u51 (val), Signals (val)
    -- upvalues: getEffectiveChatTimeoutDetails (val), DataHydration (val), toTimeoutEntry (val)
    -- upvalues: areChatTimeoutDetailsEqual (val), clearTimeout (val), setTimeout (val)
    -- types: a1: table
    local u19
    local u5 = React.useMemo(
        function()
            -- Line: 43
            -- upvalues: FFlagAppChatReactiveFeatureRestrictions (upval), createCurrentTimeSignal (upval)
            if FFlagAppChatReactiveFeatureRestrictions then
                return function() -- Line: 45
                    return DateTime.now().UnixTimestamp
                end
            end

            return createCurrentTimeSignal(1)
        end,
        {}
    )
    local u8 = GetChatModerationStatusDataHydration(false)
    local u10 = false

    if not FFlagAppChatReactiveFeatureRestrictions then
        u19 = u8.getUserStatus()
    else
        local v1, v2 = u8.getCachedUserStatus()
        u19 = v1
        u10 = v2
    end

    local conversationId = a1.conversationId
    local u36 = u19
    local u32 = false

    if conversationId then
        if not FFlagAppChatReactiveFeatureRestrictions then
            u36 = u8.getConversationStatus(conversationId)
        else
            local v3, v4 = u8.getCachedConversationStatus(conversationId)
            u36 = v3
            u32 = v4
        end
    end

    local v5 = {conversationId, u32, u8, u10}
    React.useEffect(
        function()
            -- Line: 73
            -- upvalues: FFlagAppChatReactiveFeatureRestrictions (upval), u10 (ref), u32 (ref), u8 (val)
            -- upvalues: conversationId (val), u51 (upval)
            if FFlagAppChatReactiveFeatureRestrictions then
                if u10 or u32 then
                    (u8.refreshStatuses(
                        if not conversationId then nil else {conversationId}
                    )):catch(function() -- Line: 75; upvalues: u51 (upval)
                        u51:warning("Failed to fetch Party Chat moderation status")
                    end)
                end
            end
        end,
        v5
    )

    local useMemo_2 = React.useMemo
    v5 = {
        conversationId,
        u36.data,
        u36.status,
        u5,
        a1.conversationModerationType,
        u19.data,
        u19.status,
    }
    local u67 = useMemo_2(
        function()
            -- Line: 82
            -- upvalues: Signals (upval), u19 (ref), u36 (ref), getEffectiveChatTimeoutDetails (upval)
            -- upvalues: DataHydration (upval), toTimeoutEntry (upval), conversationId (val), a1 (val), u5 (val)
            -- upvalues: areChatTimeoutDetailsEqual (upval)
            return Signals.createComputed(
                function(a1_2)
                    -- Line: 83
                    -- upvalues: u19 (upval), u36 (upval), getEffectiveChatTimeoutDetails (upval), DataHydration (upval)
                    -- upvalues: toTimeoutEntry (upval), conversationId (upval), a1 (upval), u5 (upval)
                    return getEffectiveChatTimeoutDetails(if (u19.status(a1_2)) == DataHydration.DataStatus.Failed then nil else toTimeoutEntry((u19.data(a1_2))), if not conversationId then nil else if (u36.status(a1_2)) == DataHydration.DataStatus.Failed then nil else toTimeoutEntry((u36.data(a1_2))), a1.conversationModerationType, u5(a1_2))
                end,
                areChatTimeoutDetailsEqual
            )
        end,
        v5
    )

    if FFlagAppChatReactiveFeatureRestrictions then
        local v6 = {conversationId, u67, u8}
        React.useEffect(
            function()
                -- Line: 111
                -- upvalues: Signals (upval), clearTimeout (upval), u67 (val), setTimeout (upval), u8 (val)
                -- upvalues: conversationId (val), u51 (upval)
                local u0 = nil
                local u4 = Signals.createEffect(function(a1)
                    -- Line: 114
                    -- upvalues: u0 (ref), clearTimeout (upval), u67 (upval), setTimeout (upval), u8 (upval)
                    -- upvalues: conversationId (upval), u51 (upval)
                    local v1 = u0

                    if v1 then
                        clearTimeout(v1)

                        u0 = nil
                    end

                    local v2 = u67(a1)
                    local UnixTimestamp = DateTime.now().UnixTimestamp

                    if v2.isTimedOut and UnixTimestamp < v2.timeoutEndTimestamp then
                        u0 = setTimeout(
                            function()
                                -- Line: 125
                                -- upvalues: u0 (upval), u8 (upval), conversationId (upval), u51 (upval)
                                u0 = nil
                                local v1 = if not conversationId then nil else {conversationId}

                                ;(u8.refreshStatuses(v1)):catch(function() -- Line: 127; upvalues: u51 (upval)
                                    u51:warning("Failed to refresh expired Party Chat restriction")
                                end)
                            end,
                            (v2.timeoutEndTimestamp - UnixTimestamp + 1) * 1000
                        )
                    end
                end)

                return function() -- Line: 134; upvalues: u0 (ref), clearTimeout (upval), u4 (val)
                    local v1 = u0

                    if v1 then
                        clearTimeout(v1)
                    end

                    u4()
                end
            end,
            v6
        )
    end

    return u67
end