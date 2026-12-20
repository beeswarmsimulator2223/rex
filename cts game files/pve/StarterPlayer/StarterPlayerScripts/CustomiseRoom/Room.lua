-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.CustomiseRoom.Room
-- Decompile time: 24.55 ms

local ContentProvider = game:GetService("ContentProvider")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u10 = {}
local u11 = {-1400, -2800, -4200}
local u15 = nil
local u16 = {}
local u17 = nil
local u18 = nil

local function lightPos(a1) -- Line: 25
    local Parent = a1.Parent

    if Parent and Parent:IsA("Attachment") then
        return Parent.WorldPosition
    end

    if Parent and Parent:IsA("BasePart") then
        return Parent.Position
    end

    return nil
end

local function plateOf(a1) -- Line: 35
    local PREVIEW_PLATE = a1:FindFirstChild("PREVIEW_PLATE")

    if PREVIEW_PLATE and PREVIEW_PLATE:IsA("BasePart") then
        return PREVIEW_PLATE
    end

    return a1.PrimaryPart
end

local u22 = RaycastParams.new()
u22.FilterType = Enum.RaycastFilterType.Include

local function extent(a1, a2) -- Line: 46
    local CFrame_2, LookVector, RightVector, UpVector, v1, v2, v3, v4
    local v5 = nil
    local v6 = nil
    local v7 = a2

    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") and (j.Position - v7).Magnitude < 1500 then
            CFrame_2 = j.CFrame
            v1 = j.Size * 0.5
            RightVector = CFrame_2.RightVector
            UpVector = CFrame_2.UpVector
            LookVector = CFrame_2.LookVector
            v4 = Vector3.new((math.abs(RightVector.X)) * v1.X + (math.abs(UpVector.X)) * v1.Y + (math.abs(LookVector.X)) * v1.Z, (math.abs(RightVector.Y)) * v1.X + (math.abs(UpVector.Y)) * v1.Y + (math.abs(LookVector.Y)) * v1.Z, (math.abs(RightVector.Z)) * v1.X + (math.abs(UpVector.Z)) * v1.Y + (math.abs(LookVector.Z)) * v1.Z)
            v2 = j.Position - v4
            v3 = j.Position + v4
            v5 = v5 and v5:Min(v2) or v2
            v6 = v6 and v6:Max(v3) or v3
        end
    end

    if not v5 then
        return Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0))
    end

    return v5 - v7, v6 - v7
end

local function clear(a1, a2, a3) -- Line: 68; upvalues: u22 (val)
    local v1, v2
    local v3 = OverlapParams.new()
    v3.FilterType = Enum.RaycastFilterType.Exclude
    v3.FilterDescendantsInstances = {a1}
    v3.MaxParts = 1

    if #workspace:GetPartBoundsInBox(CFrame.new(a2), a3, v3) > 0 then
        return false
    end

    u22.FilterDescendantsInstances = {workspace.Terrain}
    v3 = a3 * 0.5
    local v4 = a2.Y + v3.Y
    local v5, v6 = a2, a3

    for i = 0, 4 do
        for j = 0, 4 do
            v1 = v5.X - v3.X + v6.X * i / 4
            v2 = v5.Z - v3.Z + v6.Z * j / 4

            if workspace:Raycast(Vector3.new(v1, v4, v2), Vector3.new(0, -v6.Y, 0), u22) then
                return false
            end
        end
    end

    return true
end

local function spot(a1, a2) -- Line: 91; upvalues: extent (val), u11 (val), clear (val)
    local v1, v2
    local v3, v4 = extent(a1, a2.Position)
    local v5 = (v3 + v4) * 0.5
    local v6 = v4 - v3 + Vector3.new(120, 120, 120)

    for i, j in u11 do
        v1 = -v5.X
        v2 = -v5.Z
        v4 = Vector3.new(v1, j, v2)

        if clear(a1, v4 + v5, v6) then
            return v4
        end
    end

    return (Vector3.new(4000, -20000, 4000))
end

local function settle(a1) -- Line: 104; upvalues: spot (val)
    local PrimaryPart
    local PREVIEW_PLATE = a1:FindFirstChild("PREVIEW_PLATE")

    if not (if not PREVIEW_PLATE then
        a1.PrimaryPart
    else
        if not PREVIEW_PLATE:IsA("BasePart") then a1.PrimaryPart else PREVIEW_PLATE) then
        return
    end

    local v1 = spot(a1, PrimaryPart)

    if 1 < (v1 - PrimaryPart.Position).Magnitude then
        a1:PivotTo((a1:GetPivot()) + (v1 - PrimaryPart.Position))
    end
end

