-- Script path: game:GetService("ReplicatedStorage").PlayerModule.CameraModule.ZoomController
-- Decompile time: 5.83 ms

local Popper = require(script:WaitForChild("Popper"))
local clamp = math.clamp
local exp = math.exp
local min = math.min
local max = math.max
local CameraMinZoomDistance = nil
local CameraMaxZoomDistance = nil
local LocalPlayer = game:GetService("Players").LocalPlayer

local function updateBounds()
    -- Line: 21
    -- upvalues: CameraMinZoomDistance (ref), LocalPlayer (val), CameraMaxZoomDistance (ref)
    CameraMinZoomDistance = LocalPlayer.CameraMinZoomDistance
    CameraMaxZoomDistance = LocalPlayer.CameraMaxZoomDistance
end

CameraMinZoomDistance = LocalPlayer.CameraMinZoomDistance
CameraMaxZoomDistance = LocalPlayer.CameraMaxZoomDistance

;(LocalPlayer:GetPropertyChangedSignal("CameraMinZoomDistance")):Connect(updateBounds)
;(LocalPlayer:GetPropertyChangedSignal("CameraMaxZoomDistance")):Connect(updateBounds)

local u38 = {}
u38.__index = u38

function u38.new(a1, a2, a3, a4)
    -- Line: 35
    -- upvalues: clamp (val), u38 (val)
    -- types: a1: number, a2: number, a3: number, a4: number
    local v1 = clamp(a2, a3, a4)
    return (setmetatable(
        {
            v = 0,
            freq = a1,
            x = v1,
            minValue = a3,
            maxValue = a4,
            goal = v1,
        },
        u38
    ))
end

function u38:Step(a2) -- Line: 47; upvalues: exp (val); types: self: table, a2: number
    local v1 = self.freq * 2 * 3.141592653589793
    local x = self.x
    local v = self.v
    local minValue = self.minValue
    local maxValue = self.maxValue
    local goal = self.goal
    local v2 = goal - x
    local v3 = v1 * a2
    local v4 = exp(-v3)
    local v5 = goal + (v * a2 - v2 * (v3 + 1)) * v4
    local v6 = ((v2 * v1 - v) * v3 + v) * v4

    if v5 < minValue then
        v5 = minValue
        v6 = 0
    elseif maxValue < v5 then
        v5 = maxValue
        v6 = 0
    end

    self.x = v5
    self.v = v6

    return v5
end

local u46 = u38.new(4.5, 12.5, 0.5, CameraMaxZoomDistance)

local function stepTargetZoom(a1, a2, a3, a4)
    -- Line: 79
    -- upvalues: clamp (val)
    -- types: a1: number, a2: number, a3: number, a4: number
    local v1 = clamp(a1 + a2 * (a1 * 0.0375 + 1), a3, a4)

    if v1 < 1 then
        v1 = a2 <= 0 and a3 or 1
    end

    return v1
end

local u48 = 0

return {
    Update = function(a1, a2, a3)
        -- Line: 90
        -- upvalues: u46 (val), u48 (ref), CameraMinZoomDistance (ref), CameraMaxZoomDistance (ref), clamp (val)
        -- upvalues: max (val), Popper (val), min (val)
        -- types: a1: number, a2: userdata
        local v1 = (1 / 0)

        if 1 < u46.goal then
            local x = u46.x
            local goal = u46.goal
            local v2 = u48
            local v3 = CameraMinZoomDistance
            local v4 = CameraMaxZoomDistance
            local v5 = clamp(goal + v2 * (goal * 0.0375 + 1), v3, v4)

            if v5 < 1 then
                v5 = v2 <= 0 and v3 or 1
            end

            local v6 = max(x, v5)
            v1 = Popper(a2 * CFrame.new(0, 0, 0.5), v6 - 0.5, a3) + 0.5
        end

        u46.minValue = 0.5
        u46.maxValue = min(CameraMaxZoomDistance, v1)

        return u46:Step(a1)
    end,
    GetZoomRadius = function() -- Line: 113; upvalues: u46 (val)
        return u46.x
    end,
    SetZoomParameters = function(a1, a2) -- Line: 117; upvalues: u46 (val), u48 (ref)
        u46.goal = a1
        u48 = a2
    end,
}