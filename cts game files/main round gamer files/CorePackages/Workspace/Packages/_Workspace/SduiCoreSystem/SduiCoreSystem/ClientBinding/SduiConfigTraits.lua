-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.SduiConfigTraits
-- Decompile time: 16.44 ms

local subtreeCanCarryHint
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local ProtoVariableMapper = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper)

require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)

local u15 = table.freeze({})
local u18 = table.freeze({})
local u21 = table.freeze({NestedComponentProp = true, LazyNestedComponentProp = true})
local u24 = table.freeze({NestedComponentListProp = true, LazyNestedComponentListProp = true})
local u28 = setmetatable(
    {},
    {__mode = "k"}
)

local function readClientHints(a1) -- Line: 45; upvalues: u15 (val)
    local client_hints
    local kind = a1.kind and a1.kind.value
    local shared = kind and kind.shared and kind.shared.data

    if type(shared) ~= "table" then
        return u15
    end

    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in shared, v2, v3 do
        client_hints = if type(j) ~= "table" then nil else j.client_hints

        if type(client_hints) == "table" then
            for k, n in client_hints do
                if type(n) == "string" then
                    v1[n] = true
                end
            end
        end
    end

    if next(v1) then
        return (table.freeze(v1))
    end

    return u15
end

function subtreeCanCarryHint(a1) -- Line: 73; upvalues: u24 (val), subtreeCanCarryHint (val)
    local name

    if type(a1) ~= "table" then
        return false
    end

    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        if i == "client_hints" and type(j) == "table" then
            for k, n in j do
                if type(n) == "string" then
                    return true
                end
            end

            continue
        end

        if i == "roblox_component" and type(j) == "string" and j ~= "" then
            return true
        end

        if i == "descriptor" then
            name = if type(j) ~= "table" then nil else j.name

            if type(name) == "string" and u24[name] then
                return true
            end
        elseif type(j) == "table" and subtreeCanCarryHint(j) then
            return true
        end
    end

    return false
end

local function unwrapOneof(a1) -- Line: 100
    local oneof_prop, value
    local v1 = a1

    while type(v1) == "table" do
        oneof_prop = v1.oneof_prop

        if (if type(oneof_prop) ~= "table" then nil else oneof_prop.value) == nil then
            break
        end

        v1 = value
    end

    return v1
end

local function isComponentPropToFollow(a1) -- Line: 115; upvalues: u24 (val), u21 (val), subtreeCanCarryHint (val)
    local name
    local descriptor = a1.descriptor

    if type(if type(descriptor) ~= "table" then nil else descriptor.name) ~= "string" then
        return false
    end

    if u24[name] then
        return true
    end

    local v1 = false

    if u21[name] == true then
        v1 = subtreeCanCarryHint(a1.kind)
    end

    return v1
end

local function readComponentPropNames(a1)
    -- Line: 127
    -- upvalues: u18 (val), unwrapOneof (val), u24 (val), u21 (val), subtreeCanCarryHint (val)
    -- upvalues: ProtoVariableMapper (val)
    local descriptor, name, v1, v2
    local kind = a1.kind and a1.kind.value
    local props = kind and kind.props

    if type(props) ~= "table" then
        return u18
    end

    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in props, v4, v5 do
        v2 = unwrapOneof(j)

        if type(v2) == "table" then
            descriptor = v2.descriptor
            name = if type(descriptor) ~= "table" then nil else descriptor.name

            if type(name) ~= "string" then
                v1 = false
            elseif not u24[name] then
                v1 = false

                if u21[name] == true then
                    v1 = subtreeCanCarryHint(v2.kind)
                end
            else
                v1 = true
            end

            if v1 then
                table.insert(v3, (ProtoVariableMapper.mapPropName(i)))
            end
        end
    end

    if #v3 == 0 then
        return u18
    end

    table.sort(v3)

    return table.freeze(v3)
end

return {
    stampTraits = function(a1, a2)
        -- Line: 147
        -- upvalues: u28 (val), readClientHints (val), readComponentPropNames (val)
        -- types: a1: table
        local v1 = u28[a2]

        if v1 == nil then
            u28[a2] = {
                clientHints = readClientHints(a2),
                componentPropNames = readComponentPropNames(a2),
            }
        end

        a1.clientHints = v1.clientHints
        a1.componentPropNames = v1.componentPropNames
    end,
}