local function prepare(a1) -- Line: 115; upvalues: spot (val)
    local Parent, PrimaryPart, WorldPosition
    local PREVIEW_PLATE = a1:FindFirstChild("PREVIEW_PLATE")

    if not (if not PREVIEW_PLATE then
        a1.PrimaryPart
    else
        if not PREVIEW_PLATE:IsA("BasePart") then a1.PrimaryPart else PREVIEW_PLATE) then
        return false
    end

    local PREVIEW_PLATE_2 = a1:FindFirstChild("PREVIEW_PLATE")
    local PrimaryPart_2 = if not PREVIEW_PLATE_2 then
        a1.PrimaryPart
    else
        if not PREVIEW_PLATE_2:IsA("BasePart") then a1.PrimaryPart else PREVIEW_PLATE_2

    if PrimaryPart_2 then
        local v1 = spot(a1, PrimaryPart_2)

        if 1 < (v1 - PrimaryPart_2.Position).Magnitude then
            a1:PivotTo((a1:GetPivot()) + (v1 - PrimaryPart_2.Position))
        end
    end

    local Position_2 = PrimaryPart.Position

    for i, j in a1:GetDescendants() do
        if not j:IsA("Light") then
            if not j:IsA("Script") then
                if j:IsA("BasePart") then
                    j.CanTouch = false
                end
            elseif j.RunContext == Enum.RunContext.Legacy then
                j.Enabled = false
            elseif j:IsA("BasePart") then
                j.CanTouch = false
            end
        elseif j.Shadows then
            Parent = j.Parent
            WorldPosition = if not Parent then
                if not Parent then
                    nil
                else
                    if not Parent:IsA("BasePart") then nil else Parent.Position
            else
                if not Parent:IsA("Attachment") then
                    if not Parent then
                        nil
                    else
                        if not Parent:IsA("BasePart") then nil else Parent.Position
                else
                    Parent.WorldPosition

            if WorldPosition and 70 < (WorldPosition - Position_2).Magnitude then
                j.Shadows = false
            end
        elseif not j:IsA("Script") then
            if j:IsA("BasePart") then
                j.CanTouch = false
            end
        elseif j.RunContext == Enum.RunContext.Legacy then
            j.Enabled = false
        elseif j:IsA("BasePart") then
            j.CanTouch = false
        end
    end

    return true
end

local function animate(a1) -- Line: 137; upvalues: u16 (val)
    local Animator, CharacterAnimations, Idle, err, success

    for i, j in a1:GetDescendants() do
        if j:IsA("Humanoid") then
            Animator = j:FindFirstChildOfClass("Animator")
            CharacterAnimations = Animator and Animator:FindFirstChild("CharacterAnimations")
            Idle = CharacterAnimations and CharacterAnimations:FindFirstChild("Idle")

            if Idle and Idle:IsA("Animation") then
                success, err = pcall(Animator.LoadAnimation, Animator, Idle)

                if success and err then
                    err.Looped = true
                    err:Play(0)
                    err:AdjustSpeed(0.8)
                    table.insert(u16, err)
                end
            end
        end
    end
end

function u10.available() -- Line: 157; upvalues: ReplicatedStorage (val)
    local customize_room = ReplicatedStorage:FindFirstChild("customize_room")
    local v1 = false

    if customize_room ~= nil then
        v1 = customize_room:IsA("Model")

        if v1 then
            local PREVIEW_PLATE = customize_room:FindFirstChild("PREVIEW_PLATE")
            v1 = (if not PREVIEW_PLATE then
                customize_room.PrimaryPart
            else
                if not PREVIEW_PLATE:IsA("BasePart") then customize_room.PrimaryPart else PREVIEW_PLATE)
                ~= nil
        end
    end

    return v1
end

function u10.load(a1)
    -- Line: 162
    -- upvalues: u15 (ref), ReplicatedStorage (val), prepare (val), spot (val), animate (val), u10 (val), u17 (ref)
    local v1

    if u15 then
        v1 = u15
        local PREVIEW_PLATE = v1:FindFirstChild("PREVIEW_PLATE")
        local PrimaryPart = if not PREVIEW_PLATE then
            v1.PrimaryPart
        else
            if not PREVIEW_PLATE:IsA("BasePart") then v1.PrimaryPart else PREVIEW_PLATE

        if PrimaryPart then
            local v2 = spot(v1, PrimaryPart)

            if 1 < (v2 - PrimaryPart.Position).Magnitude then
                v1:PivotTo((v1:GetPivot()) + (v2 - PrimaryPart.Position))
            end
        end

        u15.Parent = workspace
        animate(u15)
        u10.warm()

        v1 = os.clock()

        while u17 do
            if u17.done or not (os.clock() - v1 < 6) then
                break
            end

            if a1 then
                a1((math.min((os.clock() - v1) / 6, 1)))
            end

            task.wait(0.1)
        end

        if a1 then
            a1(1)
        end

        return u15
    end

    local customize_room = ReplicatedStorage:FindFirstChild("customize_room")

    if customize_room and customize_room:IsA("Model") then
        local v3 = customize_room:Clone()

        if not prepare(v3) then
            v3:Destroy()
            return nil
        end

        v3.Name = "CustomiseRoom"
        u15 = v3
        u15.Parent = workspace

        animate(u15)
        u10.warm()

        v1 = os.clock()

        while u17 do
            if u17.done or not (os.clock() - v1 < 6) then
                break
            end

            if a1 then
                a1((math.min((os.clock() - v1) / 6, 1)))
            end

            task.wait(0.1)
        end

        if a1 then
            a1(1)
        end

        return u15
    end

    return nil
