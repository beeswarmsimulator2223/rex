-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders.Snapshot3D
-- Decompile time: 5.52 ms

require(script.Parent.Parent.Types)

local cameraPath = require(script.Parent._Utils.cameraPath)
local createPlayhead = require(script.Parent._Utils.createPlayhead)
local hideHumanoidNames = require(script.Parent._Utils.hideHumanoidNames)
local loadSnapshot = require(script.loadSnapshot)
local restoreFaceExpressions = require(script.restoreFaceExpressions)
local snapshotHeader = require(script.snapshotHeader)
local subtle = cameraPath.resolve("subtle")

local function isCharacter(a1) -- Line: 62; types: a1: userdata
    return a1:IsA("Model") and a1:FindFirstChildOfClass("Humanoid") ~= nil
end

local function orbitDistanceFor(a1, a2) -- Line: 70; types: a1: userdata, a2: table
    local v1, v2, v3
    local v4 = (-1 / 0)
    local v5 = nil
    local v6 = nil
    local v7 = nil

    for i, j in a2, v6, v7 do
        v3 = j:IsA("Model") and j:FindFirstChildOfClass("Humanoid") ~= nil

        if v3 then
            v3 = j:GetPivot().Position - v8.Position
            v1 = v3:Dot(v8.LookVector)

            if v1 >= 2 then
                v2 = v1 / v3.Magnitude

                if v4 < v2 then
                    v4 = v2
                    v5 = v1
                end
            end
        end
    end

    if v5 == nil then
        return 14
    end

    return (math.min(v5, 40))
end

local function destroyAll(a1) -- Line: 92; types: a1: table
    for i, j in a1 do
        j:Destroy()
    end
end

local function readRoots(a1) -- Line: 100; upvalues: snapshotHeader (val); types: a1: table
    local v1 = nil
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        if snapshotHeader.isHeader(j) then
            if v1 ~= nil then
                error((("Snapshot3D: snapshot has more than one %*"):format(snapshotHeader.HEADER_NAME)))
            end

            v1 = snapshotHeader.read(j)
        elseif not j:IsA("PVInstance") then
            warn((("Snapshot3D: skipping snapshot root %*, a %* with no position"):format(j.Name, j.ClassName)))
        else
            table.insert(v2, j)
        end
    end

    if v1 == nil then
        error((("Snapshot3D: snapshot has no %*"):format(snapshotHeader.HEADER_NAME)))
    end

    return v1, v2
end

return function(a1)
    -- Line: 123
    -- upvalues: loadSnapshot (val), readRoots (val), hideHumanoidNames (val), restoreFaceExpressions (val)
    -- upvalues: orbitDistanceFor (val), createPlayhead (val), cameraPath (val), subtle (val)
    -- types: a1: table?
    local v1
    local capturePath = if a1 == nil then nil else a1.capturePath

    if typeof(capturePath) ~= "string" or capturePath == "" then
        error("Snapshot3D: args.capturePath (the saved screenshot's file path) is required")
    end

    local v2 = loadSnapshot(capturePath)
    local Roots = v2.Snapshot:GetRoots()

    for i, j in v2.ExtraRoots do
        j:Destroy()
    end

    local success, err, v3 = pcall(readRoots, Roots)

    if not success then
        for k, n in Roots do
            n:Destroy()
        end

        error(err, 0)
    end

    local Model = Instance.new("Model")
    Model.Name = "Snapshot3D"
    local presentationOrigin = err.presentationOrigin

    for m, i5 in v3 do
        v1 = (i5:GetPivot()) - presentationOrigin
        i5:PivotTo(v1)

        i5.Parent = Model
    end

    for i6, i7 in Roots do
        if i7.Parent ~= Model then
            i7:Destroy()
        end
    end

    Model.WorldPivot = CFrame.new()
    hideHumanoidNames(Model)
    restoreFaceExpressions(Model)

    local u96 = err.cameraCFrame - presentationOrigin
    local u101 = orbitDistanceFor(u96, v3)
    local Camera = Instance.new("Camera")
    Camera.Name = "SceneCamera"
    Camera.CameraType = Enum.CameraType.Scriptable
    Camera.FieldOfView = err.fieldOfView
    Camera.Focus = CFrame.new(u96.Position + u96.LookVector * u101)
    Camera.Parent = Model
    local v4 = createPlayhead({
        root = Model,
        getDuration = function() -- Line: 177
            return 12
        end,
        syncVisuals = function(a1)
            -- Line: 180
            -- upvalues: Camera (val), cameraPath (upval), u96 (val), u101 (val), subtle (upval)
            -- types: a1: number
            local v1 = a1 % 12 / 12
            Camera.CFrame = cameraPath.evalAroundCamera(u96, u101, subtle, v1)
        end,
    })

    return {
        root = Model,
        camera = Camera,
        playhead = v4,
        capabilities = {canUserToggle = true, hasDuration = true},
        dispose = v4.dispose,
    }
end