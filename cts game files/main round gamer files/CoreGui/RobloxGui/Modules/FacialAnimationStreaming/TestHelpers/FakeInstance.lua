-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FacialAnimationStreaming.TestHelpers.FakeInstance
-- Decompile time: 5.75 ms

local createFakeSignal = require(script.Parent.createFakeSignal)
local u5 = {MeshPart = {"MeshPart", "BasePart", "Instance"}, Part = {"Part", "BasePart", "Instance"}}
local u14 = {}
u14.__index = u14

function u14.new(a1, a2) -- Line: 18; upvalues: createFakeSignal (val), u14 (val)
    return (setmetatable(
        {
            _isDataModelRoot = false,
            Destroyed = false,
            ClassName = a1,
            Name = a2 or a1,
            _children = {},
            DescendantAdded = createFakeSignal(),
            DescendantRemoving = createFakeSignal(),
            AncestryChanged = createFakeSignal(),
        },
        u14
    ))
end

function u14.newDataModelRoot() -- Line: 33; upvalues: u14 (val)
    local Workspace = u14.new("Workspace")
    Workspace._isDataModelRoot = true

    return Workspace
end

function u14:IsA(a2) -- Line: 39; upvalues: u5 (val)
    if self.ClassName == a2 then
        return true
    end

    local v1 = u5[self.ClassName]

    if v1 then
        return table.find(v1, a2) ~= nil
    end

    return a2 == "Instance"
end

function u14.IsDescendantOf(a1, a2) -- Line: 50
    local Parent = a1.Parent
    local v1 = a2

    while Parent do
        if Parent == v1 then
            return true
        end

        if v1 == game and Parent._isDataModelRoot then
            return true
        end

        Parent = Parent.Parent
    end

    return false
end

function u14.GetChildren(a1) -- Line: 64
    return table.clone(a1._children)
end

function u14:GetDescendants() -- Line: 68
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

function u14.FindFirstChildOfClass(a1, a2) -- Line: 79
    for i, j in a1._children do
        if j.ClassName == a2 then
            return j
        end
    end

    return nil
end

function u14.FindFirstChildWhichIsA(a1, a2, a3) -- Line: 88
    for i, j in if not a3 then a1._children else a1:GetDescendants() do
        if j:IsA(a2) then
            return j
        end
    end

    return nil
end

local function forEachAncestor(a1, a2) -- Line: 98
    local Parent = a1

    while Parent do
        a2(Parent)

        Parent = Parent.Parent
    end
end

local function fireAncestryChanged(a1, a2) -- Line: 106
    a1.AncestryChanged:Fire(a1, a2)

    for i, j in a1:GetDescendants() do
        j.AncestryChanged:Fire(a1, a2)
    end
end

function u14:setParent(a2) -- Line: 113; upvalues: fireAncestryChanged (val)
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

        function v1(a1) -- Line: 124; upvalues: u35 (val)
            for i, j in u35 do
                a1.DescendantRemoving:Fire(j)
            end
        end

        local Parent_2 = Parent

        while Parent_2 do
            for k, n in u35 do
                Parent_2.DescendantRemoving:Fire(n)
            end

            Parent_2 = Parent_2.Parent
        end

        v1 = table.find(Parent._children, self)

        if v1 then
            table.remove(Parent._children, v1)
        end
    end

    self.Parent = a2

    if a2 then
        table.insert(a2._children, self)

        local u99 = {self}

        for m, i5 in self:GetDescendants() do
            table.insert(u99, i5)
        end

        function v1(a1) -- Line: 143; upvalues: u99 (val)
            for i, j in u99 do
                a1.DescendantAdded:Fire(j)
            end
        end

        local Parent_3 = a2

        while Parent_3 do
            for i6, i7 in u99 do
                Parent_3.DescendantAdded:Fire(i7)
            end

            Parent_3 = Parent_3.Parent
        end
    end

    fireAncestryChanged(self, a2)
end

function u14.Destroy(a1) -- Line: 153
    a1.Destroyed = true
    a1:setParent(nil)
end

return u14