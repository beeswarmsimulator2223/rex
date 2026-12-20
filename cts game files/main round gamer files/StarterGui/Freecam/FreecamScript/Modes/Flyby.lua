-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.Modes.Flyby
-- Decompile time: 24.18 ms

local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local v1 = {Name = "Flyby"}

local function newSpring(a1, a2) -- Line: 16
    return {f = a1, p = a2, v = a2 * 0}
end

local function stepSpring(a1, a2, a3) -- Line: 19
    local v1 = a1.f * 2 * 3.141592653589793
    local v2 = a3 - a1.p
    local v3 = math.exp(-v1 * a2)
    local v4 = a3 + (a1.v * a2 - v2 * (v1 * a2 + 1)) * v3
    local v5 = (v1 * a2 * (v2 * v1 - a1.v) + a1.v) * v3
    a1.p = v4
    a1.v = v5

    return v4
end

local v2 = Vector2.new()
local u16 = {f = 3, p = v2}
u16.v = v2 * 0
local u18 = nil
local u19 = nil
local u20 = false
local u21 = 5
local u23 = Vector3.new()
local u25 = Vector3.new()
local u26 = Vector3.new(0, 1, 0)
local u28 = Vector3.new()
local u29 = nil
local u30 = nil
local u31 = nil

local function getVehicleState(a1) -- Line: 43
    local Parent = a1.Parent

    if not Parent then
        return nil, nil, nil
    end

    return a1.WorldPosition, Parent.AssemblyLinearVelocity, Parent.AssemblyAngularVelocity
end

local function predictPosition(a1, a2, a3, a4) -- Line: 49
    local Magnitude = a3.Magnitude

    if Magnitude < 0.05 then
        return a1 + a2 * a4
    end

    local v1 = a2.Magnitude / Magnitude
    local Unit = a3.Unit
    local v2 = a1 + Unit:Cross(a2 - Unit * (Unit:Dot(a2))).Unit * v1
    local v3 = Magnitude * a4
    v1 = a1 - v2

    return v2 + CFrame.fromAxisAngle(Unit, v3) * v1
end

local function buildArcPoints(a1, a2, a3, a4) -- Line: 64; upvalues: predictPosition (val)
    local v1 = {}

    for i = 0, 60 do
        table.insert(v1, (predictPosition(a1, a2, a3, i / 60 * a4)))
    end

    return v1
end

local function clearArc() -- Line: 72; upvalues: u31 (ref)
    if u31 then
        u31:Destroy()

        u31 = nil
    end
end

