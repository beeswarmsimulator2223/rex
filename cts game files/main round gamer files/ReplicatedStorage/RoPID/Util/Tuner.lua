-- Script path: game:GetService("ReplicatedStorage").RoPID.Util.Tuner
-- Decompile time: 3.94 ms

local Parent = require(script.Parent.Parent)
local Vec3 = require(script.Parent.Vec3)
local Vec2 = require(script.Parent.Vec2)
local u15 = {}
u15.__index = u15

function u15.new(a1, a2, a3) -- Line: 10; upvalues: Parent (val), Vec3 (val), Vec2 (val), u15 (val)
    local v1 = string.format("Tuner: %s does not have a valid controller", a1)
    assert(Parent.Is(a2) or Vec3.Is(a2) or Vec2.Is(a2), v1)

    local Folder = Instance.new("Folder")
    Folder.Name = a1
    Folder.Parent = a3 or workspace
    v1 = {_instance = Folder}
    local v2 = setmetatable(v1, u15)

    v2:_init(a2)

    return v2
end

function u15:_init(a2) -- Line: 25; upvalues: Parent (val), Vec3 (val), Vec2 (val)
    local _instance = self._instance

    if Parent.Is(a2) then
        for k, j in pairs(a2.Gains) do
            _instance:SetAttribute(k, j)

            ;(_instance:GetAttributeChangedSignal(k)):Connect(function()
                -- Line: 30
                -- upvalues: a2 (val), k (val), _instance (val)
                a2.Gains[k] = (_instance:GetAttribute(k))
            end)
        end

        for k2, k3 in pairs(a2.Bounds) do
            _instance:SetAttribute(k2, k3)

            ;(_instance:GetAttributeChangedSignal(k2)):Connect(function()
                -- Line: 37
                -- upvalues: a2 (val), k2 (val), _instance (val)
                a2.Bounds[k2] = (_instance:GetAttribute(k2))
            end)
        end

        return
    end

    if Vec3.Is(a2) then
        for i, v in ipairs(a2._comp) do
            self:_init(v)
        end
    elseif Vec2.Is(a2) then
        for i2, i3 in ipairs(a2._comp) do
            self:_init(i3)
        end
    end
end

function u15:Destroy() -- Line: 50
    if self._instance then
        self._instance:Destroy()
    end
end

return u15