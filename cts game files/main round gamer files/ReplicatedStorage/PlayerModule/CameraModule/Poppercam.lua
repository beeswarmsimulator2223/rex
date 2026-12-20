-- Script path: game:GetService("ReplicatedStorage").PlayerModule.CameraModule.Poppercam
-- Decompile time: 5.94 ms

local ZoomController = require(script.Parent:WaitForChild("ZoomController"))
local u8 = {}
u8.__index = u8
local u10 = CFrame.new()

local function cframeToAxis(a1) -- Line: 8; types: a1: userdata
    local v1, v2 = a1:toAxisAngle()
    return v1 * v2
end

local function axisToCFrame(a1) -- Line: 13; upvalues: u10 (val); types: a1: vector
    local magnitude = a1.magnitude

    if magnitude > 1e-05 then
        return CFrame.fromAxisAngle(a1, magnitude)
    end

    return u10
end

local function extractRotation(a1) -- Line: 21; types: a1: userdata
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    _, _, _, v4, v5, v6, v7, v8, v9, v1, v2, v3 = a1:components()

    return CFrame.new(0, 0, 0, v4, v5, v6, v7, v8, v9, v1, v2, v3)
end

function u8.new() -- Line: 26; upvalues: u8 (val)
    return (setmetatable(
        {},
        u8
    ))
end

function u8:Step(a2, a3) -- Line: 32; upvalues: u10 (val); types: self: table, a2: number, a3: userdata
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local v12 = self.lastCFrame or a3
    self.lastCFrame = a3
    local p = a3.p
    _, _, _, v11, v1, v2, v3, v4, v5, v6, v7, v8 = a3:components()
    local u34 = CFrame.new(0, 0, 0, v11, v1, v2, v3, v4, v5, v6, v7, v8)
    local p_2 = v12.p
    _, _, _, v2, v3, v4, v5, v6, v7, v8, v9, v10 = v12:components()
    local v13 = CFrame.new(0, 0, 0, v2, v3, v4, v5, v6, v7, v8, v9, v10)
    local u66 = (p - p_2) / a2
    v1, v2 = (u34 * v13:inverse()):toAxisAngle()
    local u76 = v1 * v2 / a2

    return {
        extrapolate = function(a1) -- Line: 45; upvalues: u66 (val), p (val), u76 (val), u10 (upval), u34 (val)
            local v1 = u66 * a1 + p
            local v2 = u76 * a1
            local magnitude = v2.magnitude

            return (if not (magnitude > 1e-05) then u10 else CFrame.fromAxisAngle(v2, magnitude))
                * u34
                + v1
        end,
        posVelocity = u66,
        rotVelocity = u76,
    }
end

function u8:Reset() -- Line: 58
    self.lastCFrame = nil
end

local BaseOcclusion = require(script.Parent:WaitForChild("BaseOcclusion"))
local u28 = setmetatable(
    {},
    BaseOcclusion
)
u28.__index = u28

function u28.new() -- Line: 67; upvalues: BaseOcclusion (val), u28 (val), u8 (val)
    local v1 = BaseOcclusion.new()
    local v2 = setmetatable(v1, u28)
    v2.focusExtrapolator = u8.new()

    return v2
end

function u28.GetOcclusionMode(a1) -- Line: 73
    return Enum.DevCameraOcclusionMode.Zoom
end

function u28.Enable(a1, a2) -- Line: 77
    a1.focusExtrapolator:Reset()
end

function u28.Update(a1, a2, a3, a4, a5) -- Line: 81; upvalues: ZoomController (val)
    local v1 = (CFrame.new(a4.p, a3.p))
        * CFrame.new(0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1)
    return v1
        * CFrame.new(0, 0, (ZoomController.Update(a2, v1, (a1.focusExtrapolator:Step(a2, v1))))), a4
end

function u28.CharacterAdded(a1, a2, a3) -- Line: 93
end

function u28.CharacterRemoving(a1, a2, a3) -- Line: 96
end

function u28.OnCameraSubjectChanged(a1, a2) -- Line: 99
end

return u28