-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.cache.inmemory.entityStore
-- Decompile time: 37.39 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local instanceof = LuauPolyfill.instanceof
local Object = LuauPolyfill.Object
local Set = LuauPolyfill.Set
local isCallable = require(Parent_2.luaUtils.isCallable)
local objectKeysForEach = require(Parent_2.luaUtils.objectKeysForEach)
local dep = (require(Parent_2.optimism)).dep
local invariant = (require(Parent_2.jsutils.invariant)).invariant
local equal = require(Parent_2.jsutils.equal)
local Trie = require(Parent_2.wry.trie).Trie
local utilities = require(script.Parent.Parent.Parent.utilities)
local isReference = utilities.isReference
local makeReference = utilities.makeReference
local DeepMerger = utilities.DeepMerger
local maybeDeepFreeze = utilities.maybeDeepFreeze
local canUseWeakMap = utilities.canUseWeakMap
local isNonNullObject = utilities.isNonNullObject

require(script.Parent.types)

local helpers = require(script.Parent.helpers)
local hasOwn = helpers.hasOwn
local fieldNameFromStoreName = helpers.fieldNameFromStoreName

require(script.Parent.policies)
require(script.Parent.Parent.core.types.Cache)
require(script.Parent.Parent.core.types.common)

local u86 = {}

local function delModifier() -- Line: 80; upvalues: u86 (val)
    return u86
end

local u89 = {}
local u90 = nil
local u91 = nil
local makeDepKey = nil
local storeObjectReconciler = nil
local supportsResultCaching = nil
local u95 = {}
u95.__index = u95

function u95.new(a1, a2)
    -- Line: 136
    -- upvalues: u95 (val), maybeDeepFreeze (val), isReference (val), makeReference (val)
    -- types: a2: table
    local u5 = setmetatable(
        {},
        u95
    )
    u5.policies = a1
    u5.group = a2
    u5.data = {}
    u5.rootIds = {}
    u5.refs = {}

    function u5.getFieldValue(a1, a2, a3)
        -- Line: 152
        -- upvalues: maybeDeepFreeze (upval), isReference (upval), u5 (val)
        -- types: a1: table, a3: string
        return (maybeDeepFreeze(if not isReference(a2) then a2 and a2[a3] else u5:get(a2.__ref, a3)))
    end

    function u5.canRead(a1, a2) -- Line: 169; upvalues: isReference (upval), u5 (val); types: a1: table
        if isReference(a2) then
            return u5:has(a2.__ref)
        end

        return typeof(a2) == "table"
    end

    function u5.toReference(a1, a2, a3)
        -- Line: 181
        -- upvalues: makeReference (upval), isReference (upval), u5 (val)
        -- types: a1: table
        if type(a2) == "string" then
            return makeReference(a2)
        end

        if isReference(a2) then
            return a2
        end

        local v1 = table.unpack(u5.policies:identify(a2), 1, 1)

        if not v1 then
            return
        end

        local v2 = makeReference(v1)

        if a3 then
            u5:merge(v1, a2)
        end

        return v2
    end

    return u5
end

function u95.addLayer(a1, a2, a3) -- Line: 211; types: a1: table, a2: string, a3: function
    error("not implemented abstract method")
end

function u95.removeLayer(a1, a2) -- Line: 215; types: a1: table, a2: string
    error("not implemented abstract method")
end

function u95:toObject() -- Line: 223
    return table.clone(self.data)
end

function u95:has(a2) -- Line: 229; types: self: table, a2: string
    return self:lookup(a2, true) ~= nil
end

