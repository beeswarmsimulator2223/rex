-- Script path: game:GetService("ReplicatedStorage").PlayerModule.CameraModule.TransparencyController
-- Decompile time: 15.71 ms

local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"))
local u8 = {}
u8.__index = u8

function u8.new() -- Line: 8; upvalues: u8 (val)
    local v1 = setmetatable(
        {},
        u8
    )
    v1.lastUpdate = tick()
    v1.transparencyDirty = false
    v1.enabled = false
    v1.lastTransparency = nil
    v1.descendantAddedConn = nil
    v1.descendantRemovingConn = nil
    v1.toolDescendantAddedConns = {}
    v1.toolDescendantRemovingConns = {}
    v1.cachedParts = {}

    return v1
end

function u8:HasToolAncestor(a2) -- Line: 24; types: self: table, a2: userdata
    if a2.Parent == nil then
        return false
    end

    return a2.Parent:IsA("Tool") or self:HasToolAncestor(a2.Parent)
end

function u8:IsValidPartToModify(a2) -- Line: 29; types: self: table, a2: userdata
    if not a2:IsA("BasePart") and not a2:IsA("Decal") then
        return false
    end

    return not self:HasToolAncestor(a2)
end

function u8:CachePartsRecursive(a2) -- Line: 36
    if a2 then
        if self:IsValidPartToModify(a2) then
            self.cachedParts[a2] = true
            self.transparencyDirty = true
        end

        for k, v in pairs(a2:GetChildren()) do
            self:CachePartsRecursive(v)
        end
    end
end

function u8:TeardownTransparency() -- Line: 48
    for k, v in pairs(self.cachedParts) do
        k.LocalTransparencyModifier = 0
    end

    self.cachedParts = {}
    self.transparencyDirty = true
    self.lastTransparency = nil

    if self.descendantAddedConn then
        self.descendantAddedConn:disconnect()

        self.descendantAddedConn = nil
    end

    if self.descendantRemovingConn then
        self.descendantRemovingConn:disconnect()

        self.descendantRemovingConn = nil
    end

    for k2, i in pairs(self.toolDescendantAddedConns) do
        i:Disconnect()

        self.toolDescendantAddedConns[k2] = nil
    end

    for k3, j in pairs(self.toolDescendantRemovingConns) do
        j:Disconnect()

        self.toolDescendantRemovingConns[k3] = nil
    end
end

function u8:SetupTransparency(a2) -- Line: 74
    self:TeardownTransparency()

    if self.descendantAddedConn then
        self.descendantAddedConn:disconnect()
    end

    self.descendantAddedConn = a2.DescendantAdded:Connect(function(a1) -- Line: 78; upvalues: self (val), a2 (val)
        if self:IsValidPartToModify(a1) then
            self.cachedParts[a1] = true
            self.transparencyDirty = true

            return
        end

        if a1:IsA("Tool") then
            if self.toolDescendantAddedConns[a1] then
                self.toolDescendantAddedConns[a1]:Disconnect()
            end

            self.toolDescendantAddedConns[a1] = (a1.DescendantAdded:Connect(function(a1)
                -- Line: 86
                -- upvalues: self (upval)
                self.cachedParts[a1] = nil

                if a1:IsA("BasePart") or a1:IsA("Decal") then
                    a1.LocalTransparencyModifier = 0
                end
            end))

            if self.toolDescendantRemovingConns[a1] then
                self.toolDescendantRemovingConns[a1]:disconnect()
            end

            self.toolDescendantRemovingConns[a1] = (a1.DescendantRemoving:Connect(function(a1)
                -- Line: 94
                -- upvalues: a2 (upval), self (upval)
                wait()

                if a2 and a1 and a1:IsDescendantOf(a2) and self:IsValidPartToModify(a1) then
                    self.cachedParts[a1] = true
                    self.transparencyDirty = true
                end
            end))
        end
    end)

    if self.descendantRemovingConn then
        self.descendantRemovingConn:disconnect()
    end

    self.descendantRemovingConn = a2.DescendantRemoving:connect(function(a1) -- Line: 106; upvalues: self (val)
        if self.cachedParts[a1] then
            self.cachedParts[a1] = nil
            a1.LocalTransparencyModifier = 0
        end
    end)
    self:CachePartsRecursive(a2)
end

function u8.Enable(a1, a2) -- Line: 116; types: a1: table, a2: boolean
    if a1.enabled ~= a2 then
        a1.enabled = a2
        a1:Update()
    end
end

function u8.SetSubject(a1, a2) -- Line: 123
    local Parent = nil

    if a2 and a2:IsA("Humanoid") then
        Parent = a2.Parent
    end

    if a2 and a2:IsA("VehicleSeat") and a2.Occupant then
        Parent = a2.Occupant.Parent
    end

    if Parent then
        a1:SetupTransparency(Parent)
        return
    end

    a1:TeardownTransparency()
end

function u8:Update() -- Line: 138; upvalues: CameraUtils (val)
    local v1 = tick()
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        local v2 = 0

        if self.enabled then
            local magnitude = (CurrentCamera.Focus.p - CurrentCamera.CoordinateFrame.p).magnitude
            local v3 = magnitude < 2 and 1 - (magnitude - 0.5) / 1.5 or 0
            v2 = v3

            if v2 < 0.5 then
                v2 = 0
            end

            if not self.lastTransparency then
                self.transparencyDirty = true
            else
                local v4 = v2 - self.lastTransparency

                if v2 < 1 and self.lastTransparency < 0.95 then
                    v3 = 2.8 * (v1 - self.lastUpdate)
                    v4 = math.clamp(v4, -v3, v3)
                end

                v2 = self.lastTransparency + v4
            end

            v2 = math.clamp(CameraUtils.Round(v2, 2), 0, 1)
        end

        if self.transparencyDirty then
            for k, v in pairs(self.cachedParts) do
                k.LocalTransparencyModifier = v2
            end

            self.transparencyDirty = false
            self.lastTransparency = v2
        elseif self.lastTransparency ~= v2 then
            for k2, i in pairs(self.cachedParts) do
                k2.LocalTransparencyModifier = v2
            end

            self.transparencyDirty = false
            self.lastTransparency = v2
        end
    end

    self.lastUpdate = v1
end

return u8