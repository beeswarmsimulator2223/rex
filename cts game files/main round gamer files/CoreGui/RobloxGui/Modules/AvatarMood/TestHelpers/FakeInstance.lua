-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarMood.TestHelpers.FakeInstance
-- Decompile time: 5.28 ms

local createFakeSignal = require(script.Parent.createFakeSignal)
local u5 = {MeshPart = {"BasePart"}, Part = {"BasePart"}, LocalScript = {"BaseScript"}}
local u12 = {}
u12.__index = u12

function u12.new(a1, a2) -- Line: 18; upvalues: createFakeSignal (val), u12 (val)
    return (setmetatable(
        {
            ClassName = a1,
            Name = a2 or a1,
            _children = {},
            ChildAdded = createFakeSignal(),
            ChildRemoved = createFakeSignal(),
            DescendantAdded = createFakeSignal(),
            DescendantRemoving = createFakeSignal(),
            Changed = createFakeSignal(),
        },
        u12
    ))
end

function u12:IsA(a2) -- Line: 32; upvalues: u5 (val)
    if self.ClassName ~= a2 and a2 ~= "Instance" then
        local v1 = u5[self.ClassName]
        local v2 = false

        if v1 ~= nil then
            v2 = table.find(v1, a2) ~= nil
        end

        return v2
    end

    return true
end

function u12.GetChildren(a1) -- Line: 40
    return table.clone(a1._children)
end

function u12:GetDescendants() -- Line: 44
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in self._children, v2, v3 do
        table.insert(v1, j)

        for k, n in j:GetDescendants() do
            table.insert(v1, n)
        end
    end

    return v1
end

function u12.FindFirstChild(a1, a2) -- Line: 55
    for i, j in a1._children do
        if j.Name == a2 then
            return j
        end
    end

    return nil
end

function u12.FindFirstChildOfClass(a1, a2) -- Line: 64
    for i, j in a1._children do
        if j.ClassName == a2 then
            return j
        end
    end

    return nil
end

function u12.FindFirstChildWhichIsA(a1, a2, a3) -- Line: 73
    for i, j in if not a3 then a1._children else a1:GetDescendants() do
        if j:IsA(a2) then
            return j
        end
    end

    return nil
end

local function subtree(a1) -- Line: 83
    local v1 = {a1}

    for i, j in a1:GetDescendants() do
        table.insert(v1, j)
    end

    return v1
end

local function forEachAncestor(a1, a2) -- Line: 91
    local Parent

    while a1 do
        a2(a1)

        Parent = a1.Parent
    end
end

function u12:setParent(a2) -- Line: 98
    local v1
    local Parent = self.Parent

    if Parent == a2 then
        return
    end

    if Parent then
        local u35 = {self}

        for i, j in self:GetDescendants() do
            table.insert(u35, j)
        end

        local Parent_2 = Parent

        function v1(a1) -- Line: 106; upvalues: u35 (val)
            for i, j in u35 do
                a1.DescendantRemoving:Fire(j)
            end
        end

        while Parent_2 do
            for k, n in u35 do
                Parent_2.DescendantRemoving:Fire(n)
            end

            Parent_2 = Parent_2.Parent
        end

        table.remove(Parent._children, table.find(Parent._children, self))

        self.Parent = nil
        Parent.ChildRemoved:Fire(self)
    end

    self.Parent = a2

    if a2 then
        table.insert(a2._children, self)
        a2.ChildAdded:Fire(self)

        local u109 = {self}

        for m, i5 in self:GetDescendants() do
            table.insert(u109, i5)
        end

        local Parent_3 = a2

        function v1(a1) -- Line: 122; upvalues: u109 (val)
            for i, j in u109 do
                a1.DescendantAdded:Fire(j)
            end
        end

        while Parent_3 do
            for i6, i7 in u109 do
                Parent_3.DescendantAdded:Fire(i7)
            end

            Parent_3 = Parent_3.Parent
        end
    end
end

function u12.setProperty(a1, a2, a3) -- Line: 130
    a1[a2] = a3
    a1.Changed:Fire(a2)
end

function u12.Destroy(a1) -- Line: 135
    a1.Destroyed = true
    a1:setParent(nil)
end

return u12