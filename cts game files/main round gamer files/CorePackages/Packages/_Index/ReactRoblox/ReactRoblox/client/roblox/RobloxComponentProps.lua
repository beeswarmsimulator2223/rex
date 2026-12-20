-- Script path: game:GetService("CorePackages").Packages._Index.ReactRoblox.ReactRoblox.client.roblox.RobloxComponentProps
-- Decompile time: 13.87 ms

local result, v1
local CollectionService = game:GetService("CollectionService")
local Parent = script.Parent.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Object = LuauPolyfill.Object
local inspect = LuauPolyfill.util.inspect
local __DEV__ = ReactGlobals.__DEV__
local console = require(Parent.Shared).console
local React = require(Parent.React)
local ReactSymbols = require(Parent.Shared).ReactSymbols
local SingleEventManager = require(script.Parent.SingleEventManager)
local Type = require(Parent.Shared).Type
local getDefaultInstanceProperty = require(script.Parent.getDefaultInstanceProperty)

require(script.Parent.Parent["ReactRobloxHostTypes.roblox"])

local Tag = (require(Parent.React)).Tag
local u55 = {}
local u56 = {}

local function identity(...) -- Line: 72
    return ...
end

local function setRobloxInstanceProperty(a1, a2, a3) -- Line: 76; upvalues: getDefaultInstanceProperty (val)
    if a3 == nil then
        local v1

        if (pcall(a1.ResetPropertyToDefault, a1, a2)) then
            return
        end

        _, v1 = getDefaultInstanceProperty(a1.ClassName, a2)
        a3 = v1
    end

    a1[a2] = a3
end

local function removeBinding(a1, a2) -- Line: 92; upvalues: u56 (val)
    local v1 = u56[a1]

    if v1 ~= nil then
        v1[a2]()

        v1[a2] = nil
    end
end

local function attachBinding(a1, a2, a3)
    -- Line: 101
    -- upvalues: setRobloxInstanceProperty (val), identity (val), console (val), u56 (val), React (val)
    local function updateBoundProperty(a1_2)
        -- Line: 102
        -- upvalues: setRobloxInstanceProperty (upval), identity (upval), a1 (val), a2 (val), a3 (val), console (upval)
        local success, result = xpcall(setRobloxInstanceProperty, identity, a1, a2, a1_2)

        if not success then
            local v1 = a3._source or "<enable DEV mode for stack>"
            local v2 = string.format("Error updating binding or ref assigned to key %s of '%s' (%s).\n\nUpdated value:\n  %s\n\nError:\n  %s\n\n%s\n", a2, a1.Name, a1.ClassName, tostring(a1_2), result, v1)

            console.error(v2)
            error(v2, 0)
        end
    end

    if u56[a1] == nil then
        u56[a1] = {}
    end

    local v1 = u56[a1]
    v1[a2] = (React.__subscribeToBinding(a3, updateBoundProperty))

    updateBoundProperty(a3:getValue())
end

local function applyTags(a1, a2, a3)
    -- Line: 134
    -- upvalues: __DEV__ (val), console (val), inspect (val), CollectionService (val)
    -- types: a1: userdata, a2: string?, a3: string?
    if __DEV__ and a3 ~= nil and typeof(a3) ~= "string" then
        console.error("Type provided for ReactRoblox.Tag is invalid - tags should be specified as a single string, with individual tags delimited by spaces. Instead received:\n%s", inspect(a3))
        return
    end

    local v1 = {}

    for i in string.gmatch(a2 or "", "%S+") do
        v1[i] = true
    end

    local v2 = {}

    for j in string.gmatch(a3 or "", "%S+") do
        v2[j] = true
    end

    for k, n in v1 do
        if not v2[k] then
            CollectionService:RemoveTag(a1, k)
        end
    end

    for m, i5 in v2 do
        if not v1[m] then
            CollectionService:AddTag(a1, m)
        end
    end
end

local function removeAllTags(a1) -- Line: 168; upvalues: CollectionService (val); types: a1: userdata
    for i, j in CollectionService:GetTags(a1) do
        CollectionService:RemoveTag(a1, j)
    end
end

