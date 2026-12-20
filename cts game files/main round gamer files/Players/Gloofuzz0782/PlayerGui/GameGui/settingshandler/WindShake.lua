-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.newsettings.settingshandler.WindShake
-- Decompile time: 7.66 ms

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local Settings = require(script.Settings)
local Octree = require(script.Octree)
local v1 = {WindDirection = Vector3.new(0.5, 0.5, 0), WindSpeed = 5, WindPower = 1}
local u21 = Settings.new(script, v1)
local BindableEvent = Instance.new("BindableEvent")
local BindableEvent_2 = Instance.new("BindableEvent")
local BindableEvent_3 = Instance.new("BindableEvent")
local BindableEvent_4 = Instance.new("BindableEvent")
local BindableEvent_5 = Instance.new("BindableEvent")

return {
    Handled = 0,
    Active = 0,
    ObjectMetadata = {},
    Octree = Octree.new(),
    LastUpdate = os.clock(),
    ObjectShakeAdded = BindableEvent.Event,
    ObjectShakeRemoved = BindableEvent_2.Event,
    ObjectShakeUpdated = BindableEvent_3.Event,
    Paused = BindableEvent_4.Event,
    Resumed = BindableEvent_5.Event,
    Connect = function(self, a2, a3) -- Line: 44; types: self: table, a2: string, a3: userdata
        local u3 = self[a2]
        local v1 = "Unknown function: " .. a2

        assert(typeof(u3) == "function", v1)

        return a3:Connect(function(...) -- Line: 48; upvalues: u3 (val), self (val)
            return u3(self, ...)
        end)
    end,
    AddObjectShake = function(self, a2, a3)
        -- Line: 53
        -- upvalues: Settings (val), u21 (val), BindableEvent (val)
        -- types: self: table, a2: userdata, a3: table?
        if typeof(a2) ~= "Instance" or not a2:IsA("BasePart") then
            return
        end

        local ObjectMetadata = self.ObjectMetadata

        if ObjectMetadata[a2] then
            return
        end

        self.Handled = self.Handled + 1
        ObjectMetadata[a2] = {
            Node = self.Octree:CreateNode(a2.Position, a2),
            Settings = Settings.new(a2, u21),
            Seed = math.random(1000) * 0.1,
            Origin = a2.CFrame,
        }

        self:UpdateObjectSettings(a2, a3)
        BindableEvent:Fire(a2)
    end,
    RemoveObjectShake = function(a1, a2) -- Line: 83; upvalues: BindableEvent_2 (val); types: a1: table, a2: userdata
        if typeof(a2) ~= "Instance" then
            return
        end

        local ObjectMetadata = a1.ObjectMetadata
        local v1 = ObjectMetadata[a2]

        if v1 then
            a1.Handled = a1.Handled - 1
            ObjectMetadata[a2] = nil

            v1.Settings:Destroy()
            v1.Node:Destroy()

            if a2:IsA("BasePart") then
                a2.CFrame = v1.Origin
            end
        end

        BindableEvent_2:Fire(a2)
    end,
    Update = function(a1) -- Line: 105
        local Origin, PivotOffset, Seed, Settings, v1, v2, v3, v4, v5, v6, v7, v8
        local v9 = os.clock()
        local v10 = v9 - a1.LastUpdate

        if v10 < 0.022222222222222223 then
            return
        end

        a1.LastUpdate = v9
        debug.profilebegin("WindShake")

        local CurrentCamera = workspace.CurrentCamera
        local CFrame_2 = CurrentCamera and CurrentCamera.CFrame

        debug.profilebegin("Octree Search")

        local v11 = a1.Octree:RadiusSearch(CFrame_2.Position + CFrame_2.LookVector * 115, 120)
        debug.profileend()

        local v12 = #v11
        a1.Active = v12

        if v12 < 1 then
            return
        end

        local v13 = math.min(1, v10 * 8)
        v10 = table.create(v12)
        local ObjectMetadata = a1.ObjectMetadata

        debug.profilebegin("Calc")

        for i, v in ipairs(v11) do
            v1 = ObjectMetadata[v]
            v2 = v1.LastCompute or 0
            Origin = v1.Origin
            v3 = v1.CFrame or Origin

            if 0.03333333333333333 < v9 - v2 then
                Settings = v1.Settings
                Seed = v1.Seed
                v4 = Settings.WindPower * 0.1
                v5 = v9 * (Settings.WindSpeed * 0.08)
                v6 = math.noise(v5, 0, Seed) * v4
                v7 = math.noise(v5, 0, -Seed) * v4
                v8 = math.noise(v5, 0, Seed + Seed) * v4
                PivotOffset = v.PivotOffset
                v1.Target = (Origin * PivotOffset * CFrame.Angles(v6, v7, v8)
                    + Settings.WindDirection * ((0.5 + math.noise(v5, Seed, Seed)) * v4))
                    * PivotOffset:Inverse()
                v1.LastCompute = v9
            end

            v3 = v3:Lerp(v1.Target, v13)
            v1.CFrame = v3
            v10[i] = v3
        end

        debug.profileend()
        workspace:BulkMoveTo(v11, v10, Enum.BulkMoveMode.FireCFrameChanged)
        debug.profileend()
    end,
    Pause = function(self) -- Line: 172; upvalues: BindableEvent_4 (val)
        if self.UpdateConnection then
            self.UpdateConnection:Disconnect()

            self.UpdateConnection = nil
        end

        self.Active = 0
        self.Running = false

        BindableEvent_4:Fire()
    end,
    Resume = function(self) -- Line: 184; upvalues: RunService (val), BindableEvent_5 (val)
        if self.Running then
            return
        end

        self.Running = true
        self.UpdateConnection = self:Connect("Update", RunService.Heartbeat)

        BindableEvent_5:Fire()
    end,
    Init = function(a1) -- Line: 196; upvalues: u21 (val), CollectionService (val)
        if a1.Initialized then
            return
        end

        a1.Initialized = true
        local Attribute = script:GetAttribute("WindPower")
        local Attribute_2 = script:GetAttribute("WindSpeed")
        local Attribute_3 = script:GetAttribute("WindDirection")

        if typeof(Attribute) ~= "number" then
            script:SetAttribute("WindPower", u21.WindPower)
        end

        if typeof(Attribute_2) ~= "number" then
            script:SetAttribute("WindSpeed", u21.WindSpeed)
        end

        if typeof(Attribute_3) ~= "Vector3" then
            script:SetAttribute("WindDirection", u21.WindDirection)
        end

        a1:Cleanup()

        a1.AddedConnection = a1:Connect("AddObjectShake", (CollectionService:GetInstanceAddedSignal("WindShake")))
        a1.RemovedConnection = a1:Connect("RemoveObjectShake", (CollectionService:GetInstanceRemovedSignal("WindShake")))

        for k, v in pairs(CollectionService:GetTagged("WindShake")) do
            a1:AddObjectShake(v)
        end

        a1:Resume()
    end,
    Cleanup = function(self) -- Line: 234
        if not self.Initialized then
            return
        end

        self:Pause()

        if self.AddedConnection then
            self.AddedConnection:Disconnect()

            self.AddedConnection = nil
        end

        if self.RemovedConnection then
            self.RemovedConnection:Disconnect()

            self.RemovedConnection = nil
        end

        table.clear(self.ObjectMetadata)
        self.Octree:ClearNodes()

        self.Handled = 0
        self.Active = 0
        self.Initialized = false
    end,
    UpdateObjectSettings = function(self, a2, a3)
        -- Line: 259
        -- upvalues: BindableEvent_3 (val)
        -- types: self: table, a2: userdata, a3: table
        if typeof(a2) ~= "Instance" or typeof(a3) ~= "table" then
            return
        end

        if not self.ObjectMetadata[a2] and a2 ~= script then
            return
        end

        for k, v in pairs(a3) do
            a2:SetAttribute(k, v)
        end

        BindableEvent_3:Fire(a2)
    end,
    UpdateAllObjectSettings = function(a1, a2) -- Line: 279; upvalues: BindableEvent_3 (val); types: a1: table, a2: table
        if typeof(a2) ~= "table" then
            return
        end

        for k, v in pairs(a1.ObjectMetadata) do
            for k2, i in pairs(a2) do
                k:SetAttribute(k2, i)
            end

            BindableEvent_3:Fire(k)
        end
    end,
    SetDefaultSettings = function(a1, a2) -- Line: 292; types: a1: table, a2: table
        a1:UpdateObjectSettings(script, a2)
    end,
}