-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.policies.pagination
-- Decompile time: 12.12 ms

local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object

local function __rest(a1, a2) -- Line: 21; upvalues: Array (val), Object (val)
    local u2 = {}
    Array.forEach(
        a2,
        function(a1) -- Line: 23; upvalues: u2 (val), Object (upval)
            u2[a1] = Object.None
        end
    )

    return Object.assign(
        {},
        a1,
        u2
    )
end

require(script.Parent.Parent.Parent.cache.inmemory.policies_types)
require(script.Parent.Parent.graphql.storeUtils)

local mergeDeep = (require(script.Parent.Parent.common.mergeDeep)).mergeDeep
local getExtras = nil
local makeEmptyData = nil
local u39 = nil

function v1.concatPagination(a1) -- Line: 47; upvalues: Array (val)
    if a1 == nil then
        a1 = false
    end

    return {
        keyArgs = a1,
        merge = function(a1, a2, a3) -- Line: 53; upvalues: Array (upval)
            if a2 then
                return (Array.concat(a2, a3))
            end

            return a3
        end,
    }
end

function v1.offsetLimitPagination(a1) -- Line: 65; upvalues: Array (val)
    if a1 == nil then
        a1 = false
    end

    return {
        keyArgs = a1,
        merge = function(a1, a2, a3, a4) -- Line: 72; upvalues: Array (upval)
            local args = a4.args
            local v1 = if a2 == nil then {} else Array.slice(a2, 1)

            if args == nil then
                v1 = Array.concat(v1, a3)
                return v1
            end

            local offset = if args.offset ~= nil then args.offset else 0
            local v2 = #a3

            for i = 1, v2 do
                v1[offset + i] = a3[i]
            end

            return v1
        end,
    }
end

