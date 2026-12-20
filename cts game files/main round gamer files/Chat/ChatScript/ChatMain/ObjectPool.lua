-- Script path: game:GetService("Chat").ChatScript.ChatMain.ObjectPool
-- Decompile time: 1.86 ms

local v1 = {}
local u1 = {}
u1.__index = u1

function u1.GetInstance(a1, a2) -- Line: 6
    if a1.InstancePoolsByClass[a2] == nil then
        a1.InstancePoolsByClass[a2] = {}
    end

    local v1 = #a1.InstancePoolsByClass[a2]

    if not (v1 > 0) then
        return Instance.new(a2)
    end

    local v2 = a1.InstancePoolsByClass[a2][v1]
    table.remove(a1.InstancePoolsByClass[a2])

    return v2
end

function u1.ReturnInstance(a1, a2) -- Line: 19
    if a1.InstancePoolsByClass[a2.ClassName] == nil then
        a1.InstancePoolsByClass[a2.ClassName] = {}
    end

    if #a1.InstancePoolsByClass[a2.ClassName] < a1.PoolSizePerType then
        table.insert(a1.InstancePoolsByClass[a2.ClassName], a2)
        return
    end

    a2:Destroy()
end

function v1.new(a1) -- Line: 30; upvalues: u1 (val)
    local v1 = setmetatable(
        {},
        u1
    )
    v1.InstancePoolsByClass = {}
    v1.Name = "ObjectPool"
    v1.PoolSizePerType = a1

    return v1
end

return v1