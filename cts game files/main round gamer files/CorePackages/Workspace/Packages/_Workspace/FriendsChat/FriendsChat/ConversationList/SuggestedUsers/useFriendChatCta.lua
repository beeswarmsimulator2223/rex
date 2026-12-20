-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.useFriendChatCta
-- Decompile time: 8.97 ms

local v1
local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local UserList = require(Parent.UserList)
local ConversationChannels = require(Parent.AppChat.ConversationChannels)
local GetConversationStore = require(Parent.AppChat.GetConversationStore)
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonTypes = UserList.Enums.ButtonTypes
local u35 = Signals.createComputed(function() -- Line: 18
    return nil
end)

local function NOOP() -- Line: 22
end

local function findOneToOneConversationId(a1, a2)
    -- Line: 24
    -- upvalues: ConversationChannels (val)
    -- types: a1: table, a2: string
    local v1
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        v1 = true

        if j.type ~= ConversationChannels.Type.OneToOne then
            v1 = j.source == ConversationChannels.Source.Friends
        end

        if v1 and j.participants and table.find(j.participants, v4) then
            return j.id
        end
    end

    return nil
end

local function useOneToOneConversationId(a1, a2)
    -- Line: 35
    -- upvalues: React (val), u35 (val), GetConversationStore (val), Signals (val), findOneToOneConversationId (val)
    -- upvalues: SignalsReact (val)
    -- types: a1: string, a2: boolean
    return SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 36
                -- upvalues: a2 (val), u35 (upval), GetConversationStore (upval), Signals (upval)
                -- upvalues: findOneToOneConversationId (upval), a1 (val)
                if not a2 then
                    return u35
                end

                local u4 = GetConversationStore(false)

                return Signals.createComputed(function(a1_2)
                    -- Line: 41
                    -- upvalues: findOneToOneConversationId (upval), u4 (val), a1 (upval)
                    return (findOneToOneConversationId(u4.getConversations(a1_2), a1))
                end)
            end,
            {a1, a2}
        ))
    )
end

return function(a1, a2, a3)
    -- Line: 48
    -- upvalues: useOneToOneConversationId (val), React (val), ButtonTypes (val), ButtonVariant (val), NOOP (val)
    -- upvalues: UserList (val)
    -- types: a1: string, a2: boolean, a3: function?
    local u6 = useOneToOneConversationId(a1, a2)
    local v1 = {u6, a3}
    local u13 = React.useMemo(
        function() -- Line: 54; upvalues: u6 (val), a3 (val)
            if u6 ~= nil and a3 ~= nil then
                return function() -- Line: 58; upvalues: a3 (upval), u6 (upval)
                    a3(u6)
                end
            end

            return nil
        end,
        v1
    )
    local v2 = {u13}

    return React.useMemo(
        function()
            -- Line: 62
            -- upvalues: ButtonTypes (upval), ButtonVariant (upval), u13 (val), NOOP (upval), UserList (upval)
            return {
                type = ButtonTypes.Chat,
                variant = ButtonVariant.Standard,
                onActivated = u13 or NOOP,
                isDisabled = if u13 ~= nil then nil else true,
                minWidth = UserList.DefaultPrimaryCtaMinWidth,
                maxWidth = UserList.DefaultPrimaryCtaMaxWidth,
            }
        end,
        v2
    ), u13
end