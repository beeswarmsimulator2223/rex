-- Script path: game:GetService("ReplicatedStorage").PlayerModule.ControlModule.PathDisplay
-- Decompile time: 5.40 ms

local ImageHandleAdornment
local u0 = {spacing = 8, image = "rbxasset://textures/Cursors/Gamepad/Pointer.png"}
u0.imageSize = Vector2.new(2, 2)
local u7 = {}
local u8 = {}
local Model = Instance.new("Model")
Model.Name = "PathDisplayPoints"
local Part = Instance.new("Part")
Part.Anchored = true
Part.CanCollide = false
Part.Transparency = 1
Part.Name = "PathDisplayAdornee"
Part.CFrame = CFrame.new(0, 0, 0)
Part.Parent = Model
local u25 = {}
local u26 = 30
local v1 = u26

for i = 1, v1 do
    ImageHandleAdornment = Instance.new("ImageHandleAdornment")
    ImageHandleAdornment.Archivable = false
    ImageHandleAdornment.Adornee = Part
    ImageHandleAdornment.Image = u0.image
    ImageHandleAdornment.Size = u0.imageSize
    u25[i] = ImageHandleAdornment
end

local function retrieveFromPool() -- Line: 31; upvalues: u25 (val), u26 (ref)
    local v1 = u25[1]

    if not v1 then
        return
    end

    local v2 = u26
    u25[1] = u25[u26]
    u25[v2] = nil
    u26 = u26 - 1

    return v1
end

local function returnToPool(a1) -- Line: 42; upvalues: u26 (ref), u25 (val); types: a1: userdata
    u26 = u26 + 1
    u25[u26] = a1
end

local function renderPoint(a1, a2) -- Line: 47; upvalues: u26 (ref), u25 (val), Model (val); types: a1: vector
    if u26 == 0 then
        return
    end

    local v1 = Ray.new(a1 + Vector3.new(0, 2, 0), (Vector3.new(0, -8, 0)))
    local v2, v3, v4 = workspace:FindPartOnRayWithIgnoreList(
        v1,
        {game.Players.LocalPlayer.Character, workspace.CurrentCamera}
    )

    if not v2 then
        return
    end

    v2 = CFrame.new(v3, v3 + v4)
    v3 = u25[1]

    if v3 then
        local v5 = u26
        u25[1] = u25[u26]
        u25[v5] = nil
        u26 = u26 - 1
        v4 = v3
    else
        v4 = nil
    end

    v4.CFrame = v2
    v4.Parent = Model

    return v4
end

function u0.setCurrentPoints(a1) -- Line: 66; upvalues: u7 (ref)
    if typeof(a1) == "table" then
        u7 = a1
        return
    end

    u7 = {}
end

function u0.clearRenderedPath() -- Line: 74; upvalues: u8 (ref), u26 (ref), u25 (val), Model (val)
    for i, v in ipairs(u8) do
        v.Parent = nil
        u26 = u26 + 1
        u25[u26] = v
    end

    u8 = {}
    Model.Parent = nil
end

function u0.renderPath() -- Line: 83; upvalues: u0 (val), u7 (ref), u8 (ref), renderPoint (val), Model (val)
    u0.clearRenderedPath()

    if u7 and #u7 ~= 0 then
        local magnitude, v1, v2, v3
        local v4 = #u7
        local v5 = u7[v4]
        local v6 = 0
        u8[1] = (renderPoint(v5, true))

        if not u8[1] then
            return
        end

        while true do
            v5 = u7[v4]
            v1 = u7[v4 - 1]

            if v4 < 2 then
                break
            end

            v2 = v1 - v5
            magnitude = v2.magnitude

            if not (magnitude < v6) then
                v3 = renderPoint(v5 + v2.unit * v6, false)

                if v3 then
                    u8[#u8 + 1] = v3
                end

                v6 = v6 + u0.spacing
            else
                v6 = v6 - magnitude
                v4 = v4 - 1
            end
        end

        Model.Parent = workspace.CurrentCamera
    end
end

return u0