end

function u10.warm() -- Line: 194; upvalues: u17 (ref), ReplicatedStorage (val), ContentProvider (val)
    if u17 then
        return
    end

    local customize_room = ReplicatedStorage:FindFirstChild("customize_room")

    if not customize_room then
        return
    end

    u17 = {done = false}
    task.spawn(function() -- Line: 203; upvalues: ContentProvider (upval), customize_room (val), u17 (upval)
        pcall(
            ContentProvider.PreloadAsync,
            ContentProvider,
            {customize_room}
        )

        u17.done = true
    end)
end

function u10.unload() -- Line: 209; upvalues: u16 (val), u15 (ref)
    for i, j in u16 do
        pcall(j.Stop, j, 0)
        pcall(j.Destroy, j)
    end

    table.clear(u16)

    if u15 then
        u15.Parent = nil
    end
end

function u10.model() -- Line: 220; upvalues: u15 (ref)
    return u15
end

local function wallOf(a1, a2) -- Line: 224
    local Size = a1.Size
    local LookVector = nil

    if not (Size.Z <= Size.X) then
        if Size.X <= Size.Y then
            LookVector = a1.CFrame.RightVector
        end
    elseif Size.Z <= Size.Y then
        LookVector = a1.CFrame.LookVector
    elseif Size.X <= Size.Y then
        LookVector = a1.CFrame.RightVector
    end

    if LookVector and not (0.3 < (math.abs(LookVector.Y))) then
        local Unit = Vector2.new(LookVector.X, LookVector.Z).Unit
        local v1 = Vector2.new(a1.Position.X, a1.Position.Z)

        return {n = Unit, a = v1, dist = math.abs(((v1 - a2):Dot(Unit)))}
    end

    return nil
end

function u10.facing() -- Line: 240; upvalues: u18 (ref), u15 (ref), wallOf (val)
    local v1, v2, v3, v4, v5

    if u18 then
        return u18
    end

    local PrimaryPart = u15

    if PrimaryPart then
        v1 = u15
        local PREVIEW_PLATE = v1:FindFirstChild("PREVIEW_PLATE")
        PrimaryPart = if not PREVIEW_PLATE then
            v1.PrimaryPart
        else
            if not PREVIEW_PLATE:IsA("BasePart") then v1.PrimaryPart else PREVIEW_PLATE
    end

    if not PrimaryPart then
        return nil
    end

    v1 = Vector2.new(PrimaryPart.Position.X, PrimaryPart.Position.Z)
    local v6 = {}

    for i, j in u15:GetDescendants() do
        if j:IsA("BasePart")
            and j.Material == Enum.Material.Glass
            and 20 < j.Size.Magnitude then
            v3 = wallOf(j, v1)

            if v3 and v3.dist < 60 then
                table.insert(v6, v3)
            end
        end
    end

    table.sort(
        v6,
        function(a1, a2) -- Line: 258
            return a1.dist < a2.dist
        end
    )

    local v7 = v6[1]

    if not v7 then
        return nil
    end

    local v8 = #v6

    for k = 2, v8 do
        v2 = v6[k]
        v3 = v7.n.X * v2.n.Y - v7.n.Y * v2.n.X
        v4 = math.abs(v3)

        if v4 > 0.7 then
            v4 = v7.n:Dot(v7.a)
            v5 = v2.n:Dot(v2.a)
            v5 = v1
                - Vector2.new((v4 * v2.n.Y - v5 * v7.n.Y) / v3, (v7.n.X * v5 - v2.n.X * v4) / v3)

            if 1 < v5.Magnitude then
                u18 = Vector3.new(v5.X, 0, v5.Y).Unit
                return u18
            end
        end
    end

    local n_4 = 0 <= ((v1 - v7.a):Dot(v7.n)) and v7.n or -v7.n
    u18 = Vector3.new(n_4.X, 0, n_4.Y).Unit

    return u18
end

function u10.plate() -- Line: 283; upvalues: u15 (ref)
    local v1
    local PrimaryPart = u15

    if PrimaryPart then
        v1 = u15
        local PREVIEW_PLATE = v1:FindFirstChild("PREVIEW_PLATE")
        PrimaryPart = if not PREVIEW_PLATE then
            v1.PrimaryPart
        else
            if not PREVIEW_PLATE:IsA("BasePart") then v1.PrimaryPart else PREVIEW_PLATE
    end

    if not PrimaryPart then
        return nil
    end

    v1 = PrimaryPart.Position.Y
        + (math.abs(PrimaryPart.CFrame.UpVector.Y)) * PrimaryPart.Size.Y * 0.5
    local v2 = PrimaryPart.CFrame - PrimaryPart.Position

    return CFrame.new(PrimaryPart.Position.X, v1, PrimaryPart.Position.Z) * v2,
        math.min(PrimaryPart.Size.X, PrimaryPart.Size.Z) * 0.5
end

return u10