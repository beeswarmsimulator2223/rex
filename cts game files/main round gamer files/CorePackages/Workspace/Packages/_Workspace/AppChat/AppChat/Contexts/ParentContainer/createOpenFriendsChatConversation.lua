-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Contexts.ParentContainer.createOpenFriendsChatConversation
-- Decompile time: 4.07 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Promise = require(Parent.Promise)
local ChatSessionRefCount = require(AppChat.Hooks.ChatSessionRefCount)

return function(a1) -- Line: 16; upvalues: ChatSessionRefCount (val), Promise (val); types: a1: table
    local u1 = nil
    local u2 = 0

    return function(a1_2)
        -- Line: 23
        -- upvalues: ChatSessionRefCount (upval), u1 (ref), u2 (ref), Promise (upval), a1 (val)
        -- types: a1_2: string
        ChatSessionRefCount.reserve()

        if u1 ~= nil then
            u1:cancel()
        end

        u2 = u2 + 1
        local u11 = u2
        local u12 = true

        local function cancelReservation() -- Line: 35; upvalues: u12 (ref), ChatSessionRefCount (upval)
            if not u12 then
                return
            end

            u12 = false
            ChatSessionRefCount.acquire()
            ChatSessionRefCount.release()
        end

        local u37 = (((((Promise.resolve()):andThen(function() -- Line: 48; upvalues: a1 (upval), a1_2 (val)
            if not a1.isChatAvailable() then
                return false
            end

            return a1.openConversation(a1_2)
        end)):andThen(function(a1_2) -- Line: 54; upvalues: a1 (upval)
            if not a1_2 then
                return false
            end

            return a1.requestSelectFriendsTab()
        end)):andThen(function(a1_2) -- Line: 60; upvalues: a1 (upval), u11 (val), u2 (upval), u12 (ref)
            if not a1_2 then
                return false
            end

            a1.ensureOpenChat(function() -- Line: 64; upvalues: u11 (upval), u2 (upval)
                return u11 == u2
            end)

            u12 = false

            return true
        end)):catch(function() -- Line: 70
            return false
        end)):andThen(function(a1) -- Line: 73; upvalues: u12 (ref), ChatSessionRefCount (upval)
            if not a1 then
                if not u12 then
                    return a1
                end

                u12 = false
                ChatSessionRefCount.acquire()
                ChatSessionRefCount.release()
            end

            return a1
        end)
        local u41 = Promise.new(function(a1, a2, a3)
            -- Line: 80
            -- upvalues: u12 (ref), ChatSessionRefCount (upval), u37 (val)
            a3(function() -- Line: 81; upvalues: u12 (upval), ChatSessionRefCount (upval), u37 (upval)
                if u12 then
                    u12 = false
                    ChatSessionRefCount.acquire()
                    ChatSessionRefCount.release()
                end

                u37:cancel()
            end)

            u37:andThen(a1, a2)
        end)

        u37:finally(function() -- Line: 87; upvalues: u37 (val), Promise (upval), u41 (val)
            if (u37:getStatus()) == Promise.Status.Cancelled then
                u41:cancel()
            end
        end)

        u1 = u41

        return u41
    end
end