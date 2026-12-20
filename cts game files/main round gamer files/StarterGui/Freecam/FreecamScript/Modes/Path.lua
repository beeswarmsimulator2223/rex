-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.Modes.Path
-- Decompile time: 14.10 ms

local v1 = {Name = "Path"}

local function makeNodePart() -- Line: 4
    local Part = Instance.new("Part")
    Part.Name = "FreecamNode"
    Part.Size = Vector3.new(0.5, 0.5, 0.5)
    Part.BrickColor = BrickColor.new("Bright yellow")
    Part.Material = Enum.Material.Neon
    Part.Anchored = true
    Part.CanCollide = false
    Part.CastShadow = false
    Part.Transparency = 1

    return Part
end

local u3 = {}
local u4 = {}

function v1.TapNode(a1) -- Line: 19; upvalues: u3 (ref), u4 (ref)
    local Position = workspace.CurrentCamera.CFrame.Position
    local Part = Instance.new("Part")
    Part.Name = "FreecamNode"
    Part.Size = Vector3.new(0.5, 0.5, 0.5)
    Part.BrickColor = BrickColor.new("Bright yellow")
    Part.Material = Enum.Material.Neon
    Part.Anchored = true
    Part.CanCollide = false
    Part.CastShadow = false
    Part.Transparency = 1
    local _workspace = workspace
    Part.Position = Position
    Part.Parent = _workspace

    table.insert(u3, Position)
    table.insert(u4, Part)
    warn("node " .. #u3 .. " placed")
end

function v1.CommitPath(a1) -- Line: 28; upvalues: u3 (ref), u4 (ref)
    if #u3 < 2 then
        warn("need at least 2 nodes")
        return false
    end

    a1._pendingNodes = u3
    a1._pendingParts = u4
    u3 = {}
    u4 = {}

    return true
end

function v1.ClearPending(a1) -- Line: 36; upvalues: u4 (ref), u3 (ref)
    for i, v in ipairs(u4) do
        v:Destroy()
    end

    u3 = {}
    u4 = {}
end

function v1.SetNodesHidden(a1, a2) -- Line: 41; upvalues: u4 (ref)
    local v1
    local _ipairs = ipairs
    local _nodes = a1._nodes or {}
    local v2 = a2

    for i, v in _ipairs(_nodes) do
        v1 = if not v2 then 0 else 1
        v.part.Transparency = v1
    end

    for i2, i3 in ipairs(u4) do
        i3.Transparency = if not v2 then 0 else 1
    end
end

function v1.OnEnter(a1, a2) -- Line: 50
    local Part, _workspace, v1
    a1._nodes = {}
    a1._offset = Vector3.new()
    a2.state.currentNodeIndex = 1
    a2.state.pathProgress = 0
    local _pendingNodes = a1._pendingNodes or {}
    local _pendingParts = a1._pendingParts or {}
    a1._pendingNodes = nil
    a1._pendingParts = nil
    local v2, v3 = a1, a2

    for i, v in ipairs(_pendingNodes) do
        v1 = Vector3.new()

        if v3.followAttach and v3.followAttach.Parent then
            v1 = v - v3.followAttach.WorldPosition
        end

        Part = _pendingParts[i]

        if not Part then
            Part = Instance.new("Part")
            Part.Name = "FreecamNode"
            Part.Size = Vector3.new(0.5, 0.5, 0.5)
            Part.BrickColor = BrickColor.new("Bright yellow")
            Part.Material = Enum.Material.Neon
            Part.Anchored = true
            Part.CanCollide = false
            Part.CastShadow = false
            Part.Transparency = 1
        end

        _workspace = workspace
        Part.Position = v
        Part.Parent = _workspace

        table.insert(
            v2._nodes,
            {position = v, relativePosition = v1, part = Part}
        )
    end

    if not (#v2._nodes >= 2) then
        v2._arcTable = {0}
        v2._arcTotal = 0

        return
    end

    local v4, v5 = buildArcTable(v2._nodes, 128)
    v2._arcTable = v4
    v2._arcTotal = v5
end

function v1.OnExit(a1, a2) -- Line: 74
    for i, v in ipairs(a1._nodes) do
        if v.part then
            v.part:Destroy()
        end
    end

    table.clear(a1._nodes)

    a1._offset = Vector3.new()
    a1._arcTable = nil
    a1._arcTotal = 0
    a2.state.currentNodeIndex = 1
    a2.state.pathProgress = 0
end

local function catmullRom(a1, a2, a3, a4, a5) -- Line: 86
    return 0.5
        * (2 * a2 + (-a1 + a3) * a5
            + (2 * a1 - 5 * a2 + 4 * a3 - a4) * a5 * a5
            + (-a1 + 3 * a2 - 3 * a3 + a4) * a5 * a5 * a5)
end

local function sampleSpline(a1, a2) -- Line: 94
    local v1 = #a1
    local v2 = math.clamp(math.floor(a2 * (v1 - 1)), 0, v1 - 2)
    local v3 = a2 * (v1 - 1) - v2
    local v4 = v2 + 1
    local v5 = v2 + 2
    local position = a1[math.max(v4 - 1, 1)].position
    local position_2 = a1[v4].position
    local position_3 = a1[v5].position
    local position_4 = a1[math.min(v5 + 1, v1)].position

    return 0.5
        * (2 * position_2 + (-position + position_3) * v3
            + (2 * position - 5 * position_2 + 4 * position_3 - position_4) * v3 * v3
            + (-position + 3 * position_2 - 3 * position_3 + position_4) * v3 * v3 * v3)
end

function buildArcTable(a1, a2) -- Line: 108; upvalues: sampleSpline (val)
    local v1
    local v2 = {0}
    local v3 = 0
    local v4 = a2 - 1

    for i = 0, v4 do
        v1 = sampleSpline(a1, i / a2)
        v3 = v3 + (sampleSpline(a1, (i + 1) / a2) - v1).Magnitude

        table.insert(v2, v3)
    end

    return v2, v3
end

local function getSplinePosition(a1, a2, a3, a4) -- Line: 120; upvalues: sampleSpline (val)
    local v1
    local v2 = a2 * a4
    local v3 = #a3 - 1
    local v4 = 1
    local v5 = #a3
    local v6, v7 = a3, a1

    while v4 < v5 - 1 do
        v1 = math.floor((v4 + v5) / 2)

        if not (v6[v1] < v2) then
            v5 = v1
        else
            v4 = v1
        end
    end

    return (sampleSpline(v7, (v4 - 1 + (v2 - v6[v4]) / math.max(v6[v5] - v6[v4], 1e-06)) / v3))
end

function v1.Step(a1, a2) -- Line: 133; upvalues: getSplinePosition (val)
    local state = a2.state
    local _nodes = a1._nodes

    if #_nodes < 2 then
        return nil
    end

    if a2.followAttach and a2.followAttach.Parent and a2.argG then
        local WorldPosition = a2.followAttach.WorldPosition

        for i, v in ipairs(_nodes) do
            v.position = WorldPosition + v.relativePosition
            v.part.Position = v.position
        end

        local v1, v2 = buildArcTable(_nodes, 128)
        a1._arcTable = v1
        a1._arcTotal = v2
    end

    state.pathProgress = math.clamp(state.pathProgress + a2.vel.Z * a2.dt * a2.NAV_GAIN.Z / 100, 0, 1)
    local v3 = getSplinePosition(_nodes, state.pathProgress, a1._arcTable, a1._arcTotal)
    local v4 = CFrame.fromEulerAnglesYXZ(state.cameraRot.X, state.cameraRot.Y, state.cameraRoll)
    a1._offset = a1._offset
        + v4:vectorToWorldSpace((Vector3.new(a2.vel.X, a2.vel.Y, 0)) * a2.NAV_GAIN * a2.dt)
    state.cameraPos = v3 + a1._offset

    return CFrame.new(state.cameraPos) * v4
end

function v1.GetNodeCount(a1) -- Line: 155
    return #a1._nodes
end

return v1