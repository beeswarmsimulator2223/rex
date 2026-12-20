-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.createChannelMessagesStore
-- Decompile time: 16.81 ms

local Parent = (script:FindFirstAncestor("TextChannelWindow")).Parent
local Signals = require(Parent.Signals)

require(script.Parent.Message)

return function(a1) -- Line: 57; upvalues: Signals (val); types: a1: table?
    local u1 = {}

    local function getOrCreate(a1) -- Line: 61; upvalues: u1 (val), Signals (upval); types: a1: userdata
        if not u1[a1] then
            local u6, v1 = Signals.createSignal({})
            local u11, v2 = Signals.createSignal({})
            u1[a1] = {
                getByMessageId = u6,
                setByMessageId = v1,
                getOrderedIds = u11,
                setOrderedIds = v2,
                getMessages = Signals.createComputed(function(a1) -- Line: 66; upvalues: u11 (val), u6 (val)
                    local v1
                    local v2 = u11(a1)
                    local v3 = u6(a1)
                    local v4 = table.create(#v2)

                    for i, j in v2 do
                        v1 = v3[j]

                        if v1 then
                            table.insert(v4, v1)
                        end
                    end

                    return v4
                end),
                messageGetters = {},
            }
        end

        return u1[a1]
    end

    local function upsertMessage(a1, a2) -- Line: 91; upvalues: getOrCreate (val); types: a1: userdata
        local v1 = getOrCreate(a1)
        local messageId = a2.messageId

        v1.setByMessageId(function(a1) -- Line: 95; upvalues: messageId (val), a2 (val)
            local v1 = table.clone(a1)
            v1[messageId] = a2

            return v1
        end)

        local u9 = {}
        v1.setOrderedIds(function(a1) -- Line: 102; upvalues: messageId (val), u9 (val)
            local v1 = nil

            for i, j in a1, nil, v1 do
                if j == messageId then
                    return a1
                end
            end

            local v2 = table.clone(a1)
            table.insert(v2, messageId)

            if not (#v2 > 200) then
                return v2
            end

            local v3 = table.create(200)
            table.move(v2, #v2 - 200 + 1, #v2, 1, v3)

            if u9 then
                v1 = #v2 - 200

                for k = 1, v1 do
                    table.insert(u9, v2[k])
                end
            end

            return v3
        end)

        if u9 and #u9 > 0 then
            v1.setByMessageId(function(a1) -- Line: 126; upvalues: u9 (val)
                local v1 = table.clone(a1)

                for i, j in u9 do
                    v1[j] = nil
                end

                return v1
            end)

            for i, j in u9 do
                v1.messageGetters[j] = nil
            end
        end
    end

    local function isHistorical(a1) -- Line: 139
        local v1 = false

        if a1 ~= nil then
            v1 = a1.isHistorical == true
        end

        return v1
    end

    return {
        insertHistorical = function(a1_2, a2) -- Line: 146; upvalues: a1 (val), getOrCreate (val); types: a1_2: userdata, a2: table
            local v1 = if not a1 then
                nil
            else
                if not a1.getHistoryArm then nil else a1.getHistoryArm()

            if v1 and #a2 ~= 0 then
                local messageId_2, v2, v3
                local v4 = getOrCreate(a1_2)
                local v5 = v4.getByMessageId(false)
                local v6 = v4.getOrderedIds(false)
                local v7 = 0
                local v8 = nil
                local v9 = nil

                for i, j in v6, v8, v9 do
                    v3 = v5[j]
                    v2 = false

                    if v3 ~= nil then
                        v2 = v3.isHistorical == true
                    end

                    if not v2 then
                        break
                    end

                    v7 = v7 + 1
                end

                local v10 = if not (0 < v1.maxAgeSeconds) then
                    nil
                else
                    (workspace:GetServerTimeNow()) - v1.maxAgeSeconds
                local u189 = {}
                v9 = {}
                local v11 = nil
                v2 = nil

                for k, n in a2, v11, v2 do
                    messageId_2 = n.messageId

                    if v5[messageId_2] == nil and not v9[messageId_2] then
                        v9[messageId_2] = true

                        if n.content ~= "" then
                            if not v10 or not (n.timestamp.UnixTimestamp < v10) then
                                table.insert(u189, n)
                            end
                        end
                    end
                end

                if #u189 == 0 then
                    return
                end

                local v12 = #v6 - v7
                v11 = math.max(0, (math.min(v1.maxCount, 200 - v12)))
                v2 = table.move(v6, 1, v7, 1, table.create(v7 + #u189))

                for m, i5 in u189 do
                    table.insert(v2, i5.messageId)
                end

                v3 = math.max(0, #v2 - v11)
                local u126 = table.move(v2, 1, v3, 1, table.create(v3))
                local u136 = table.move(v2, v3 + 1, #v2, 1, table.create(v11 + v12))

                table.move(v6, v7 + 1, #v6, #u136 + 1, u136)

                v4.setByMessageId(function(a1) -- Line: 197; upvalues: u189 (val), u126 (val)
                    local v1 = table.clone(a1)

                    for i, j in u189 do
                        v1[j.messageId] = j
                    end

                    for k, n in u126 do
                        v1[n] = nil
                    end

                    return v1
                end)

                v4.setOrderedIds(function() -- Line: 207; upvalues: u136 (val)
                    return u136
                end)

                for i6, i7 in u126 do
                    v4.messageGetters[i7] = nil
                end

                if a1 and a1.logHistoryExposure then
                    a1.logHistoryExposure()
                end
            end
        end,
        upsertMessage = upsertMessage,
        removeMessage = function(a1, a2) -- Line: 219; upvalues: getOrCreate (val); types: a1: userdata, a2: string
            local v1 = getOrCreate(a1)
            v1.setByMessageId(function(a1) -- Line: 222; upvalues: a2 (val)
                if a1[a2] == nil then
                    return a1
                end

                local v1 = table.clone(a1)
                v1[a2] = nil

                return v1
            end)

            v1.setOrderedIds(function(a1) -- Line: 231; upvalues: a2 (val)
                local v1 = table.find(a1, a2)

                if not v1 then
                    return a1
                end

                local v2 = table.clone(a1)
                table.remove(v2, v1)

                return v2
            end)
        end,
        insertIfAbsent = function(a1, a2) -- Line: 242; upvalues: getOrCreate (val), upsertMessage (val); types: a1: userdata
            if (getOrCreate(a1).getByMessageId(false))[a2.messageId] ~= nil then
                return
            end

            upsertMessage(a1, a2)
        end,
        removeChannelEntry = function(a1) -- Line: 250; upvalues: u1 (val); types: a1: userdata
            u1[a1] = nil
        end,
        clearChannel = function(a1) -- Line: 254; upvalues: u1 (val); types: a1: userdata
            local v1 = u1[a1]

            if not v1 then
                return
            end

            v1.setByMessageId(function() -- Line: 259
                return {}
            end)

            v1.setOrderedIds(function() -- Line: 262
                return {}
            end)

            table.clear(v1.messageGetters)
        end,
        getMessagesForChannel = function(a1) -- Line: 268; upvalues: getOrCreate (val); types: a1: userdata
            return getOrCreate(a1).getMessages
        end,
        getMessageById = function(a1, a2) -- Line: 272; upvalues: getOrCreate (val), Signals (upval); types: a1: userdata, a2: string
            local u4 = getOrCreate(a1)

            if not u4.messageGetters[a2] then
                u4.messageGetters[a2] = (Signals.createComputed(function(a1) -- Line: 275; upvalues: u4 (val), a2 (val)
                    return (u4.getByMessageId(a1))[a2]
                end))
            end

            return u4.messageGetters[a2]
        end,
    }
end