function u95:get(a2, a3)
    -- Line: 233
    -- upvalues: hasOwn (val), Boolean (val), instanceof (val), u90 (ref)
    -- types: self: table, a2: string, a3: string
    self.group:depend(a2, a3)

    if hasOwn(self.data, a2) then
        local v1 = self.data[a2]

        if Boolean.toJSBoolean(v1) and hasOwn(v1, a3) then
            return v1[a3]
        end
    end

    if a3 == "__typename" and hasOwn(self.policies.rootTypenamesById, a2) then
        return self.policies.rootTypenamesById[a2]
    end

    if instanceof(self, u90) then
        return self.parent:get(a2, a3)
    end

    return nil
end

function u95:lookup(a2, a3)
    -- Line: 252
    -- upvalues: hasOwn (val), instanceof (val), u90 (ref)
    -- types: self: table, a2: string, a3: boolean?
    if a3 then
        self.group:depend(a2, "__exists")
    end

    if hasOwn(self.data, a2) then
        return self.data[a2]
    end

    if instanceof(self, u90) then
        return self.parent:lookup(a2, a3)
    end

    if self.policies.rootTypenamesById[a2] then
        return {}
    end

    return nil
end

function u95:merge(a2, a3)
    -- Line: 281
    -- upvalues: isReference (val), invariant (val), DeepMerger (val), storeObjectReconciler (ref)
    -- upvalues: objectKeysForEach (val), fieldNameFromStoreName (val), instanceof (val), u90 (ref)
    local v1
    local u3 = nil

    if isReference(a2) then
        a2 = a2.__ref
    end

    local __ref_2 = if not isReference(a3) then a3 else a3.__ref
    local u27 = if type(a2) ~= "string" then a2 else self:lookup(a2)

    if not (if type(__ref_2) ~= "string" then __ref_2 else self:lookup(__ref_2)) then
        return
    end

    invariant(typeof(u3) == "string", "store.merge expects a string ID")

    local v2 = u27
    local u69 = (DeepMerger.new(storeObjectReconciler)):merge(v2, v1)
    self.data[u3] = u69

    if u69 ~= u27 then
        self.refs[u3] = nil

        if self.group.caching then
            local u78 = {}

            if not u27 then
                u78.__exists = 1
            end

            objectKeysForEach(
                v1,
                function(a1)
                    -- Line: 350
                    -- upvalues: u27 (ref), u69 (val), u78 (val), fieldNameFromStoreName (upval), self (val)
                    -- upvalues: instanceof (upval), u90 (upval)
                    local v1

                    if not u27 then
                        u78[a1] = 1
                        v1 = fieldNameFromStoreName(a1)

                        if v1 ~= a1 and not self.policies:hasKeyArgs(u69.__typename, v1) then
                            u78[v1] = 1
                        end

                        if u69[a1] == nil and not instanceof(self, u90) then
                            u69[a1] = nil
                        end
                    else
                        v1 = u27[a1]

                        if v1 ~= u69[a1] then
                            u78[a1] = 1
                            v1 = fieldNameFromStoreName(a1)

                            if v1 ~= a1 and not self.policies:hasKeyArgs(u69.__typename, v1) then
                                u78[v1] = 1
                            end

                            if u69[a1] == nil and not instanceof(self, u90) then
                                u69[a1] = nil
                            end
                        end
                    end
                end
            )

            if u78.__typename then
                if not u27 then
                    if self.policies.rootTypenamesById[u3] == u69.__typename then
                        u78.__typename = nil
                    end
                elseif not u27.__typename
                    and self.policies.rootTypenamesById[u3] == u69.__typename then
                    u78.__typename = nil
                end
            end

            objectKeysForEach(
                u78,
                function(a1) -- Line: 397; upvalues: self (val), u3 (ref)
                    return self.group:dirty(u3, a1)
                end
            )
        end
    end
end

