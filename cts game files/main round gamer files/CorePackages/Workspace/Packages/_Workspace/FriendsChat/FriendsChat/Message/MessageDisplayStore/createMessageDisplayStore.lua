-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.MessageDisplayStore.createMessageDisplayStore
-- Decompile time: 9.73 ms

local v1
local Parent = script:FindFirstAncestor("FriendsChat").Parent
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)
local GetConversationMessageStore = require(Parent.AppChat.GetConversationMessageStore)
local classifyMessage = require(script.Parent.classifyMessage)
local buildRowDisplay = require(script.Parent.buildRowDisplay)
local createFrozenSortTimes = require(script.Parent.createFrozenSortTimes)
local createGetIsGroup = require(script.Parent.createGetIsGroup)
local resolveNameInfos = require(script.Parent.resolveNameInfos)
local getLocalUserId = require(script.Parent.Parent.Parent.Utils.getLocalUserId)
local u49 = {}

return function(a1, a2)
    -- Line: 54
    -- upvalues: createFrozenSortTimes (val), createGetIsGroup (val), resolveNameInfos (val), getLocalUserId (val)
    -- upvalues: Signals (val), GetConversationMessageStore (val), u49 (val), classifyMessage (val), Cryo (val)
    -- upvalues: buildRowDisplay (val)
    -- types: a2: string?
    local u2 = {}
    local u4 = createFrozenSortTimes()
    local u7 = createGetIsGroup(a2)

    local function resolveForRowSpec(a1, a2)
        -- Line: 64
        -- upvalues: resolveNameInfos (upval), getLocalUserId (upval), u7 (val)
        if a1.kind ~= "userText" and a1.kind ~= "hiddenUser" then
            if a1.kind == "replyHeader" then
                return {
                    namesByUserId = resolveNameInfos(
                        {a1.senderUserId, a1.repliedToUserId},
                        a2
                    ),
                    localUserId = getLocalUserId(),
                    isGroup = u7(a2),
                }
            end

            return {}
        end

        return {
            namesByUserId = resolveNameInfos(
                {a1.senderUserId},
                a2
            ),
        }
    end

    local function getMessageRowSpecs(a1)
        -- Line: 78
        -- upvalues: u2 (val), Signals (upval), GetConversationMessageStore (upval), u49 (upval)
        -- upvalues: classifyMessage (upval)
        -- types: a1: string
        local v1 = u2[a1]

        if v1 == nil then
            u2[a1] = (Signals.createComputed(function(a1_2)
                -- Line: 81
                -- upvalues: GetConversationMessageStore (upval), a1 (val), u49 (upval), classifyMessage (upval)
                local v1 = GetConversationMessageStore(a1_2).getMessage(a1, a1_2)

                if v1 == nil then
                    return u49
                end

                return classifyMessage(v1)
            end))
        end

        return v1
    end

    local u13 = Signals.createComputed(function(a1_2)
        -- Line: 96
        -- upvalues: a1 (val), u2 (val), Signals (upval), GetConversationMessageStore (upval), u49 (upval)
        -- upvalues: classifyMessage (upval), u4 (val)
        local count, v1, v2, v3
        local v4 = {}
        local v5 = 0
        local v6 = (a1(a1_2))
        local v7 = nil
        local v8 = nil

        for i, j in v6, v7, v8 do
            v1 = u2[j]

            if v1 == nil then
                v1 = Signals.createComputed(function(a1)
                    -- Line: 81
                    -- upvalues: GetConversationMessageStore (upval), j (val), u49 (upval), classifyMessage (upval)
                    local v1 = GetConversationMessageStore(a1).getMessage(j, a1)

                    if v1 == nil then
                        return u49
                    end

                    return classifyMessage(v1)
                end)
                u2[j] = v1
            end

            v3 = #v1(v9)

            if v3 ~= 0 then
                if 50 < v5 + v3 then
                    break
                end

                v5 = v5 + v3
                table.insert(
                    v4,
                    {sourceId = j, count = v3, sortTime = u4(j, v9)}
                )
            end
        end

        table.sort(
            v4,
            function(a1, a2) -- Line: 122
                if a1.sortTime ~= a2.sortTime then
                    return a1.sortTime < a2.sortTime
                end

                return a1.sourceId < a2.sourceId
            end
        )

        v6 = {}
        v7 = {}
        local v10 = nil
        local v11 = nil

        for k, n in v4, v10, v11 do
            count = n.count

            for m = 1, count do
                v2 = ("%*_%*"):format(n.sourceId, m)
                table.insert(v6, v2)

                v7[v2] = {messageId = n.sourceId, rowIndex = m}
            end
        end

        return {idList = v6, idToHandle = v7}
    end)

    return {
        getDisplayIds = Signals.createComputed(
            function(a1) -- Line: 142; upvalues: u13 (val)
                return u13(a1).idList
            end,
            Cryo.List.equals
        ),
        getDisplayFromId = function(a1, a2, a3)
            -- Line: 150
            -- upvalues: u13 (val), u2 (val), Signals (upval), GetConversationMessageStore (upval), u49 (upval)
            -- upvalues: classifyMessage (upval), buildRowDisplay (upval), resolveForRowSpec (val)
            -- types: a1: string?
            if a1 == nil then
                return nil
            end

            local v1 = u13(false).idToHandle[a1]

            if v1 == nil then
                return nil
            end

            local messageId = v1.messageId
            local v2 = u2[messageId]

            if v2 == nil then
                u2[messageId] = (Signals.createComputed(function(a1)
                    -- Line: 81
                    -- upvalues: GetConversationMessageStore (upval), messageId (val), u49 (upval)
                    -- upvalues: classifyMessage (upval)
                    local v1 = GetConversationMessageStore(a1).getMessage(messageId, a1)

                    if v1 == nil then
                        return u49
                    end

                    return classifyMessage(v1)
                end))
            end

            v2 = v2(a2)
            local v3 = v2[v1.rowIndex]

            if v3 == nil then
                return nil
            end

            return buildRowDisplay(
                v3,
                resolveForRowSpec(v3, a2),
                a3 or {}
            )
        end,
        getMessageIdFromDisplayId = function(a1) -- Line: 169; upvalues: u13 (val); types: a1: string?
            if a1 == nil then
                return nil
            end

            local v1 = u13(false).idToHandle[a1]

            if v1 then
                return v1.messageId
            end

            return nil
        end,
    }
end