function v1.relayStylePagination(a1)
    -- Line: 139
    -- upvalues: Array (val), Boolean (val), Object (val), getExtras (ref), makeEmptyData (ref), mergeDeep (val)
    if a1 == nil then
        a1 = false
    end

    return {
        keyArgs = a1,
        read = function(a1, a2, a3) -- Line: 146; upvalues: Array (upval), Boolean (upval), Object (upval), getExtras (upval)
            if not a2 then
                return
            end

            local u3 = {}
            local u4 = ""
            local u5 = ""

            Array.forEach(
                a2.edges,
                function(a1) -- Line: 158; upvalues: a3 (val), u3 (val), u4 (ref), Boolean (upval), u5 (ref)
                    if a3:canRead((a3:readField("node", a1))) then
                        table.insert(u3, a1)

                        if a1.cursor then
                            u4 = Boolean.toJSBoolean(u4) and u4 or a1.cursor or ""
                            u5 = Boolean.toJSBoolean(a1.cursor) and a1.cursor or u5
                        end
                    end
                end
            )

            local pageInfo_2 = a2.pageInfo
            local startCursor = pageInfo_2 and pageInfo_2.startCursor
            local endCursor = pageInfo_2 and pageInfo_2.endCursor
            local assign = Object.assign
            local v1 = getExtras(a2)
            local v2 = {edges = u3}
            local assign_2 = Object.assign
            local pageInfo = a2.pageInfo
            local v3 = {startCursor = Boolean.toJSBoolean(startCursor) and startCursor or u4}
            v3.endCursor = Boolean.toJSBoolean(endCursor) and endCursor or u5
            v2.pageInfo = assign_2(
                {},
                pageInfo,
                v3
            )

            return (assign(
                {},
                v1,
                v2
            ))
        end,
        merge = function(a1, a2, a3, a4)
            -- Line: 199
            -- upvalues: makeEmptyData (upval), Array (upval), Object (upval), mergeDeep (upval), Boolean (upval)
            -- upvalues: getExtras (upval)
            local v1, v2, v3

            if a2 == nil then
                a2 = makeEmptyData()
            end

            local v4 = a2
            local args = a4.args
            local v5 = if not a3.edges then
                {}
            else
                Array.map(
                    a3.edges,
                    function(a1) -- Line: 210; upvalues: Object (upval), a4 (val)
                        local v1 = Object.assign(
                            {cursor = ""},
                            a1
                        )

                        if a4:isReference(v1) then
                            v1.cursor = a4:readField("cursor", v1)
                        end

                        return v1
                    end
                )

            if not a3.pageInfo then
                v2 = a3
            else
                local pageInfo = a3.pageInfo
                local startCursor = pageInfo.startCursor
                local endCursor = pageInfo.endCursor
                v1 = v5[1]
                local v6 = v5[#v5]

                if v1 and startCursor then
                    v1.cursor = startCursor
                end

                if v6 and endCursor then
                    v6.cursor = endCursor
                end

                local cursor = v1 and v1.cursor
                v2 = if not cursor or startCursor then
                    a3
                else
                    mergeDeep(
                        a3,
                        {pageInfo = {startCursor = cursor}}
                    )
                local cursor_2 = v6 and v6.cursor

                if cursor_2 and not endCursor then
                    v2 = mergeDeep(
                        v2,
                        {pageInfo = {endCursor = cursor_2}}
                    )
                end
            end

            local edges_2 = v4.edges
            local v7 = {}

            if args == nil then
                if args == nil then
                    if Boolean.toJSBoolean(v2.edges) then
                        edges_2 = {}
                    end
                elseif Boolean.toJSBoolean(args.before) then
                    v3 = Array.findIndex(
                        edges_2,
                        function(a1) -- Line: 273; upvalues: args (val)
                            return a1.cursor == args.before
                        end
                    )
                    v7 = if not (v3 < 0) then Array.slice(edges_2, v3) else edges_2
                    edges_2 = {}
                elseif Boolean.toJSBoolean(v2.edges) then
                    edges_2 = {}
                end
            elseif args.after then
                v3 = Array.findIndex(
                    edges_2,
                    function(a1) -- Line: 262; upvalues: args (val)
                        return a1.cursor == args.after
                    end
                )

                if v3 >= 1 then
                    edges_2 = Array.slice(edges_2, 1, v3 + 1)
                end
            elseif args == nil then
                if Boolean.toJSBoolean(v2.edges) then
                    edges_2 = {}
                end
            elseif Boolean.toJSBoolean(args.before) then
                v3 = Array.findIndex(
                    edges_2,
                    function(a1) -- Line: 273; upvalues: args (val)
                        return a1.cursor == args.before
                    end
                )
                v7 = if not (v3 < 0) then Array.slice(edges_2, v3) else edges_2
                edges_2 = {}
            elseif Boolean.toJSBoolean(v2.edges) then
                edges_2 = {}
            end

            v3 = Array.concat(edges_2, v5, v7)
            v1 = Object.assign(
                {},
                v2.pageInfo,
                v4.pageInfo
            )

            if v2.pageInfo then
                local pageInfo_2 = v2.pageInfo
                local hasPreviousPage = pageInfo_2.hasPreviousPage
                local hasNextPage = pageInfo_2.hasNextPage
                local startCursor_2 = pageInfo_2.startCursor
                local endCursor_2 = pageInfo_2.endCursor
                local v8 = Object.assign(
                    {},
                    pageInfo_2,
                    {
                        hasPreviousPage = Object.None,
                        hasNextPage = Object.None,
                        startCursor = Object.None,
                        endCursor = Object.None,
                    }
                )

                Object.assign(v1, v8)

                if not Boolean.toJSBoolean(#edges_2) then
                    if hasPreviousPage ~= nil then
                        v1.hasPreviousPage = hasPreviousPage
                    end

                    if startCursor_2 ~= nil then
                        v1.startCursor = startCursor_2
                    end
                end

                if not Boolean.toJSBoolean(#v7) then
                    if hasNextPage ~= nil then
                        v1.hasNextPage = hasNextPage
                    end

                    if endCursor_2 ~= nil then
                        v1.endCursor = endCursor_2
                    end
                end
            end

            return Object.assign(
                {},
                getExtras(v4),
                getExtras(v2),
                {edges = v3, pageInfo = v1}
            )
        end,
    }
end

function getExtras(a1) -- Line: 358; upvalues: __rest (val), u39 (ref); types: a1: table
    return __rest(a1, u39)
end

u39 = {"edges", "pageInfo"}

function makeEmptyData() -- Line: 363
    return {
        edges = {},
        pageInfo = {hasPreviousPage = false, hasNextPage = true, startCursor = "", endCursor = ""},
    }
end

return v1