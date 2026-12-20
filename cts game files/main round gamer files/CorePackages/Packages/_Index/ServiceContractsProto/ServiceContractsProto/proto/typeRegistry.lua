-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.proto.typeRegistry
-- Decompile time: 0.67 ms

local u0 = {}
u0.__index = u0

require(script.Parent.message)

function u0.new(a1) -- Line: 14; upvalues: u0 (val); types: a1: table
    local v1 = {}

    for i, j in a1 do
        v1[j.descriptor.fullName] = j
    end

    return (setmetatable(
        {_types = v1},
        u0
    ))
end

function u0.findMessage(a1, a2) -- Line: 26; types: a2: string
    return a1._types[a2]
end

function u0.register(a1, a2) -- Line: 30
    a1._types[a2.descriptor.fullName] = a2
end

return {TypeRegistry = u0, default = u0.new({})}