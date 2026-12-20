-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.optimism.cache
-- Decompile time: 4.46 ms

local Parent = script.Parent.Parent.Parent
local Map = (require(Parent.LuauPolyfill)).Map
local v1 = {}

local function defaultDispose() -- Line: 21
end

local u10 = {}
u10.__index = u10

function u10.new(a1, a2)
    -- Line: 51
    -- upvalues: defaultDispose (val), u10 (val), Map (val)
    -- types: a1: number?, a2: function?
    local v1 = a1
    local v2 = a2

    if v1 == nil then
        v1 = (1 / 0)
    end

    if v2 == nil then
        v2 = defaultDispose
    end

    local v3 = setmetatable(
        {},
        u10
    )
    v3.map = Map.new(nil)
    v3.newest = nil
    v3.oldest = nil
    v3.max = v1
    v3.dispose = v2

    return v3
end

function u10:has(a2) -- Line: 73
    return self.map:has(a2)
end

function u10:get(a2) -- Line: 77
    local v1 = self:getNode(a2)

    if v1 then
        return v1.value
    end

    return v1
end

function u10:getNode(a2) -- Line: 87
    local v1 = self.map:get(a2)

    if v1 and v1 ~= self.newest then
        local older = v1.older
        local newer = v1.newer

        if newer then
            newer.older = older
        end

        if older then
            older.newer = newer
        end

        v1.older = self.newest
        v1.older.newer = v1
        v1.newer = nil
        self.newest = v1

        if v1 == self.oldest then
            self.oldest = newer
        end
    end

    return v1
end

function u10:set(a2, a3) -- Line: 121
    local v1 = self:getNode(a2)

    if v1 then
        v1.value = a3
        return v1.value
    end

    v1 = {key = a2, value = a3, older = self.newest}

    if self.newest then
        self.newest.newer = v1
    end

    self.newest = v1
    self.oldest = self.oldest or v1

    self.map:set(a2, v1)

    return v1.value
end

function u10.clean(a1) -- Line: 152
    while a1.oldest do
        if not (a1.max < a1.map.size) then
            break
        end

        a1:delete(a1.oldest.key)
    end
end

function u10:delete(a2) -- Line: 160
    local v1 = self.map:get(a2)

    if not v1 then
        return false
    end

    if v1 == self.newest then
        self.newest = v1.older
    end

    if v1 == self.oldest then
        self.oldest = v1.newer
    end

    if v1.newer then
        v1.newer.older = v1.older
    end

    if v1.older then
        v1.older.newer = v1.newer
    end

    self.map:delete(a2)
    self.dispose(v1.value, a2)

    return true
end

v1.Cache = u10

return v1