local function drawArc(a1) -- Line: 76; upvalues: u31 (ref)
    local Attachment, Attachment_2, Beam, Part

    if u31 then
        u31:Destroy()

        u31 = nil
    end

    u31 = Instance.new("Folder")
    u31.Name = "FlybyArc"
    u31.Parent = workspace
    local v1 = #a1 - 1

    for i = 1, v1 do
        Part = Instance.new("Part")
        Part.Anchored = true
        Part.CanCollide = false
        Part.CastShadow = false
        Part.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)
        Part.Transparency = 1
        Part.Parent = u31
        Attachment = Instance.new("Attachment")
        Attachment_2 = Instance.new("Attachment")
        Attachment.WorldPosition = a1[i]
        Attachment_2.WorldPosition = a1[i + 1]
        Attachment.Parent = Part
        Attachment_2.Parent = Part
        Beam = Instance.new("Beam")
        Beam.Attachment0 = Attachment
        Beam.Attachment1 = Attachment_2
        Beam.Width0 = 0.08
        Beam.Width1 = 0.08
        Beam.Color = ColorSequence.new(Color3.fromRGB(255, 200, 60))
        Beam.Transparency = NumberSequence.new(0.3)
        Beam.FaceCamera = true
        Beam.Segments = 1
        Beam.Parent = Part
    end

    local Part_2 = Instance.new("Part")
    Part_2.Anchored = true
    Part_2.CanCollide = false
    Part_2.CastShadow = false
    Part_2.Size = Vector3.new(0.4000000059604645, 0.4000000059604645, 0.4000000059604645)
    Part_2.Shape = Enum.PartType.Ball
    Part_2.Color = Color3.fromRGB(255, 200, 60)
    Part_2.Material = Enum.Material.Neon
    Part_2.Position = a1[#a1]
    Part_2.Parent = u31
end

local function computeApproachBasis(a1) -- Line: 118
    local Unit = 0.1 < a1.Magnitude and a1.Unit or Vector3.new(0, 0, -1)
    local v1 = Unit:Cross((Vector3.new(0, 1, 0)))
    local Unit_2 = if not (v1.Magnitude < 0.001) then v1.Unit else Vector3.new(1, 0, 0)

    return Unit, Unit_2, Unit_2:Cross(Unit).Unit
end

local function lookAtCFrame(a1, a2) -- Line: 126
    local Unit, Unit_2
    local v1 = a2 - a1
    local v2 = (if not (v1.Magnitude < 0.001) then v1.Unit else Vector3.new(0, 0, -1)):Cross((Vector3.new(0, 1, 0)))

    return CFrame.fromMatrix(a1, Unit_2, ((if not (v2.Magnitude < 0.001) then v2.Unit else Vector3.new(1, 0, 0)):Cross(Unit)).Unit, -Unit)
end

local function doCommit(a1)
    -- Line: 135
    -- upvalues: u20 (ref), u19 (ref), u23 (ref), u25 (ref), u26 (ref), u31 (ref), ContextActionService (val)
    if not u20 and u19 then
        local AssemblyLinearVelocity
        local Parent = a1.Parent

        if Parent then
            local WorldPosition = a1.WorldPosition
            AssemblyLinearVelocity = Parent.AssemblyLinearVelocity
            local AssemblyAngularVelocity = Parent.AssemblyAngularVelocity
        else
            AssemblyLinearVelocity = nil
        end

        if AssemblyLinearVelocity then
            local Unit_2
            local Unit = 0.1 < AssemblyLinearVelocity.Magnitude and AssemblyLinearVelocity.Unit
                or Vector3.new(0, 0, -1)
            local v1 = Unit:Cross((Vector3.new(0, 1, 0)))
            local Unit_3 = ((if not (v1.Magnitude < 0.001) then v1.Unit else Vector3.new(1, 0, 0)):Cross(Unit)).Unit
            u23 = Unit
            u25 = Unit_2
            u26 = Unit_3
        end

        u20 = true

        if u31 then
            u31:Destroy()

            u31 = nil
        end

        ContextActionService:UnbindAction("FlybyScrollSink")
    end
end

function v1.OnEnter(a1, a2)
    -- Line: 146
    -- upvalues: u20 (ref), u19 (ref), u28 (ref), u21 (ref), u18 (ref), u16 (ref), buildArcPoints (val), drawArc (val)
    -- upvalues: ContextActionService (val), u29 (ref), UserInputService (val), u30 (ref), u23 (ref), u25 (ref)
    -- upvalues: u26 (ref), u31 (ref)
    local AssemblyAngularVelocity, AssemblyLinearVelocity, WorldPosition, v1
    u20 = false
    u19 = nil
    u28 = Vector3.new()
    u21 = 5
    u18 = nil
    local v2 = Vector2.new()
    u16 = {f = 3, p = v2, v = v2 * 0}
    local followAttach = a2.followAttach
    local Parent = followAttach.Parent

    if Parent then
        WorldPosition = followAttach.WorldPosition
        AssemblyLinearVelocity = Parent.AssemblyLinearVelocity
        AssemblyAngularVelocity = Parent.AssemblyAngularVelocity
    else
        WorldPosition = nil
        AssemblyLinearVelocity = nil
        AssemblyAngularVelocity = nil
    end

    if WorldPosition and AssemblyLinearVelocity and AssemblyAngularVelocity then
        v1 = buildArcPoints(WorldPosition, AssemblyLinearVelocity, AssemblyAngularVelocity, u21)
        drawArc(v1)

        u19 = v1[#v1]
    end

    v1 = ContextActionService
    local Value = Enum.ContextActionPriority.High.Value
    local MouseWheel = Enum.UserInputType.MouseWheel

    v1:BindActionAtPriority(
        "FlybyScrollSink",
        function() -- Line: 163
            return Enum.ContextActionResult.Sink
        end,
        false,
        Value,
        MouseWheel
    )

    u29 = UserInputService.InputChanged:Connect(function(a1)
        -- Line: 168
        -- upvalues: u20 (upval), u21 (upval), followAttach (val), buildArcPoints (upval), drawArc (upval), u19 (upval)
        local AssemblyAngularVelocity, AssemblyLinearVelocity, WorldPosition

        if u20 or a1.UserInputType ~= Enum.UserInputType.MouseWheel then
            return
        end

        u21 = math.clamp(u21 - a1.Position.Z * 0.5, 1, 30)
        local Parent = followAttach.Parent

        if Parent then
            WorldPosition = followAttach.WorldPosition
            AssemblyLinearVelocity = Parent.AssemblyLinearVelocity
            AssemblyAngularVelocity = Parent.AssemblyAngularVelocity
        else
            WorldPosition = nil
            AssemblyLinearVelocity = nil
            AssemblyAngularVelocity = nil
        end

        if WorldPosition and AssemblyLinearVelocity and AssemblyAngularVelocity then
            local v1 = buildArcPoints(WorldPosition, AssemblyLinearVelocity, AssemblyAngularVelocity, u21)
            drawArc(v1)

            u19 = v1[#v1]
        end
    end)
    u30 = UserInputService.InputBegan:Connect(function(a1, a2)
        -- Line: 180
        -- upvalues: followAttach (val), u20 (upval), u19 (upval), u23 (upval), u25 (upval), u26 (upval), u31 (upval)
        -- upvalues: ContextActionService (upval)
        if a2 then
            return
        end

        if a1.KeyCode ~= Enum.KeyCode.Return and a1.KeyCode ~= Enum.KeyCode.E then
            return
        end

        if not u20 then
            local AssemblyLinearVelocity

            if not u19 then
                return
            end

            local Parent = followAttach.Parent

            if Parent then
                local WorldPosition = followAttach.WorldPosition
                AssemblyLinearVelocity = Parent.AssemblyLinearVelocity
                local AssemblyAngularVelocity = Parent.AssemblyAngularVelocity
            else
                AssemblyLinearVelocity = nil
            end

            if AssemblyLinearVelocity then
                local Unit_2
                local Unit = 0.1 < AssemblyLinearVelocity.Magnitude and AssemblyLinearVelocity.Unit
                    or Vector3.new(0, 0, -1)
                local v1 = Unit:Cross((Vector3.new(0, 1, 0)))
                local Unit_3 = ((if not (v1.Magnitude < 0.001) then v1.Unit else Vector3.new(1, 0, 0)):Cross(Unit)).Unit
                u23 = Unit
                u25 = Unit_2
                u26 = Unit_3
            end

            u20 = true

            if u31 then
                u31:Destroy()

                u31 = nil
            end

            ContextActionService:UnbindAction("FlybyScrollSink")
        end
    end)
end

function v1.OnExit(a1, a2)
    -- Line: 187
    -- upvalues: u20 (ref), u19 (ref), u18 (ref), u31 (ref), ContextActionService (val), u29 (ref), u30 (ref)
    u20 = false
    u19 = nil
    u18 = nil

    if u31 then
        u31:Destroy()

        u31 = nil
    end

    ContextActionService:UnbindAction("FlybyScrollSink")

    if u29 then
        u29:Disconnect()

        u29 = nil
    end

    if u30 then
        u30:Disconnect()

        u30 = nil
    end
end

function v1.Step(a1, a2)
    -- Line: 197
    -- upvalues: u20 (ref), buildArcPoints (val), u21 (ref), u19 (ref), drawArc (val), lookAtCFrame (val)
    -- upvalues: UserInputService (val), u28 (ref), u23 (ref), u25 (ref), u26 (ref), u18 (ref), u16 (ref)
    local AssemblyAngularVelocity, AssemblyLinearVelocity, WorldPosition, v1, v2, v3, v4
    local state = a2.state
    local dt = a2.dt
    local followAttach = a2.followAttach
    local Parent = followAttach.Parent

    if Parent then
        WorldPosition = followAttach.WorldPosition
        AssemblyLinearVelocity = Parent.AssemblyLinearVelocity
        AssemblyAngularVelocity = Parent.AssemblyAngularVelocity
    else
        WorldPosition = nil
        AssemblyLinearVelocity = nil
        AssemblyAngularVelocity = nil
    end

    if not u20 then
        if WorldPosition and AssemblyLinearVelocity and AssemblyAngularVelocity then
            local v5 = buildArcPoints(WorldPosition, AssemblyLinearVelocity, AssemblyAngularVelocity, u21)
            u19 = v5[#v5]

            drawArc(v5)
        end

        if not u19 then
            return nil
        end

        v3 = u19 + Vector3.new(0, 4, 0)
        v4 = lookAtCFrame(v3, WorldPosition or u19)
        state.cameraPos = v3
        v1, v2 = v4:ToEulerAnglesYXZ()
        state.cameraRot = Vector2.new(v1, v2)

        return v4
    end

    local v6 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
    v3 = 64 * dt
    local v7 = v3 * (if not v6 then 1 else 0.25)
    v6 = if not UserInputService:IsKeyDown(Enum.KeyCode.W) then 0 else 1
    v3 = if not UserInputService:IsKeyDown(Enum.KeyCode.S) then 0 else 1
    v4 = if not UserInputService:IsKeyDown(Enum.KeyCode.D) then 0 else 1
    v1 = if not UserInputService:IsKeyDown(Enum.KeyCode.A) then 0 else 1
    v2 = if not UserInputService:IsKeyDown(Enum.KeyCode.E) then 0 else 1
    local v8 = if not UserInputService:IsKeyDown(Enum.KeyCode.Q) then 0 else 1
    u28 = u28 + u23 * (v6 - v3) * v7 + u25 * (v4 - v1) * v7
        + u26 * (v2 - v8) * v7
    v8 = u19 + u28
    v2 = WorldPosition or u19

    if u18 then
        v1 = 1 - math.exp(-dt / 0.18)
        u18 = u18:Lerp(v2, v1)
    else
        u18 = v2
    end

    local v9, v10 = lookAtCFrame(v8, u18):ToEulerAnglesYXZ()
    local v11 = u16
    local v12 = Vector2.new(v9, v10)
    v2 = v11.f * 2 * 3.141592653589793
    v4 = v12 - v11.p
    v3 = math.exp(-v2 * dt)
    local v13 = v12 + (v11.v * dt - v4 * (v2 * dt + 1)) * v3
    v6 = (v2 * dt * (v4 * v2 - v11.v) + v11.v) * v3
    v11.p = v13
    v11.v = v6
    v10 = (CFrame.new(v8))
        * (CFrame.fromEulerAnglesYXZ(v13.X, v13.Y, state.cameraRoll))
    state.cameraPos = v8
    state.cameraRot = v13

    return v10
end

return v1