function u95:modify(a2, a3)
    -- Line: 405
    -- upvalues: u86 (val), u89 (val), isReference (val), makeReference (val), objectKeysForEach (val)
    -- upvalues: fieldNameFromStoreName (val), isCallable (val), delModifier (ref), maybeDeepFreeze (val), Object (val)
    -- upvalues: DeepMerger (val), instanceof (val), u90 (ref)
    -- types: self: table, a2: string
    local u6 = self:lookup(a2)

    if u6 then
        local u7 = {}
        local u8 = false
        local u9 = true
        local u10 = {DELETE = u86, INVALIDATE = u89}

        function u10.isReference(a1, ...) -- Line: 418; upvalues: isReference (upval)
            return isReference(...)
        end

        u10.toReference = self.toReference
        u10.canRead = self.canRead

        function u10.readField(a1, a2_2, a3) -- Line: 423; upvalues: self (val), makeReference (upval), a2 (val)
            local v1
            local policies = self.policies

            if typeof(a2_2) ~= "string" then
                v1 = a2_2
            else
                v1 = {fieldName = a2_2}
                v1.from = a3 or makeReference(a2)

                if not v1 then
                    v1 = a2_2
                end
            end

            return policies:readField(
                v1,
                {store = self}
            )
        end

        objectKeysForEach(
            u6,
            function(a1)
                -- Line: 440
                -- upvalues: fieldNameFromStoreName (upval), u6 (val), isCallable (upval), a3 (val), delModifier (upval)
                -- upvalues: u86 (upval), maybeDeepFreeze (upval), Object (upval), u10 (val), self (val), a2 (val)
                -- upvalues: u89 (upval), DeepMerger (upval), u7 (val), u8 (ref), u9 (ref)
                local v1 = fieldNameFromStoreName(a1)
                local v2 = u6[a1]

                if v2 == nil then
                    return
                end

                local v3 = if not isCallable(a3) then a3[a1] or a3[v1] else a3

                if v3 then
                    local None

                    if v3 ~= delModifier then
                        local v4 = maybeDeepFreeze(v2)
                        local assign = Object.assign
                        local v5 = table.clone(u10)
                        local v6 = {
                            fieldName = v1,
                            storeFieldName = a1,
                            storage = self:getStorage(a2, a1),
                        }
                        None = v3(not isCallable(a3) and a3 or nil, v4, assign(v5, v6))
                    else
                        None = u86
                    end

                    if None ~= u89 then
                        if None == u86 then
                            None = DeepMerger.None
                        end

                        if None ~= v2 then
                            u7[a1] = None
                            u8 = true
                            v2 = None
                        end
                    else
                        self.group:dirty(a2, a1)
                    end
                end

                if v2 ~= nil and v2 ~= DeepMerger.None then
                    u9 = false
                end
            end
        )

        if u8 then
            self:merge(a2, u7)

            if u9 then
                if not instanceof(self, u90) then end

                self.data[a2] = nil
                self.group:dirty(a2, "__exists")
            end

            return true
        end
    end

    return false
end

function u95:delete(a2, a3, a4)
    -- Line: 520
    -- upvalues: delModifier (ref)
    -- types: self: table, a2: string, a3: string?, a4: table?
    local v1 = self:lookup(a2)

    if not v1 then
        return false
    end

    local v2 = self:getFieldValue(v1, "__typename")
    local v3 = if not a3 or not a4 then
        a3
    else
        self.policies:getStoreFieldName({typename = v2, fieldName = a3, args = a4})

    return self:modify(
        a2,
        if not v3 then delModifier else {[v3] = delModifier}
    )
end

function u95:evict(a2) -- Line: 547; upvalues: hasOwn (val), instanceof (val), u90 (ref)
    local v1 = false

    if a2.id then
        if hasOwn(self.data, a2.id) then
            v1 = self:delete(a2.id, a2.fieldName, a2.args)
        end

        if instanceof(self, u90) then
            v1 = self.parent:evict(a2) or v1
        end

        if a2.fieldName or v1 then
            self.group:dirty(a2.id, a2.fieldName or "__exists")
        end
    end

    return v1
end

function u95.clear(a1) -- Line: 575
    a1:replace(nil)
end

