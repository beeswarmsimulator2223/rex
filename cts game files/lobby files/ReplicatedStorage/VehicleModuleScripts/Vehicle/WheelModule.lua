-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.Vehicle.WheelModule
-- Decompile time: 14.37 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2) -- Line: 6; upvalues: u0 (val); types: a1: userdata, a2: userdata
    local v1 = setmetatable(
        {},
        u0
    )
    v1.Vehicle = a1
    v1.Debug = false
    v1.Model = a2
    v1.Weld = v1.Model.WheelWeld
    v1.Attachment = v1.Model.Attachment
    v1.VectorForce = v1.Attachment.VectorForce
    v1.RaycastParams = RaycastParams.new()
    v1.Raycast = nil
    v1.ShouldMirror = -math.sign((v1.Model:GetAttribute("OffsetCF")).X)
    v1.SuspensionForce = Vector3.new(0, 0, 0)
    v1.SuspensionFrictionForce = Vector3.new(0, 0, 0)
    v1.ResistanceForce = Vector3.new(0, 0, 0)
    v1.FrictionForce = Vector3.new(0, 0, 0)
    v1.Offset = v1.Weld.C1
    v1.RaycastParams.ExcludeInstances = {a1}
    v1.SuspensionHeight = -v1.Offset.Y * 2
        + v1.Vehicle.Config.SpringLengthOffset.Value
    v1.SuspensionDamping = v1.Vehicle.Config.SpringDamping.Value
    v1.SuspensionSpring = v1.Vehicle.Config.SpringStiffness.Value
    v1.RollingResistance = 0.15

    if v1.Debug then
        v1.UpIndicator = Instance.new("ConeHandleAdornment", workspace)
        v1.UpIndicator.Adornee = workspace.Terrain
    end

    return v1
end

function u0.Update(a1) -- Line: 41
    a1.SuspensionHeight = -a1.Offset.Y * 2
        + a1.Vehicle.Config.SpringLengthOffset.Value
    a1.SuspensionDamping = a1.Vehicle.Config.SpringDamping.Value
    a1.SuspensionSpring = a1.Vehicle.Config.SpringStiffness.Value
    a1.RollingResistance = 0.15

    a1:CalculatePhysics()
    a1:ApplyForce()
    a1:UpdateModel()

    a1.Debug = false
    a1:UpdateDebug()
end

local function AbsoluteVector(a1) -- Line: 55; types: a1: vector
    return (Vector3.new(math.abs(a1.X), math.abs(a1.Y), (math.abs(a1.Z))))
end

function visualiseRay(a1, a2) -- Line: 59; types: a1: userdata, a2: number
    local ConeHandleAdornment = Instance.new("ConeHandleAdornment")
    ConeHandleAdornment.Adornee = workspace.Terrain
    ConeHandleAdornment.CFrame = a1
    ConeHandleAdornment.Height = a2
    ConeHandleAdornment.Color3 = Color3.new()
    ConeHandleAdornment.Radius = 0.5
    ConeHandleAdornment.Transparency = 0.5
    ConeHandleAdornment.Parent = workspace.Projectiles

    task.delay(
        0.03,
        function() -- Line: 68; upvalues: ConeHandleAdornment (val)
            ConeHandleAdornment:Destroy()
        end
    )

    return ConeHandleAdornment
end

function u0:CalculatePhysics() -- Line: 74
    self.Raycast = workspace:Raycast(self.Model.Position - Vector3.new(0, 1, 0) * self.Weld.C1.Position, -self.Vehicle.PrimaryPart.CFrame.UpVector * self.SuspensionHeight, self.RaycastParams)

    if self.Raycast then
        local v1 = self.SuspensionHeight - self.Raycast.Distance
        local v2 = self.Vehicle.PrimaryPart.CFrame:VectorToObjectSpace(self.Model.Velocity)
        self.SuspensionForce = self.Vehicle.PrimaryPart.CFrame.UpVector
            * (self.SuspensionSpring * v1 - self.SuspensionDamping * v2.Y)
        local SuspensionForce = self.SuspensionForce
        local v3 = self.Vehicle.PrimaryPart.CFrame:VectorToObjectSpace((Vector3.new(1, 0, self.RollingResistance)))
        self.SuspensionFrictionForce = SuspensionForce
            * -Vector3.new(math.abs(v3.X), math.abs(v3.Y), (math.abs(v3.Z)))
        self.ResistanceForce = self.Vehicle.PrimaryPart.CFrame.LookVector
            * (v2.Z * self.Model.AssemblyMass * self.RollingResistance)
        self.FrictionForce = -self.Vehicle.PrimaryPart.CFrame.RightVector
            * (v2.X * self.Model.AssemblyMass * 1)
    end
end

function u0:ApplyForce() -- Line: 88
    if not self.Raycast then
        self.VectorForce.Force = Vector3.new(0, 0, 0)
        return
    end

    self.VectorForce.Force = self.SuspensionForce + self.SuspensionFrictionForce
        + self.ResistanceForce
        + self.FrictionForce
end

function u0:UpdateModel() -- Line: 93
    local v1 = self.Vehicle.PrimaryPart.CFrame:VectorToObjectSpace(self.Model.Velocity)
    self.Weld.C1 = self.Offset
        * CFrame.new(0, -self.SuspensionHeight + self.Model.Size.Y / 2 - self.Offset.Y, 0)

    if self.Raycast then
        self.Weld.C1 = self.Offset
            * CFrame.new(0, -self.Raycast.Distance + self.Model.Size.Y / 2 - self.Offset.Y, 0)
    end

    local Weld_3 = self.Weld
    Weld_3.C0 = Weld_3.C0
        * CFrame.Angles(0, 0, (math.rad(self.ShouldMirror * v1.Z / (self.Model.Size.Y / 2))))
end

function u0:UpdateDebug() -- Line: 101
    if not self.Debug then
        return
    end

    self.UpIndicator.CFrame = (CFrame.new(self.Model.Position + Vector3.new(0, 5, 0)))
        * CFrame.Angles(1.5707963267948966, 0, 0)

    if self.Raycast then
        self.UpIndicator.CFrame = (CFrame.new(self.Model.Position + Vector3.new(0, 5, 0)))
            * CFrame.lookAt(Vector3.new(0, 0, 0), self.SuspensionForce.Unit)
    end

    print("\n\t[Suspension]: " .. tostring(self.SuspensionForce), "\n\t[SuspensionFriction]: " .. tostring(self.SuspensionFrictionForce), "\n\t[Resistance]: " .. tostring(self.ResistanceForce), "\n\t[Friction]: " .. tostring(self.FrictionForce), "\n\t[NET]: " .. tostring(self.VectorForce.Force))
end

return u0