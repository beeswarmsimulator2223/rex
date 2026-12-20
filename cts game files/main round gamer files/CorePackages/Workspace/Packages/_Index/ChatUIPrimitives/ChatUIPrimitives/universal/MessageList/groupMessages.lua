-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.groupMessages
-- Decompile time: 11.46 ms

local unpackContent = require(script.Parent.Parent.ContentKinds.unpackContent)
local SystemContentModel = require(script.Parent.Parent.ContentKinds.System.SystemContentModel)

require(script.Parent.projectMessageEnvelope)

local getReplyPreview = require(script.Parent.Reply.getReplyPreview)
local isSystemMessage = SystemContentModel.isSystemMessage

local function sameSender(a1, a2) -- Line: 55
    local author = a1.author
    local author_2 = a2.author

    if author ~= nil and author_2 ~= nil then
        return author.userId == author_2.userId
    end

    return false
end

local function getGroupBreakReason(a1, a2, a3, a4, a5, a6)
    -- Line: 67
    -- upvalues: isSystemMessage (val), getReplyPreview (val)
    -- types: a4: number, a5: number?, a6: number?
    if a6 ~= nil
        and a2 ~= nil
        and not isSystemMessage(a3)
        and a6 <= a3.sentAtUnixMilliseconds - a2.sentAtUnixMilliseconds then
        return "time"
    end

    if not isSystemMessage(a1) and not isSystemMessage(a3) then
        local author = a1.author
        local author_2 = a3.author

        if not (if author == nil then
            false
        else
            if author_2 ~= nil then author.userId == author_2.userId else false) then
            return "sender"
        end

        if getReplyPreview.getReplyText(a3) ~= nil then
            return "reply"
        end

        if a5 ~= nil and a5 <= a4 then
            return "count"
        end

        return nil
    end

    return "system"
end

local function hasRenderableContent(a1) -- Line: 101; upvalues: unpackContent (val)
    local contents = a1.contents

    if type(contents) ~= "table" then
        return false
    end

    for i, j in contents do
        if unpackContent(j) ~= nil then
            return true
        end
    end

    return false
end

local function orderedMessages(a1) -- Line: 114; upvalues: unpackContent (val); types: a1: table
    local contents
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        if type(j) == "table" then
            contents = j.contents

            if type(contents) == "table" then
                for k, n in contents do
                    if unpackContent(n) ~= nil then
                        if true then
                            table.insert(v1, j)
                        end

                        break
                    end
                end
            end

            if false then
                table.insert(v1, j)
            end
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 121
            if a1.sentAtUnixMilliseconds == a2.sentAtUnixMilliseconds then
                return a1.id < a2.id
            end

            return a1.sentAtUnixMilliseconds < a2.sentAtUnixMilliseconds
        end
    )

    return v1
end

local function indexPrevious(a1) -- Line: 130; types: a1: table?
    local v1 = {}

    if a1 == nil then
        return v1
    end

    for i, j in a1 do
        v1[j.id] = j
    end

    return v1
end

local function messageRow(a1, a2, a3, a4) -- Line: 145; types: a1: table, a3: boolean, a4: boolean
    local v1 = a1[a2.id]

    if v1 ~= nil
        and v1.kind == "message"
        and v1.message == a2
        and v1.groupPosition.isFirst == a3
        and v1.groupPosition.isLast == a4 then
        return v1
    end

    return {
        kind = "message",
        id = a2.id,
        message = a2,
        groupPosition = {isFirst = a3, isLast = a4},
    }
end

local function systemRow(a1, a2) -- Line: 167; types: a1: table
    local v1 = a1[a2.id]

    if v1 ~= nil and v1.kind == "system" and v1.message == a2 then
        return v1
    end

    return {kind = "system", id = a2.id, message = a2}
end

local function appendRows(a1, a2, a3, a4, a5)
    -- Line: 179
    -- upvalues: isSystemMessage (val), messageRow (val)
    -- types: a1: table, a2: table, a4: boolean, a5: boolean
    if not isSystemMessage(a3) then
        table.insert(a1, (messageRow(a2, a3, a4, a5)))
        return
    end

    local v1 = a2[a3.id]
    table.insert(
        a1,
        if v1 == nil or v1.kind ~= "system" or v1.message ~= a3 then
            {kind = "system", id = a3.id, message = a3}
        else
            v1
    )
end