local function applyProp(a1, a2, a3, a4)
    -- Line: 174
    -- upvalues: Type (val), u55 (val), SingleEventManager (val), ReactSymbols (val), u56 (val), attachBinding (val)
    -- upvalues: Tag (val), applyTags (val), getDefaultInstanceProperty (val)
    -- types: a1: userdata
    local v1
    local v2 = Type.of(a2)

    if v2 ~= Type.HostEvent and v2 ~= Type.HostChangeEvent then
        local v3
        v1 = false

        if typeof(a3) == "table" then
            v1 = a3["$$typeof"] == ReactSymbols.REACT_BINDING_TYPE
        end

        local v4 = false

        if a4 ~= nil then
            v4 = false

            if typeof(a4) == "table" then
                v4 = a4["$$typeof"] == ReactSymbols.REACT_BINDING_TYPE
            end
        end

        if v4 then
            v3 = u56[a1]

            if v3 ~= nil then
                v3[a2]()

                v3[a2] = nil
            end
        end

        if v1 then
            attachBinding(a1, a2, a3)
            return
        end

        if a2 == Tag then
            applyTags(a1, a4, a3)
            return
        end

        v3 = a3

        if v3 == nil then
            local v5

            if (pcall(a1.ResetPropertyToDefault, a1, a2)) then
                return
            end

            _, v5 = getDefaultInstanceProperty(a1.ClassName, a2)
            v3 = v5
        end

        a1[a2] = v3

        return
    end

    v1 = u55[a1]

    if v1 == nil then
        u55[a1] = (SingleEventManager.new(a1))
    end

    local name = a2.name

    if v2 == Type.HostChangeEvent then
        v1:connectPropertyChange(name, a3)
        return
    end

    v1:connectEvent(name, a3)
end

local function applyProps(a1, a2) -- Line: 219; upvalues: applyProp (val); types: a1: userdata, a2: table
    for i, j in a2 do
        if i ~= "ref" and i ~= "children" then
            applyProp(a1, i, j)
        end
    end
end

local function safelyApplyProperties(a1, a2, a3)
    -- Line: 259
    -- upvalues: Object (val), applyProp (val)
    -- types: a2: table, a3: table
    local v1, v2
    local v3 = #a2
    local v4 = a2

    for i = 1, v3, 2 do
        v1 = v4[i]
        v2 = v4[i + 1]

        if v2 == Object.None then
            v2 = nil
        end

        if v1 ~= "ref" and v1 ~= "children" then
            applyProp(v5, v1, v2, v6[v1])
        end
    end
end

_, result = xpcall(
    function() -- Line: 312
        return game:DefineFastFlag("ReactFixBindingMemoryLeak", false)
    end,
    function() -- Line: 314
        return true
    end
)

local function cleanupBindings(a1) -- Line: 318; upvalues: u56 (val)
    local v1 = u56[a1]

    if v1 ~= nil then
        for i, j in v1 do
            j()
        end

        u56[a1] = nil
    end
end

return {
    setInitialProperties = function(a1, a2, a3, a4)
        -- Line: 230
        -- upvalues: applyProps (val), identity (val), console (val), u55 (val)
        -- types: a2: string, a3: table
        local success, result = xpcall(applyProps, identity, a1, a3)

        if not success then
            local v1 = string.format("Error applying initial props to Roblox Instance '%s' (%s):\n  %s\n", a1.Name, a1.ClassName, (tostring(result)))
            console.error(v1)
            error(v1, 0)
        end

        if u55[a1] ~= nil then
            u55[a1]:resume()
        end
    end,
    updateProperties = function(a1, a2, a3)
        -- Line: 278
        -- upvalues: u55 (val), safelyApplyProperties (val), identity (val), console (val)
        -- types: a2: table, a3: table
        if u55[a1] ~= nil then
            u55[a1]:suspend()
        end

        local success, result = xpcall(safelyApplyProperties, identity, a1, a2, a3)

        if not success then
            local v1 = string.format("Error updating props on Roblox Instance '%s' (%s):\n  %s\n", a1.Name, a1.ClassName, result)
            console.error(v1)
            error(v1, 0)
        end

        if u55[a1] ~= nil then
            u55[a1]:resume()
        end
    end,
    cleanupHostComponent = function(a1) -- Line: 331; upvalues: u55 (val), result (val), u56 (val), CollectionService (val)
        local v1, v2

        if u55[a1] ~= nil then
            u55[a1] = nil
        end

        if result then
            local v3 = u56[a1]

            if v3 ~= nil then
                for i, j in v3 do
                    j()
                end

                u56[a1] = nil
            end
        elseif u56[a1] ~= nil then
            u56[a1] = nil
        end

        if typeof(a1) ~= "Instance" then
            return
        end

        for k, n in CollectionService:GetTags(a1) do
            CollectionService:RemoveTag(a1, n)
        end

        for m, i5 in a1:GetDescendants() do
            if u55[i5] ~= nil then
                u55[i5] = nil
            end

            if result then
                v2 = u56[i5]

                if v2 ~= nil then
                    for i6, i7 in v2 do
                        i7()
                    end

                    u56[i5] = nil
                end
            elseif u56[i5] ~= nil then
                u56[i5] = nil
            end

            for i8, i9 in CollectionService:GetTags(v1) do
                CollectionService:RemoveTag(v1, i9)
            end
        end
    end,
    _instanceToEventManager = u55,
    _instanceToBindings = u56,
}