-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.TreeViewItem
-- Decompile time: 2.24 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2) -- Line: 19; upvalues: u0 (val)
    local v1 = {}
    setmetatable(v1, u0)

    v1._id = a1
    v1._parent = a2
    v1._children = {}

    return v1
end

function u0.getValue(a1) -- Line: 29
    return a1._value
end

function u0.getLabel(a1) -- Line: 33
    return a1._label
end

function u0.getChildren(a1) -- Line: 37
    return a1._children
end

function u0:getId() -- Line: 41
    return self._id
end

function u0:getStackDepth() -- Line: 45
    if self._parent == nil then
        return 0
    end

    return 1 + self._parent:getStackDepth()
end

function u0.setLabelAndValue(a1, a2, a3) -- Line: 53
    a1._label = a2
    a1._value = a3
end

function u0.getOrMakeChildById(a1, a2) -- Line: 58; upvalues: u0 (val)
    for i, v in ipairs(a1._children) do
        if v:getId() == a2 then
            return v
        end
    end

    local v1 = u0.new(a2, a1)
    table.insert(a1._children, v1)

    return v1
end

function u0:removeChildren() -- Line: 70
    if not self._children then
        return
    end

    for i, v in ipairs(self._children) do
        v:removeChildren()
    end

    self._id = nil
    self._parent = nil
    self._children = nil
end

function u0.removeChild(a1, a2) -- Line: 82
    for i, v in ipairs(a1._children) do
        if v:getId() == a2 then
            v:removeChildren()
            return
        end
    end
end

return u0