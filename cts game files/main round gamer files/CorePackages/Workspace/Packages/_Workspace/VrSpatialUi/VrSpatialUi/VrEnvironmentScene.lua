-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrSpatialUi.VrSpatialUi.VrEnvironmentScene
-- Decompile time: 3.19 ms

local Parent = (script:FindFirstAncestor("VrSpatialUi")).Parent
local getSceneOverridesStore = (require(Parent.Style)).getSceneOverridesStore
local u10 = nil

local function applyColorToBaseParts(a1, a2) -- Line: 28; types: a1: userdata, a2: userdata
    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") then
            j.Color = a2
        end
    end
end

local function applySceneOverrides(a1) -- Line: 36; upvalues: applyColorToBaseParts (val); types: a1: table?
    if not a1 then
        return
    end

    local v1 = workspace:FindFirstChild("VR Environment")

    if not v1 then
        return
    end

    local Core_Platform = v1:FindFirstChild("Core_Platform")

    if Core_Platform then
        applyColorToBaseParts(Core_Platform, a1.LargerShapes)
    end

    local MidGround_CubeFloor = v1:FindFirstChild("MidGround_CubeFloor")

    if MidGround_CubeFloor then
        applyColorToBaseParts(MidGround_CubeFloor, a1.LargerShapes)
    end
end

return {
    initialize = function() -- Line: 64; upvalues: u10 (ref), getSceneOverridesStore (val), applySceneOverrides (val)
        if u10 then
            u10()

            u10 = nil
        end

        local v1 = getSceneOverridesStore()
        applySceneOverrides(v1.getSceneOverrides())

        u10 = v1.subscribe(function(a1) -- Line: 69; upvalues: applySceneOverrides (upval)
            applySceneOverrides(a1)
        end)
    end,
    deinitialize = function() -- Line: 57; upvalues: u10 (ref)
        if u10 then
            u10()

            u10 = nil
        end
    end,
    getVrEnvironment = function() -- Line: 24
        return workspace:FindFirstChild("VR Environment")
    end,
}