-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.cache.core.cache
-- Decompile time: 5.82 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Object = LuauPolyfill.Object
local Boolean = LuauPolyfill.Boolean
local v1 = {}

require(Parent.GraphQL)

local wrap = require(Parent_2.optimism).wrap
local getFragmentQueryDocument = (require(script.Parent.Parent.Parent.utilities)).getFragmentQueryDocument

require(script.Parent.types.DataProxy)
require(script.Parent.types.Cache)

local u38 = {}
u38.__index = u38

function u38.new() -- Line: 207; upvalues: u38 (val), wrap (val), getFragmentQueryDocument (val)
    local v1 = setmetatable(
        {},
        u38
    )
    v1.getFragmentDoc = wrap(getFragmentQueryDocument)

    return v1
end

function u38.read(a1, a2) -- Line: 217
    error("not implemented abstract method")
end

function u38.write(a1, a2) -- Line: 220
    error("not implemented abstract method")
end

function u38.diff(a1, a2) -- Line: 223
    error("not implemented abstract method")
end

function u38.watch(a1, a2) -- Line: 226
    error("not implemented abstract method")
end

function u38.reset(a1) -- Line: 229
    error("not implemented abstract method")
end

function u38.evict(a1, a2) -- Line: 233
    error("not implemented abstract method")
end

function u38.restore(a1, a2) -- Line: 237
    error("not implemented abstract method")
end

function u38.extract(a1, a2) -- Line: 241; types: a1: table, a2: boolean?
    error("not implemented abstract method")
end

function u38.removeOptimistic(a1, a2) -- Line: 245; types: a1: table, a2: string
    error("not implemented abstract method")
end

function u38.batch(a1, a2) -- Line: 249
    a1:performTransaction(a2.update, if typeof(a2.optimistic) ~= "string" then if a2.optimistic ~= false then nil else nil else a2.optimistic)
end

function u38.performTransaction(a1, a2, a3) -- Line: 263; types: a1: table, a2: function, a3: string?
    error("not implemented abstract method")
end

function u38.recordOptimisticTransaction(a1, a2, a3) -- Line: 277; types: a1: table, a2: function, a3: string
    a1:performTransaction(a2, a3)
end

function u38.transformDocument(a1, a2) -- Line: 281
    return a2
end

function u38.identify(a1, a2) -- Line: 285
end

function u38.gc(a1) -- Line: 289
    return {}
end

function u38.modify(a1, a2) -- Line: 293
    return false
end

function u38.transformForLink(a1, a2) -- Line: 297
    return a2
end

function u38.readQuery(a1, a2, a3)
    -- Line: 301
    -- upvalues: Object (val), Boolean (val)
    -- types: a1: table, a3: boolean?
    if a3 == nil then
        a3 = not not a2.optimistic
    end

    local assign = Object.assign
    local v1 = table.clone(a2)

    return a1:read(
        (assign(
            v1,
            {
                rootId = Boolean.toJSBoolean(a2.id) and a2.id or "ROOT_QUERY",
                optimistic = a3,
            }
        ))
    )
end

function u38.readFragment(a1, a2, a3) -- Line: 320; upvalues: Object (val); types: a1: table, a3: boolean?
    if a3 == nil then
        a3 = not not a2.optimistic
    end

    return a1:read(
        (Object.assign(
            {},
            a2,
            {
                query = a1.getFragmentDoc(a2.fragment, a2.fragmentName),
                rootId = a2.id,
                optimistic = a3,
            }
        ))
    )
end

function u38.writeQuery(a1, a2) -- Line: 338; upvalues: Object (val)
    local id = a2.id
    local data = a2.data

    return a1:write(
        (Object.assign(
            Object.assign(
                table.clone(a2),
                {id = Object.None, data = Object.None}
            ),
            {dataId = id or "ROOT_QUERY", result = data}
        ))
    )
end

function u38.writeFragment(a1, a2) -- Line: 350; upvalues: Object (val)
    local id = a2.id
    local data = a2.data
    local fragment = a2.fragment
    local fragmentName = a2.fragmentName

    return a1:write(
        (Object.assign(
            Object.assign(
                table.clone(a2),
                {
                    id = Object.None,
                    data = Object.None,
                    fragment = Object.None,
                    fragmentName = Object.None,
                }
            ),
            {
                query = a1.getFragmentDoc(fragment, fragmentName),
                dataId = id,
                result = data,
            }
        ))
    )
end

v1.ApolloCache = u38

return v1