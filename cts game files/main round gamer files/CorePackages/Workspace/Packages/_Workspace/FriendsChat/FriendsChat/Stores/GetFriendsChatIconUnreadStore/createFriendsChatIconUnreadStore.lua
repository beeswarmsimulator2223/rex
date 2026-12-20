-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Stores.GetFriendsChatIconUnreadStore.createFriendsChatIconUnreadStore
-- Decompile time: 2.53 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local Signals = require(Parent.Signals)
local InExperienceAppChatModal = require(Parent.AppChat.InExperienceAppChatModal)
local GetFriendsTabVisibilityStore = require(script.Parent.Parent.GetFriendsTabVisibilityStore)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed

return function()
    -- Line: 41
    -- upvalues: createSignal (val), createComputed (val), GetFriendsTabVisibilityStore (val)
    -- upvalues: InExperienceAppChatModal (val)
    local u2, u3 = createSignal(0)
    local u4 = 0
    local u5 = false
    local v1 = createComputed(function(a1) -- Line: 50; upvalues: GetFriendsTabVisibilityStore (upval), u2 (val)
        if not GetFriendsTabVisibilityStore(a1).getIsFriendsTabVisible(a1) then
            return 0
        end

        return u2(a1)
    end)
    local default = InExperienceAppChatModal.default

    if default.hasReceivedInitialUnreadCount then
        local unreadCount = default.unreadCount
        u5 = true
        u4 = unreadCount or 0

        u3(0)
    end

    default.initialUnreadCountSignal.Event:Connect(function(a1)
        -- Line: 57
        -- upvalues: u5 (ref), u4 (ref), u3 (val)
        -- types: a1: number
        u5 = true
        u4 = a1

        u3(0)
    end)

    default.unreadCountSignal.Event:Connect(function(a1)
        -- Line: 63
        -- upvalues: u5 (ref), GetFriendsTabVisibilityStore (upval), u4 (ref), u3 (val), u2 (val)
        -- types: a1: number
        if u5 and GetFriendsTabVisibilityStore(false).getIsFriendsTabVisible(false) then
            local v1 = a1 - u4

            if v1 > 0 then
                u3(u2(false) + v1)
            end
        end

        u4 = a1
    end)

    return {
        getUnreadCountToDisplay = v1,
        clearDisplayCount = function() -- Line: 75; upvalues: u3 (val)
            u3(0)
        end,
    }
end