local function timestampRow(a1, a2, a3) -- Line: 189; types: a1: table
    local v1 = ("timestamp:%*"):format(a2.id)
    local sentAtUnixMilliseconds = if a3 == nil then nil else a3.sentAtUnixMilliseconds
    local v2 = a1[v1]

    if v2 ~= nil
        and v2.kind == "timestamp"
        and v2.displayUnixMilliseconds == a2.sentAtUnixMilliseconds
        and v2.referenceUnixMilliseconds == sentAtUnixMilliseconds then
        return v2
    end

    return {
        kind = "timestamp",
        id = v1,
        displayUnixMilliseconds = a2.sentAtUnixMilliseconds,
        referenceUnixMilliseconds = sentAtUnixMilliseconds,
    }
end

local function finish(a1, a2) -- Line: 209; types: a1: table?, a2: table
    if a1 ~= nil and #a1 == #a2 then
        for i, j in a2 do
            if a1[i] ~= j then
                return a2
            end
        end

        return a1
    end

    return a2
end

return {
    groupMessages = function(a1, a2, a3, a4, a5)
        -- Line: 235
        -- upvalues: orderedMessages (val), isSystemMessage (val), messageRow (val), timestampRow (val)
        -- upvalues: getGroupBreakReason (val)
        -- types: a1: table, a2: number?, a3: number?, a4: table?, a5: table?
        local v1, v2, v3
        local v4 = true

        if a5 ~= nil then
            v4 = a5.shouldInsertTimestampRows ~= false
        end

        local u121 = orderedMessages(a1)
        local u125 = {}

        if a4 ~= nil then
            for i, j in a4 do
                u125[j.id] = j
            end
        end

        local u129 = {}
        local u79 = 1

        local function appendGroup(a1)
            -- Line: 248
            -- upvalues: u79 (ref), u121 (val), u129 (val), u125 (val), isSystemMessage (upval), messageRow (upval)
            -- types: a1: number
            local v1, v2, v3, v4, v5, v6
            local v7 = a1 - u79 + 1
            local v8 = v7 - 1

            for i = 0, v8 do
                v2 = u121[u79 + i]
                v3 = u129
                v4 = u125
                v5 = i == 0
                v6 = i == v7 - 1

                if not isSystemMessage(v2) then
                    table.insert(v3, (messageRow(v4, v2, v5, v6)))
                else
                    v1 = v4[v2.id]
                    table.insert(
                        v3,
                        if v1 == nil or v1.kind ~= "system" or v1.message ~= v2 then
                            {kind = "system", id = v2.id, message = v2}
                        else
                            v1
                    )
                end
            end
        end

        local function appendTimestamp(a1, a2) -- Line: 256; upvalues: u129 (val), timestampRow (upval), u125 (val)
            table.insert(u129, (timestampRow(u125, a1, a2)))
        end

        local v5 = nil

        if #u121 > 0 and not isSystemMessage(u121[1]) then
            v5 = u121[1]
        end

        local v6 = #u121
        local v7, v8, v9 = a2, a3, a4

        for k = 2, v6 do
            v1 = u121[k]
            v2 = k - u79
            v3 = getGroupBreakReason(u121[k - 1], v5, v1, v2, v7, v8)

            if v3 ~= nil then
                appendGroup(k - 1)

                if v3 == "time" and v4 then
                    table.insert(u129, (timestampRow(u125, v1, v5)))
                end

                u79 = k
            end

            if not isSystemMessage(v1) then
                v5 = v1
            end
        end

        if #u121 > 0 then
            appendGroup(#u121)
        end

        if v9 == nil then
            v6 = u129
        elseif #v9 == #u129 then
            for n, m in u129 do
                if v9[n] ~= m then
                    return u129
                end
            end

            v6 = v9
        else
            v6 = u129
        end

        return v6
    end,
    ungroupedRows = function(a1, a2)
        -- Line: 221
        -- upvalues: orderedMessages (val), isSystemMessage (val), messageRow (val)
        -- types: a1: table, a2: table?
        local v1
        local v2 = orderedMessages(a1)
        local v3 = {}

        if a2 ~= nil then
            for i, j in a2 do
                v3[j.id] = j
            end
        end

        local v4 = {}
        local v5 = nil
        local v6 = nil

        for k, n in v2, v5, v6 do
            if not isSystemMessage(n) then
                table.insert(v4, (messageRow(v3, n, true, true)))
            else
                v1 = v3[n.id]
                table.insert(
                    v4,
                    if v1 == nil or v1.kind ~= "system" or v1.message ~= n then
                        {kind = "system", id = n.id, message = n}
                    else
                        v1
                )
            end
        end

        if a2 ~= nil and #a2 == #v4 then
            for m, i5 in v4 do
                if a2[m] ~= i5 then
                    return v4
                end
            end

            return a2
        end

        return v4
    end,
}