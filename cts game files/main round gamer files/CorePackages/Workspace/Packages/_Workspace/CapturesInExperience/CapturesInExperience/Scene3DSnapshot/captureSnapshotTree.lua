-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Scene3DSnapshot.captureSnapshotTree
-- Decompile time: 8.01 ms

local Parent_2 = script.Parent.Parent
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local selectSnapshotSources = require(script.Parent.selectSnapshotSources)
local CaptureService = require(Parent_2.Services.CaptureService)

local function snapToVoxelGrid(a1) -- Line: 64; types: a1: vector
    return (Vector3.new(math.floor(a1.X / 4) * 4, math.floor(a1.Y / 4) * 4, (math.floor(a1.Z / 4)) * 4))
end

local function getAppliedDescription(a1) -- Line: 72; types: a1: userdata
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")

    if Humanoid == nil then
        return nil
    end

    local success, err = pcall(function() -- Line: 77; upvalues: Humanoid (val)
        return Humanoid:GetAppliedDescription()
    end)

    if success then
        return err
    end

    return nil
end

local function freeze(a1) -- Line: 83; types: a1: userdata
    if not a1:IsA("Sound") and not a1:IsA("AudioPlayer") and not a1:IsA("Explosion") then
        if a1:IsA("BasePart") then
            a1.Anchored = true
            return
        end

        if a1:IsA("VideoFrame") then
            a1.Playing = false
        end

        return
    end

    a1:Destroy()
end

return {
    HEADER_NAME = "SnapshotHeader",
    AVATAR_DESCRIPTION_NAME = "Scene3DInspectDescription",
    captureSnapshotTree = function(a1)
        -- Line: 93
        -- upvalues: Workspace (val), Players (val), selectSnapshotSources (val), CaptureService (val), freeze (val)
        -- types: a1: table?
        local err_2, success_2, v1, v2
        local v3 = a1 or {}
        local camera = v3.camera or Workspace.CurrentCamera

        if camera == nil then
            return nil
        end

        local LocalPlayer = Players.LocalPlayer
        local localCharacter = v3.localCharacter
            or (if LocalPlayer == nil then nil else LocalPlayer.Character)
        local v4 = v3.maxDepth or 800
        local v5 = v3.fovMargin or 25
        local CFrame = camera.CFrame
        local FieldOfView = camera.FieldOfView
        local v6 = camera.ViewportSize.X / math.max(camera.ViewportSize.Y, 1)
        local v7 = {nearRadius = 30}
        local sceneRoot = v3.sceneRoot or Workspace
        v7.root = sceneRoot
        v7.cameraCFrame = CFrame
        v7.fieldOfView = FieldOfView
        v7.aspect = v6
        v7.maxDepth = v4
        v7.fovMargin = v5
        v7.localCharacter = localCharacter
        local v8 = selectSnapshotSources(v7)

        if #v8.looseParts == 0 and #v8.characters == 0 then
            return nil
        end

        local Configuration = Instance.new("Configuration")
        Configuration.Name = "SnapshotHeader"
        local Position = CFrame.Position

        Configuration:SetAttribute("PresentationOrigin", (Vector3.new(math.floor(Position.X / 4) * 4, math.floor(Position.Y / 4) * 4, (math.floor(Position.Z / 4)) * 4)))
        Configuration:SetAttribute("SelectionCameraCFrame", CFrame)
        Configuration:SetAttribute("SelectionFovDeg", FieldOfView)
        Configuration:SetAttribute("SelectionAspect", v6)
        Configuration:SetAttribute("SelectionFovMarginDeg", v5)
        Configuration:SetAttribute("SelectionMaxDepth", v4)
        Configuration:SetAttribute("SelectionNearRadius", 30)

        local u116 = table.clone(v8.looseParts)
        local v9 = #u116 + 1

        for i, j in v8.characters do
            table.insert(u116, j)
        end

        table.insert(u116, Configuration)

        local success, err = pcall(function() -- Line: 140; upvalues: CaptureService (upval), u116 (val)
            return CaptureService:CloneForSnapshot(u116, true)
        end)
        Configuration:Destroy()

        if not success then
            warn("CloneForSnapshot failed with error:", err)
            return nil
        end

        local Roots = err:GetRoots()
        local v10 = nil
        local v11 = nil

        for k, n in Roots, v10, v11 do
            for m, i5 in n:GetDescendants() do
                freeze(i5)
            end

            freeze(n)
        end

        v10 = nil
        v11 = nil

        for i6, i7 in v8.characters, v10, v11 do
            v1 = Roots[v9 + i6 - 1]

            if v1 ~= nil and v1.ClassName == i7.ClassName and v1.Name == i7.Name then
                local Humanoid = i7:FindFirstChildOfClass("Humanoid")

                if Humanoid ~= nil then
                    success_2, err_2 = pcall(function() -- Line: 77; upvalues: Humanoid (val)
                        return Humanoid:GetAppliedDescription()
                    end)
                    v2 = if not success_2 then nil else err_2
                else
                    v2 = nil
                end

                if v2 ~= nil then
                    v2.Name = "Scene3DInspectDescription"
                    v2.Parent = v1
                end
            end
        end

        return err
    end,
}