function u95.extract(a1) -- Line: 579; upvalues: hasOwn (val), Array (val)
    local v1 = a1:toObject()
    local u4 = {}

    ;(a1:getRootIdSet()):forEach(function(a1_2) -- Line: 582; upvalues: hasOwn (upval), a1 (val), u4 (val)
        if not hasOwn(a1.policies.rootTypenamesById, a1_2) then
            table.insert(u4, a1_2)
        end
    end)

    if #u4 > 0 then
        v1.__META = {extraRootIds = Array.sort(u4)}
    end

    return v1
end

function u95:replace(a2) -- Line: 595; upvalues: objectKeysForEach (val), hasOwn (val), Object (val), Array (val)
    objectKeysForEach(
        self.data,
        function(a1) -- Line: 597; upvalues: a2 (val), hasOwn (upval), self (val)
            if not a2 or not hasOwn(a2, a1) then
                self:delete(a1)
            end
        end
    )

    if a2 ~= nil then
        local __META = a2.__META
        local u15 = Object.assign(
            table.clone(a2),
            {__META = Object.None}
        )

        objectKeysForEach(
            u15,
            function(a1) -- Line: 613; upvalues: self (val), u15 (val)
                self:merge(a1, u15[a1])
            end
        )

        if __META ~= nil then
            Array.forEach(__META.extraRootIds, self.retain, self)
        end
    end
end

function u95.getStorage(a1, a2, ...) -- Line: 626
    error("not implemented abstract method")
end

function u95.retain(a1, a2) -- Line: 630; upvalues: Boolean (val); types: a1: table, a2: string
    a1.rootIds[a2] = (if not Boolean.toJSBoolean(a1.rootIds[a2]) then
        0
    else
        a1.rootIds[a2])
        + 1
    return a1.rootIds[a2]
end

function u95.release(a1, a2) -- Line: 637; upvalues: Boolean (val); types: a1: table, a2: string
    if not (a1.rootIds[a2] > 0) then
        return 0
    end

    local rootIds = a1.rootIds
    rootIds[a2] = rootIds[a2] - 1
    local v1 = a1.rootIds[a2]

    if not Boolean.toJSBoolean(v1) then
        a1.rootIds[a2] = nil
    end

    return v1
end

function u95:getRootIdSet(a2)
    -- Line: 654
    -- upvalues: Set (val), Array (val), Object (val), instanceof (val), u90 (ref)
    local v1 = a2

    if a2 == nil then
        v1 = Set.new()
    end

    Array.forEach(Object.keys(self.rootIds), v1.add, v1)

    if instanceof(self, u90) then
        self.parent:getRootIdSet(v1)
        return v1
    end

    Array.forEach(Object.keys(self.policies.rootTypenamesById), v1.add, v1)

    return v1
end

