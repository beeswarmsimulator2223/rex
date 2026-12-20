-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetConversationMessageListStore.createConversationMessageListStore
-- Decompile time: 43.76 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)

require(Parent.Promise)

local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local createProxy = SignalsExperimental.createProxy
local ArraySet = require(AppChat.DataStructures.ArraySet)
local FFlagAppChatBatchMessageListPagePublication = require(AppChat.Flags.FFlagAppChatBatchMessageListPagePublication)
local FFlagAppChatIncrementalPaginationProjection = require(AppChat.Flags.FFlagAppChatIncrementalPaginationProjection)
local FFlagAppChatGroupedVariantNeighbourIds = require(AppChat.Flags.FFlagAppChatGroupedVariantNeighbourIds)
local FFlagAppChatRefreshHistoryOnPush = (require(Parent.SharedFlags)).FFlagAppChatRefreshHistoryOnPush

local function newConversationOrdering() -- Line: 166; upvalues: ArraySet (val)
    return {messageIds = ArraySet.new({})}
end

local function newMessagePaginationMetadata() -- Line: 172
    return {isLoading = false, fetchedOldest = false}
end

return function()
    -- Line: 180
    -- upvalues: createProxy (val), FFlagAppChatRefreshHistoryOnPush (val), Signals (val), SignalsExperimental (val)
    -- upvalues: ArraySet (val), FFlagAppChatGroupedVariantNeighbourIds (val)
    -- upvalues: FFlagAppChatIncrementalPaginationProjection (val), Cryo (val)
    -- upvalues: FFlagAppChatBatchMessageListPagePublication (val)
    local u2 = createProxy({})
    local u5 = createProxy({})
    local u8 = createProxy({})
    local u11 = createProxy({})
    local u12 = {}
    local u13 = {}
    local u14 = 0
    local u15 = 0
    local u16 = {}
    local u17 = {}
    local u20 = if not FFlagAppChatRefreshHistoryOnPush then nil else {}

    local function publishMutation(a1, a2, a3, a4, a5)
        -- Line: 248
        -- upvalues: u14 (ref), u12 (val), Signals (upval), u13 (val), u15 (ref), u17 (ref), u16 (ref)
        -- types: a1: string, a2: string, a3: table, a4: table, a5: string?
        local v1
        u14 = u14 + 1

        if u12[a1] == nil then
            local v2
            v1, v2 = Signals.createSignal(nil)
            u12[a1] = v1
            u13[a1] = v2
        end

        local v3 = {
            operation = a2,
            messageIds = table.clone(a3),
            insertedIds = table.clone(a4),
            boundaryMessageId = a5,
            revision = u14,
        }

        if not (u15 > 0) then
            u13[a1](v3)
            return
        end

        v1 = u17[a1]

        if v1 == nil then
            u17[a1] = {}
            table.insert(u16, a1)
        end

        table.insert(v1, v3)
    end

    local function publishQueuedMutations() -- Line: 277; upvalues: u16 (ref), u17 (ref), u13 (val)
        local v1
        local v2 = u16
        local v3 = u17
        u16 = {}
        u17 = {}

        for i, j in v2 do
            v1 = v3[j]

            if #v1 ~= 1 then
                u13[j]({
                    operation = "Batch",
                    messageIds = {},
                    insertedIds = {},
                    revision = v1[#v1].revision,
                    mutations = v1,
                })
            else
                u13[j](v1[1])
            end
        end
    end

    local function addTraceback(a1) -- Line: 300
        if type(a1) == "string" then
            return debug.traceback(a1, 2)
        end

        return a1
    end

    local function getOrDefaultOrdering(a1) -- Line: 325; upvalues: u2 (val), ArraySet (upval); types: a1: string
        local v1 = u2[a1]

        if v1 ~= nil then
            return v1
        end

        return {messageIds = ArraySet.new({})}
    end

    local function getOrDefaultMetadata(a1) -- Line: 333; upvalues: u5 (val); types: a1: string
        local v1 = u5[a1]

        if v1 ~= nil then
            return v1
        end

        return {isLoading = false, fetchedOldest = false}
    end

    local function getNeighbourKey(a1, a2) -- Line: 341; types: a1: string, a2: string
        return a1 .. "\000" .. a2
    end

    local function writeNeighbourIds(a1, a2, a3, a4)
        -- Line: 345
        -- upvalues: u8 (val), u11 (val)
        -- types: a1: string, a2: table, a3: number, a4: number
        local v1

        for i = (math.max(a3, 1)), (math.min(a4, (a2.messageIds:size()))) do
            v1 = a1 .. "\000" .. (a2.messageIds:at(i))
            u8[v1] = (a2.messageIds:at(i - 1))
            u11[v1] = (a2.messageIds:at(i + 1))
        end
    end

    local function clearNeighbourIds(a1, a2)
        -- Line: 353
        -- upvalues: u8 (val), u11 (val)
        -- types: a1: string, a2: table
        local v1

        for i, j in a2 do
            v1 = a1 .. "\000" .. j
            u8[v1] = nil
            u11[v1] = nil
        end
    end

    local function runOrderingWrite(a1)
        -- Line: 362
        -- upvalues: FFlagAppChatGroupedVariantNeighbourIds (upval), SignalsExperimental (upval), u15 (ref)
        -- upvalues: addTraceback (val), publishQueuedMutations (val)
        -- types: a1: function
        if not FFlagAppChatGroupedVariantNeighbourIds then
            a1()
            return
        end

        local u2 = nil
        local u3 = nil

        SignalsExperimental.batch(function()
            -- Line: 310
            -- upvalues: u15 (upval), u2 (ref), u3 (ref), a1 (val), addTraceback (upval), publishQueuedMutations (upval)
            u15 = u15 + 1
            local success, result = xpcall(a1, addTraceback)
            u2 = success
            u3 = result
            u15 = u15 - 1

            if u15 == 0 then
                publishQueuedMutations()
            end
        end)

        if not u2 then
            error(u3, 0)
        end
    end

    local function prependMessagesInternal(a1, a2)
        -- Line: 372
        -- upvalues: u2 (val), ArraySet (upval), FFlagAppChatIncrementalPaginationProjection (upval)
        -- upvalues: publishMutation (val), FFlagAppChatGroupedVariantNeighbourIds (upval), writeNeighbourIds (val)
        -- types: a1: string, a2: table
        local v1 = u2[a1]
        local v2 = if v1 == nil then {messageIds = ArraySet.new({})} else v1
        v1 = v2.messageIds:size()
        local v3 = nil
        local v4 = {}

        if FFlagAppChatIncrementalPaginationProjection then
            v3 = v2.messageIds:at(1)
            local v5 = {}

            for i, j in a2 do
                if not v2.messageIds:has(j) and not v5[j] then
                    v5[j] = true
                    table.insert(v4, j)
                end
            end
        end

        if not v2.messageIds:prependAll(a2) then
            if FFlagAppChatIncrementalPaginationProjection and #a2 > 0 then
                publishMutation(
                    a1,
                    "Prepend",
                    a2,
                    {},
                    nil
                )
            end

            return
        end

        u2[a1] = (table.clone(v2))

        if FFlagAppChatGroupedVariantNeighbourIds then
            writeNeighbourIds(a1, v2, 1, v2.messageIds:size() - v1 + 1)
        end

        if FFlagAppChatIncrementalPaginationProjection then
            publishMutation(a1, "Prepend", a2, v4, v3)
        end
    end

    local function appendMessagesInternal(a1, a2)
        -- Line: 414
        -- upvalues: u2 (val), ArraySet (upval), FFlagAppChatGroupedVariantNeighbourIds (upval), writeNeighbourIds (val)
        -- types: a1: string, a2: table
        local v1 = u2[a1]
        local v2 = if v1 == nil then {messageIds = ArraySet.new({})} else v1
        v1 = v2.messageIds:size()
        local v3 = v2.messageIds:at(v1)
        local v4 = {}

        for i, j in a2 do
            if v2.messageIds:add(j) then
                table.insert(v4, j)
            end
        end

        if #v4 > 0 then
            u2[a1] = (table.clone(v2))
        end

        if FFlagAppChatGroupedVariantNeighbourIds and #v4 > 0 then
            writeNeighbourIds(a1, v2, v1, v2.messageIds:size())
        end

        return v4, v3
    end

    local function appendMessagesAndPublish(a1, a2)
        -- Line: 437
        -- upvalues: appendMessagesInternal (val), FFlagAppChatIncrementalPaginationProjection (upval)
        -- upvalues: publishMutation (val)
        -- types: a1: string, a2: table
        local v1, v2 = appendMessagesInternal(a1, a2)

        if FFlagAppChatIncrementalPaginationProjection and #a2 > 0 then
            publishMutation(a1, "Append", a2, v1, v2)
        end
    end

    local function removeMessageInternal(a1, a2)
        -- Line: 451
        -- upvalues: u2 (val), FFlagAppChatGroupedVariantNeighbourIds (upval), u8 (val), u11 (val)
        -- upvalues: writeNeighbourIds (val), FFlagAppChatIncrementalPaginationProjection (upval), publishMutation (val)
        -- types: a1: string, a2: string
        local v1 = u2[a1]

        if v1 == nil then
            return
        end

        local v2 = v1.messageIds:indexOf(a2)

        if v2 ~= nil and v1.messageIds:remove(a2) then
            u2[a1] = (table.clone(v1))

            if FFlagAppChatGroupedVariantNeighbourIds then
                local v3

                for i, j in {a2} do
                    v3 = a1 .. "\000" .. j
                    u8[v3] = nil
                    u11[v3] = nil
                end

                writeNeighbourIds(a1, v1, v2 - 1, v2)
            end

            if FFlagAppChatIncrementalPaginationProjection then
                publishMutation(
                    a1,
                    "Remove",
                    {a2},
                    {},
                    nil
                )
            end
        end
    end

    local function updatePagination(a1, a2, a3)
        -- Line: 553
        -- upvalues: u5 (val), Cryo (upval)
        -- types: a1: string, a2: string?, a3: boolean
        local v1 = u5[a1]
        local v2 = if v1 == nil then {isLoading = false, fetchedOldest = false} else v1
        u5[a1] = (Cryo.Dictionary.union(
            v2,
            {
                isLoading = false,
                nextPageCursor = if not a2 then
                    v2.nextPageCursor
                else
                    if a2 == "" then v2.nextPageCursor else a2,
                fetchedOldest = a3,
            }
        ))
    end

    local function receivePageInternal(a1, a2, a3)
        -- Line: 562
        -- upvalues: appendMessagesInternal (val), updatePagination (val)
        -- upvalues: FFlagAppChatIncrementalPaginationProjection (upval), publishMutation (val)
        -- types: a1: string, a2: table, a3: string?
        local v1, v2 = appendMessagesInternal(a1, a2)
        local v3 = true

        if a3 ~= nil then
            v3 = a3 == ""
        end

        updatePagination(a1, a3, v3)

        if FFlagAppChatIncrementalPaginationProjection then
            publishMutation(a1, "AppendAndAdvanceCursor", a2, v1, v2)
        end
    end

    local function clearConversationInternal(a1)
        -- Line: 585
        -- upvalues: u20 (val), FFlagAppChatGroupedVariantNeighbourIds (upval), u2 (val), u8 (val), u11 (val), u5 (val)
        -- upvalues: FFlagAppChatIncrementalPaginationProjection (upval), publishMutation (val)
        -- types: a1: string
        if u20 then
            u20[a1] = nil
        end

        if FFlagAppChatGroupedVariantNeighbourIds then
            local v1 = u2[a1]

            if v1 ~= nil then
                local v2

                for i, j in (v1.messageIds:values()) do
                    v2 = a1 .. "\000" .. j
                    u8[v2] = nil
                    u11[v2] = nil
                end
            end
        end

        u2[a1] = nil
        u5[a1] = nil

        if FFlagAppChatIncrementalPaginationProjection then
            publishMutation(
                a1,
                "Reset",
                {},
                {},
                nil
            )
        end
    end

    local function clearInternal()
        -- Line: 608
        -- upvalues: u20 (val), u2 (val), FFlagAppChatGroupedVariantNeighbourIds (upval), u8 (val), u11 (val), u5 (val)
        -- upvalues: FFlagAppChatIncrementalPaginationProjection (upval), u12 (val), publishMutation (val)
        local v1

        if u20 then
            table.clear(u20)
        end

        local v2 = {}
        local v3 = {}
        local v4 = nil
        local v5 = nil

        for i, j in u2, v4, v5 do
            table.insert(v2, i)

            v3[i] = true

            if FFlagAppChatGroupedVariantNeighbourIds and j ~= nil then
                for k, n in (j.messageIds:values()) do
                    v1 = i .. "\000" .. n
                    u8[v1] = nil
                    u11[v1] = nil
                end
            end

            u2[i] = nil
        end

        for m in u5 do
            u5[m] = nil
        end

        if FFlagAppChatIncrementalPaginationProjection then
            for i5 in u12 do
                if not v3[i5] then
                    table.insert(v2, i5)
                end
            end

            for i6, i7 in v2 do
                publishMutation(
                    i7,
                    "Reset",
                    {},
                    {},
                    nil
                )
            end
        end
    end

    return {
        conversations = u2,
        metadata = u5,
        getMutation = function(a1) -- Line: 237; upvalues: u12 (val), Signals (upval), u13 (val); types: a1: string
            local v1 = u12[a1]

            if v1 ~= nil then
                return v1
            end

            local v2, v3 = Signals.createSignal(nil)
            u12[a1] = v2
            u13[a1] = v3

            return v2
        end,
        batchMutations = function(a1)
            -- Line: 308
            -- upvalues: SignalsExperimental (upval), u15 (ref), addTraceback (val), publishQueuedMutations (val)
            -- types: a1: function
            local u1 = nil
            local u2 = nil

            SignalsExperimental.batch(function()
                -- Line: 310
                -- upvalues: u15 (upval), u1 (ref), u2 (ref), a1 (val), addTraceback (upval)
                -- upvalues: publishQueuedMutations (upval)
                u15 = u15 + 1
                local success, result = xpcall(a1, addTraceback)
                u1 = success
                u2 = result
                u15 = u15 - 1

                if u15 == 0 then
                    publishQueuedMutations()
                end
            end)

            if not u1 then
                error(u2, 0)
            end
        end,
        prependMessages = function(a1, a2)
            -- Line: 405
            -- upvalues: prependMessagesInternal (val), FFlagAppChatGroupedVariantNeighbourIds (upval)
            -- upvalues: SignalsExperimental (upval), u15 (ref), addTraceback (val), publishQueuedMutations (val)
            -- types: a1: string, a2: table
            local function u2() -- Line: 406; upvalues: prependMessagesInternal (upval), a1 (val), a2 (val)
                prependMessagesInternal(a1, a2)
            end

            if not FFlagAppChatGroupedVariantNeighbourIds then
                prependMessagesInternal(a1, a2)
                return
            end

            local u4 = nil
            local u5 = nil

            SignalsExperimental.batch(function()
                -- Line: 310
                -- upvalues: u15 (upval), u4 (ref), u5 (ref), u2 (val), addTraceback (upval)
                -- upvalues: publishQueuedMutations (upval)
                u15 = u15 + 1
                local success, result = xpcall(u2, addTraceback)
                u4 = success
                u5 = result
                u15 = u15 - 1

                if u15 == 0 then
                    publishQueuedMutations()
                end
            end)

            if not u4 then
                error(u5, 0)
            end
        end,
        appendMessages = function(a1, a2)
            -- Line: 444
            -- upvalues: appendMessagesInternal (val), FFlagAppChatIncrementalPaginationProjection (upval)
            -- upvalues: publishMutation (val), FFlagAppChatGroupedVariantNeighbourIds (upval)
            -- upvalues: SignalsExperimental (upval), u15 (ref), addTraceback (val), publishQueuedMutations (val)
            -- types: a1: string, a2: table
            local function u2()
                -- Line: 445
                -- upvalues: a1 (val), a2 (val), appendMessagesInternal (upval)
                -- upvalues: FFlagAppChatIncrementalPaginationProjection (upval), publishMutation (upval)
                local v1, v2 = appendMessagesInternal(a1, a2)

                if FFlagAppChatIncrementalPaginationProjection and #a2 > 0 then
                    publishMutation(a1, "Append", a2, v1, v2)
                end
            end

            if not FFlagAppChatGroupedVariantNeighbourIds then
                local v1, v2 = appendMessagesInternal(a1, a2)

                if FFlagAppChatIncrementalPaginationProjection and #a2 > 0 then
                    publishMutation(a1, "Append", a2, v1, v2)
                end

                return
            end

            local u4 = nil
            local u5 = nil

            SignalsExperimental.batch(function()
                -- Line: 310
                -- upvalues: u15 (upval), u4 (ref), u5 (ref), u2 (val), addTraceback (upval)
                -- upvalues: publishQueuedMutations (upval)
                u15 = u15 + 1
                local success, result = xpcall(u2, addTraceback)
                u4 = success
                u5 = result
                u15 = u15 - 1

                if u15 == 0 then
                    publishQueuedMutations()
                end
            end)

            if not u4 then
                error(u5, 0)
            end
        end,
        reconcileHistory = function(a1, a2, a3)
            -- Line: 483
            -- upvalues: u2 (val), ArraySet (upval), Cryo (upval), FFlagAppChatIncrementalPaginationProjection (upval)
            -- upvalues: publishMutation (val), FFlagAppChatGroupedVariantNeighbourIds (upval), writeNeighbourIds (val)
            -- upvalues: SignalsExperimental (upval), u15 (ref), addTraceback (val), publishQueuedMutations (val)
            -- types: a1: string, a2: table, a3: function
            local v1, v2, v3
            local v4 = u2[a1]
            local messageIds = (if v4 == nil then {messageIds = ArraySet.new({})} else v4).messageIds
            v4 = ArraySet.new(a2)
            local v5 = 0

            for i, j in v4:values() do
                v5 = math.max(v5, (messageIds:indexOf(j)) or 0)
            end

            local u176 = ArraySet.new({})
            local v6 = 1

            for k, n in messageIds:values() do
                v1 = v4:indexOf(n)

                if not v1 then
                    v2 = v4:at(v6)

                    while v2 do
                        if messageIds:has(v2) then
                            break
                        end

                        v3 = a3(n, v2)

                        if v3 then
                            break
                        end

                        if v3 == nil and k < v5 then
                            break
                        end

                        u176:add(v2)

                        v6 = v6 + 1
                        v2 = v4:at(v6)
                    end

                    u176:add(n)
                else
                    while v6 <= v1 do
                        u176:add((v4:at(v6)))

                        v6 = v6 + 1
                    end
                end
            end

            local v7 = v4:size()

            for m = v6, v7 do
                u176:add((v4:at(m)))
            end

            if Cryo.List.equals(u176:values(), messageIds:values()) then
                if FFlagAppChatIncrementalPaginationProjection then
                    v7 = v4:values()

                    if #v7 > 0 then
                        publishMutation(
                            a1,
                            "Update",
                            v7,
                            {},
                            nil
                        )
                    end
                end

                return
            end

            local function u105()
                -- Line: 530
                -- upvalues: u176 (val), u2 (upval), a1 (val), FFlagAppChatGroupedVariantNeighbourIds (upval)
                -- upvalues: writeNeighbourIds (upval), FFlagAppChatIncrementalPaginationProjection (upval)
                -- upvalues: publishMutation (upval)
                local v1 = {messageIds = u176}
                u2[a1] = v1

                if FFlagAppChatGroupedVariantNeighbourIds then
                    writeNeighbourIds(a1, v1, 1, u176:size())
                end

                if FFlagAppChatIncrementalPaginationProjection then
                    publishMutation(
                        a1,
                        "Reset",
                        {},
                        {},
                        nil
                    )

                    publishMutation(a1, "Append", u176:values(), u176:values(), nil)
                end
            end

            local u106 = nil
            local u107 = nil

            SignalsExperimental.batch(function()
                -- Line: 310
                -- upvalues: u15 (upval), u106 (ref), u107 (ref), u105 (val), addTraceback (upval)
                -- upvalues: publishQueuedMutations (upval)
                u15 = u15 + 1
                local success, result = xpcall(u105, addTraceback)
                u106 = success
                u107 = result
                u15 = u15 - 1

                if u15 == 0 then
                    publishQueuedMutations()
                end
            end)

            if not u106 then
                error(u107, 0)
            end
        end,
        removeMessage = function(a1, a2)
            -- Line: 471
            -- upvalues: removeMessageInternal (val), FFlagAppChatGroupedVariantNeighbourIds (upval)
            -- upvalues: SignalsExperimental (upval), u15 (ref), addTraceback (val), publishQueuedMutations (val)
            -- types: a1: string, a2: string
            local function u2() -- Line: 472; upvalues: removeMessageInternal (upval), a1 (val), a2 (val)
                removeMessageInternal(a1, a2)
            end

            if not FFlagAppChatGroupedVariantNeighbourIds then
                removeMessageInternal(a1, a2)
                return
            end

            local u4 = nil
            local u5 = nil

            SignalsExperimental.batch(function()
                -- Line: 310
                -- upvalues: u15 (upval), u4 (ref), u5 (ref), u2 (val), addTraceback (upval)
                -- upvalues: publishQueuedMutations (upval)
                u15 = u15 + 1
                local success, result = xpcall(u2, addTraceback)
                u4 = success
                u5 = result
                u15 = u15 - 1

                if u15 == 0 then
                    publishQueuedMutations()
                end
            end)

            if not u4 then
                error(u5, 0)
            end
        end,
        publishMessageUpdates = function(a1, a2) -- Line: 477; upvalues: publishMutation (val); types: a1: string, a2: table
            if #a2 > 0 then
                publishMutation(
                    a1,
                    "Update",
                    a2,
                    {},
                    nil
                )
            end
        end,
        setLoading = function(a1, a2) -- Line: 545; upvalues: u5 (val), Cryo (upval); types: a1: string, a2: boolean
            local v1 = u5[a1]
            local v2 = {isLoading = a2}
            u5[a1] = (Cryo.Dictionary.union(
                if v1 == nil then {isLoading = false, fetchedOldest = false} else v1,
                v2
            ))
        end,
        updatePagination = updatePagination,
        receivePage = function(a1, a2, a3)
            -- Line: 571
            -- upvalues: FFlagAppChatGroupedVariantNeighbourIds (upval), appendMessagesInternal (val)
            -- upvalues: updatePagination (val), FFlagAppChatIncrementalPaginationProjection (upval)
            -- upvalues: publishMutation (val), SignalsExperimental (upval), u15 (ref), addTraceback (val)
            -- upvalues: publishQueuedMutations (val), FFlagAppChatBatchMessageListPagePublication (upval)
            -- types: a1: string, a2: table, a3: string?
            if FFlagAppChatGroupedVariantNeighbourIds then
                local function u4()
                    -- Line: 573
                    -- upvalues: a1 (val), a2 (val), a3 (val), appendMessagesInternal (upval), updatePagination (upval)
                    -- upvalues: FFlagAppChatIncrementalPaginationProjection (upval), publishMutation (upval)
                    local v1 = a1
                    local v2 = a2
                    local v3, v4 = appendMessagesInternal(v1, v2)
                    local v5 = updatePagination
                    local v6 = true

                    if a3 ~= nil then
                        v6 = a3 == ""
                    end

                    v5(v1, a3, v6)

                    if FFlagAppChatIncrementalPaginationProjection then
                        publishMutation(v1, "AppendAndAdvanceCursor", v2, v3, v4)
                    end
                end

                local u5 = nil
                local u6 = nil

                SignalsExperimental.batch(function()
                    -- Line: 310
                    -- upvalues: u15 (upval), u5 (ref), u6 (ref), u4 (val), addTraceback (upval)
                    -- upvalues: publishQueuedMutations (upval)
                    u15 = u15 + 1
                    local success, result = xpcall(u4, addTraceback)
                    u5 = success
                    u6 = result
                    u15 = u15 - 1

                    if u15 == 0 then
                        publishQueuedMutations()
                    end
                end)

                if not u5 then
                    error(u6, 0)
                end

                return
            end

            if FFlagAppChatBatchMessageListPagePublication then
                SignalsExperimental.batch(function()
                    -- Line: 577
                    -- upvalues: a1 (val), a2 (val), a3 (val), appendMessagesInternal (upval), updatePagination (upval)
                    -- upvalues: FFlagAppChatIncrementalPaginationProjection (upval), publishMutation (upval)
                    local v1 = a1
                    local v2 = a2
                    local v3, v4 = appendMessagesInternal(v1, v2)
                    local v5 = updatePagination
                    local v6 = true

                    if a3 ~= nil then
                        v6 = a3 == ""
                    end

                    v5(v1, a3, v6)

                    if FFlagAppChatIncrementalPaginationProjection then
                        publishMutation(v1, "AppendAndAdvanceCursor", v2, v3, v4)
                    end
                end)
                return
            end

            local v1, v2 = appendMessagesInternal(a1, a2)
            local v3 = updatePagination
            local v4 = true

            if a3 ~= nil then
                v4 = a3 == ""
            end

            v3(a1, a3, v4)

            if FFlagAppChatIncrementalPaginationProjection then
                publishMutation(a1, "AppendAndAdvanceCursor", a2, v1, v2)
            end
        end,
        getPushHistory = function(a1) -- Line: 200; upvalues: u20 (val); types: a1: string
            if not u20 then
                return nil
            end

            local v1 = u20[a1]

            if not v1 then
                u20[a1] = {}
            end

            return v1
        end,
        isCurrentPushHistory = function(a1, a2) -- Line: 707; upvalues: u20 (val)
            local v1 = false

            if u20 ~= nil then
                v1 = u20[a1] == a2
            end

            return v1
        end,
        confirmHistoryPage = function(a1, a2, a3, a4) -- Line: 212; upvalues: u20 (val); types: a1: string, a2: string?, a3: table
            local v1

            if a2 and a2 ~= "" then
                return
            end

            if #a3 == 0 then
                return
            end

            if u20 then
                local v2 = u20[a1]

                if not v2 then
                    u20[a1] = {}
                end

                v1 = v2
            else
                v1 = nil
            end

            if not v1 then
                return
            end

            if v1.anchorId and not table.find(a3, v1.anchorId) then
                return
            end

            if v1.backfill then
                v1.backfill.acceptHeadPage(a4, a3)
                return
            end

            v1.anchorId = a3[1]
        end,
        resumePushHistory = function(a1) -- Line: 232; upvalues: u20 (val); types: a1: string
            local v1 = if not u20 then nil else u20[a1]

            if v1 and v1.backfill then
                return (v1.backfill.resume())
            end

            return nil
        end,
        clearConversation = function(a1)
            -- Line: 602
            -- upvalues: clearConversationInternal (val), FFlagAppChatGroupedVariantNeighbourIds (upval)
            -- upvalues: SignalsExperimental (upval), u15 (ref), addTraceback (val), publishQueuedMutations (val)
            -- types: a1: string
            local function u1() -- Line: 603; upvalues: clearConversationInternal (upval), a1 (val)
                clearConversationInternal(a1)
            end

            if not FFlagAppChatGroupedVariantNeighbourIds then
                clearConversationInternal(a1)
                return
            end

            local u3 = nil
            local u4 = nil

            SignalsExperimental.batch(function()
                -- Line: 310
                -- upvalues: u15 (upval), u3 (ref), u4 (ref), u1 (val), addTraceback (upval)
                -- upvalues: publishQueuedMutations (upval)
                u15 = u15 + 1
                local success, result = xpcall(u1, addTraceback)
                u3 = success
                u4 = result
                u15 = u15 - 1

                if u15 == 0 then
                    publishQueuedMutations()
                end
            end)

            if not u3 then
                error(u4, 0)
            end
        end,
        clear = function()
            -- Line: 637
            -- upvalues: clearInternal (val), FFlagAppChatGroupedVariantNeighbourIds (upval)
            -- upvalues: SignalsExperimental (upval), u15 (ref), addTraceback (val), publishQueuedMutations (val)
            local u0 = clearInternal

            if not FFlagAppChatGroupedVariantNeighbourIds then
                u0()
                return
            end

            local u2 = nil
            local u3 = nil

            SignalsExperimental.batch(function()
                -- Line: 310
                -- upvalues: u15 (upval), u2 (ref), u3 (ref), u0 (val), addTraceback (upval)
                -- upvalues: publishQueuedMutations (upval)
                u15 = u15 + 1
                local success, result = xpcall(u0, addTraceback)
                u2 = success
                u3 = result
                u15 = u15 - 1

                if u15 == 0 then
                    publishQueuedMutations()
                end
            end)

            if not u2 then
                error(u3, 0)
            end
        end,
        getIndex = function(a1, a2, a3) -- Line: 641; upvalues: u2 (val); types: a1: string, a2: string
            local v1 = u2(a3)[a1]

            if v1 == nil then
                return nil
            end

            return v1.messageIds:indexOf(a2)
        end,
        getOrderedIds = function(a1, a2) -- Line: 649; upvalues: u2 (val); types: a1: string
            local v1 = u2(a2)[a1]

            if v1 == nil then
                return {}
            end

            return v1.messageIds:values()
        end,
        getPrevId = function(a1, a2, a3) -- Line: 657; upvalues: u2 (val); types: a1: string, a2: string
            local v1 = u2(a3)[a1]

            if v1 == nil then
                return nil
            end

            local v2 = v1.messageIds:indexOf(a2)

            if v2 ~= nil and not (v2 <= 1) then
                return v1.messageIds:at(v2 - 1)
            end

            return nil
        end,
        getNextId = function(a1, a2, a3) -- Line: 669; upvalues: u2 (val); types: a1: string, a2: string
            local v1 = u2(a3)[a1]

            if v1 == nil then
                return nil
            end

            local v2 = v1.messageIds:indexOf(a2)

            if v2 ~= nil and not (v1.messageIds:size() <= v2) then
                return v1.messageIds:at(v2 + 1)
            end

            return nil
        end,
        getNeighbourIds = function(a1, a2, a3) -- Line: 681; upvalues: u8 (val), u11 (val); types: a1: string, a2: string
            local v1 = a1 .. "\000" .. a2
            return {prevId = u8(a3)[v1], nextId = u11(a3)[v1]}
        end,
        getMetadata = function(a1, a2) -- Line: 689; upvalues: u5 (val); types: a1: string
            return u5(a2)[a1]
        end,
    }
end