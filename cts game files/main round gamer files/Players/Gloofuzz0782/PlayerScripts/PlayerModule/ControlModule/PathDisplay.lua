-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.PlayerModule.ControlModule.PathDisplay
-- Decompile time: 6.75 ms

local ImageHandleAdornment
local Players = game:GetService("Players")
local CommonUtils = script.Parent.Parent:WaitForChild("CommonUtils")
local u21 = require(CommonUtils:WaitForChild("FlagUtil")).getUserFlag("UserRaycastUpdateAPI2")
local u23 = RaycastParams.new()
u23.FilterType = Enum.RaycastFilterType.Exclude
local u25 = {spacing = 8, image = "rbxasset://textures/Cursors/Gamepad/Pointer.png"}
u25.imageSize = Vector2.new(2, 2)
local u32 = {}
local u33 = {}
local Model = Instance.new("Model")
Model.Name = "PathDisplayPoints"
local Part = Instance.new("Part")
Part.Anchored = true
Part.CanCollide = false
Part.Transparency = 1
Part.Name = "PathDisplayAdornee"
Part.CFrame = CFrame.new(0, 0, 0)
Part.Parent = Model
local u50 = {}
local u51 = 30
local v1 = u51

for i = 1, v1 do
    ImageHandleAdornment = Instance.new("ImageHandleAdornment")
    ImageHandleAdornment.Archivable = false
    ImageHandleAdornment.Adornee = Part
    ImageHandleAdornment.Image = u25.image
    ImageHandleAdornment.Size = u25.imageSize
    u50[i] = ImageHandleAdornment
end

local function retrieveFromPool() -- Line: 43; upvalues: u50 (val), u51 (ref)
    local v1 = u50[1]

    if not v1 then
        return nil
    end

    local v2 = u51
    u50[1] = u50[u51]
    u50[v2] = nil
    u51 = u51 - 1

    return v1
end

local function returnToPool(a1) -- Line: 54; upvalues: u51 (ref), u50 (val); types: a1: userdata
    u51 = u51 + 1
    u50[u51] = a1
end

local function renderPoint(a1, a2)
    -- Line: 59
    -- upvalues: u51 (ref), u50 (val), u21 (val), u23 (val), Players (val), Model (val)
    -- types: a1: vector
    local v1, v2, v3, v4

    if u51 == 0 then
        return nil
    end

    local v5 = u50[1]

    if v5 then
        v4 = u51
        u50[1] = u50[u51]
        u50[v4] = nil
        u51 = u51 - 1
        v1 = v5
    else
        v1 = nil
    end

    if u21 then
        u23.FilterDescendantsInstances = {Players.LocalPlayer.Character, workspace.CurrentCamera}
        v5 = workspace:Raycast(a1 + Vector3.new(0, 2, 0), Vector3.new(0, -8, 0), u23)

        if not v5 then
            return nil
        end

        v1.CFrame = CFrame.lookAlong(v5.Position, v5.Normal)
        v1.Parent = Model

        return v1
    end

    v5 = Ray.new(a1 + Vector3.new(0, 2, 0), (Vector3.new(0, -8, 0)))
    v2, v3, v4 = workspace:FindPartOnRayWithIgnoreList(
        v5,
        {Players.LocalPlayer.Character, workspace.CurrentCamera}
    )

    if not v2 then
        return nil
    end

    v1.CFrame = CFrame.new(v3, v3 + v4)
    v1.Parent = Model

    return v1
end

function u25.setCurrentPoints(a1) -- Line: 91; upvalues: u32 (ref)
    if typeof(a1) == "table" then
        u32 = a1
        return
    end

    u32 = {}
end

function u25.clearRenderedPath() -- Line: 99; upvalues: u33 (ref), u51 (ref), u50 (val), Model (val)
    for i, v in ipairs(u33) do
        v.Parent = nil
        u51 = u51 + 1
        u50[u51] = v
    end

    u33 = {}
    Model.Parent = nil
end

function u25.renderPath() -- Line: 108; upvalues: u25 (val), u32 (ref), u33 (ref), renderPoint (val), Model (val)
    u25.clearRenderedPath()

    if u32 and #u32 ~= 0 then
        local magnitude, v1, v2, v3
        local v4 = #u32
        local v5 = u32[v4]
        local v6 = 0
        u33[1] = (renderPoint(v5, true))

        if not u33[1] then
            return
        end

        while true do
            v5 = u32[v4]
            v1 = u32[v4 - 1]

            if v4 < 2 then
                break
            end

            v2 = v1 - v5
            magnitude = v2.magnitude

            if not (magnitude < v6) then
                v3 = renderPoint(v5 + v2.unit * v6, false)

                if v3 then
                    u33[#u33 + 1] = v3
                end

                v6 = v6 + u25.spacing
            else
                v6 = v6 - magnitude
                v4 = v4 - 1
            end
        end

        Model.Parent = workspace.CurrentCamera
    end
end

return u25