function u95.gc(a1)
    -- Line: 675
    -- upvalues: hasOwn (val), Array (val), Object (val), Boolean (val), instanceof (val), u90 (ref)
    local v1 = a1:getRootIdSet()
    local v2 = a1:toObject()

    for i, j in v1 do
        if hasOwn(v2, j) then
            Array.forEach(Object.keys(a1:findChildRefIds(j)), v1.add, v1)

            v2[j] = nil
        end
    end

    local v3 = Object.keys(v2)

    if Boolean.toJSBoolean(#v3) then
        local parent = a1

        while instanceof(parent, u90) do
            parent = parent.parent
        end

        Array.forEach(
            v3,
            function(a1) -- Line: 700; upvalues: parent (ref)
                return parent:delete(a1)
            end
        )
    end

    return v3
end

function u95:findChildRefIds(a2)
    -- Line: 707
    -- upvalues: hasOwn (val), Set (val), isReference (val), isNonNullObject (val), objectKeysForEach (val)
    -- types: self: table, a2: string
    if not hasOwn(self.refs, a2) then
        self.refs[a2] = {}
        local v1 = self.refs[a2]
        local v2 = self.data[a2]

        if not v2 then
            return v1
        end

        local u16 = Set.new({v2})
        local v3 = nil
        local v4 = nil

        for i, j in u16, v3, v4 do
            if isReference(j) then
                v1[j.__ref] = true
            end

            if isNonNullObject(j) then
                objectKeysForEach(
                    j,
                    function(a1) -- Line: 736; upvalues: j (val), isNonNullObject (upval), u16 (val)
                        local v1 = j[a1]

                        if isNonNullObject(v1) then
                            u16:add(v1)
                        end
                    end
                )
            end
        end
    end

    return self.refs[a2]
end

function u95.makeCacheKey(a1, ...) -- Line: 753
    return a1.group.keyMaker:lookupArray({...})
end

v1.EntityStore = u95
local u117 = {}
u117.__index = u117

function u117.new(a1, a2) -- Line: 784; upvalues: u117 (val); types: a1: boolean, a2: table?
    local v1 = setmetatable(
        {},
        u117
    )
    v1.caching = a1
    v1.parent = a2
    v1.d = nil

    v1:resetCaching()

    return v1
end

function u117:resetCaching() -- Line: 793; upvalues: dep (val), Trie (val), canUseWeakMap (val)
    self.d = if not self.caching then nil else dep()
    self.keyMaker = Trie.new(canUseWeakMap)
end

function u117:depend(a2, a3)
    -- Line: 800
    -- upvalues: makeDepKey (ref), fieldNameFromStoreName (val)
    -- types: self: table, a2: string, a3: string
    if self.d then
        self.d(makeDepKey(a2, a3))

        local v1 = fieldNameFromStoreName(a3)

        if v1 ~= a3 then
            self.d(makeDepKey(a2, v1))
        end

        if self.parent then
            self.parent:depend(a2, a3)
        end
    end
end

function u117:dirty(a2, a3) -- Line: 822; upvalues: makeDepKey (ref); types: self: table, a2: string, a3: string
    if self.d then
        self.d:dirty(makeDepKey(a2, a3), if a3 ~= "__exists" then "setDirty" else "forget")
    end
end

function makeDepKey(a1, a2) -- Line: 840; types: a1: string, a2: string
    return a2 .. "#" .. a1
end

function v1.maybeDependOnExistenceOfEntity(a1, a2)
    -- Line: 847
    -- upvalues: supportsResultCaching (ref)
    -- types: a2: string
    if supportsResultCaching(a1) then
        a1.group:depend(a2, "__exists")
    end
end

local v2 = {__index = u95}
local u127 = setmetatable(
    {},
    v2
)
u127.__index = u127

function u127.new(a1)
    -- Line: 872
    -- upvalues: u95 (val), u117 (val), u127 (val), u91 (ref), Trie (val), canUseWeakMap (val)
    -- types: a1: table
    local policies = a1.policies
    local resultCaching = a1.resultCaching
    local seed = a1.seed

    if a1.resultCaching == nil then
        resultCaching = true
    end

    local v1 = u95.new(policies, u117.new(resultCaching))
    local v2 = setmetatable(v1, u127)
    v2.stump = u91.new(v2)
    v2.storageTrie = Trie.new(canUseWeakMap)

    if seed then
        v2:replace(seed)
    end

    return v2
end

function u127:addLayer(a2, a3) -- Line: 896; types: self: table, a2: string, a3: function
    return self.stump:addLayer(a2, a3)
end

function u127.removeLayer(a1) -- Line: 903
    return a1
end

function u127:getStorage(...) -- Line: 908
    return self.storageTrie:lookupArray({...})
end

v1.EntityStore_Root = u127
local v3 = {__index = u95}
u90 = setmetatable(
    {},
    v3
)
u90.__index = u90

function u90.new(a1, a2, a3, a4)
    -- Line: 930
    -- upvalues: u95 (val), u90 (ref)
    -- types: a1: string, a2: table, a3: function, a4: table
    local v1 = u95.new(a2.policies, a4)
    local v2 = u90
    local v3 = setmetatable(v1, v2)
    v3.id = a1
    v3.parent = a2
    v3.replay = a3
    v3.group = a4

    a3(v3, v3)

    return v3
end

function u90:addLayer(a2, a3) -- Line: 945; upvalues: u90 (ref); types: self: table, a2: string, a3: function
    return u90.new(a2, self, a3, self.group)
end

function u90:removeLayer(a2)
    -- Line: 949
    -- upvalues: objectKeysForEach (val), equal (val)
    -- types: self: table, a2: string
    local u6 = self.parent:removeLayer(a2)

    if a2 == self.id then
        if self.group.caching then
            objectKeysForEach(
                self.data,
                function(a1) -- Line: 960; upvalues: self (val), u6 (val), objectKeysForEach (upval), equal (upval)
                    local u3 = self.data[a1]
                    local u8 = u6.lookup(u6, a1)

                    if not u8 then
                        self:delete(a1)
                        return
                    end

                    if not u3 then
                        self.group:dirty(a1, "__exists")

                        objectKeysForEach(
                            u8,
                            function(a1_2) -- Line: 982; upvalues: self (upval), a1 (val)
                                self.group:dirty(a1, a1_2)
                            end
                        )

                        return
                    end

                    if u3 ~= u8 then
                        objectKeysForEach(
                            u3,
                            function(a1_2)
                                -- Line: 991
                                -- upvalues: equal (upval), u3 (val), u8 (val), self (upval), a1 (val)
                                if not equal(u3[a1_2], u8[a1_2]) then
                                    self.group:dirty(a1, a1_2)
                                end
                            end
                        )
                    end
                end
            )
        end

        return u6
    end

    if u6 == self.parent then
        return self
    end

    return u6:addLayer(self.id, self.replay)
end

function u90:toObject() -- Line: 1012; upvalues: Object (val)
    return Object.assign(
        {},
        self.parent:toObject(),
        self.data
    )
end

function u90:findChildRefIds(a2) -- Line: 1016; upvalues: hasOwn (val), Object (val); types: self: table, a2: string
    local v1 = self.parent:findChildRefIds(a2)
    local v2 = getmetatable(self)
    local __index = (getmetatable(v2)).__index

    return hasOwn(self.data, a2)
        and Object.assign(
            {},
            v1,
            __index.findChildRefIds(self, a2)
        )
        or v1
end

function u90:getStorage(...) -- Line: 1025
    local parent = self.parent

    while parent.parent do
        parent = parent.parent
    end

    return parent:getStorage(...)
end

v3 = {__index = u90}
u91 = setmetatable(
    {},
    v3
)
u91.__index = u91

function u91.new(a1) -- Line: 1041; upvalues: u90 (ref), u117 (val), u91 (ref)
    return (setmetatable(
        u90.new(
            "EntityStore.Stump",
            a1,
            function() -- Line: 1042
            end,
            u117.new(a1.group.caching, a1.group)
        ),
        u91
    ))
end

function u91.removeLayer(a1) -- Line: 1047
    return a1
end

function u91:merge(...) -- Line: 1052
    return self.parent:merge(...)
end

function storeObjectReconciler(a1, a2, a3, a4) -- Line: 1061; upvalues: equal (val); types: a4: string
    local v1 = a2[a4]
    local v2 = a3[a4]

    if equal(v1, v2) then
        return v1
    end

    return v2
end

function supportsResultCaching(a1) -- Line: 1081
    local v1 = false

    if type(a1) == "table" then
        v1 = false

        if type(a1.group) == "table" then
            v1 = a1.group.caching == true
        end
    end

    return v1
end

v1.supportsResultCaching = supportsResultCaching

return v1