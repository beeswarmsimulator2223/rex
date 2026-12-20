-- Script path: game:GetService("CorePackages").Packages._Index.Thumbnailing.Thumbnailing.CameraUtility
-- Decompile time: 4.32 ms

local u0 = {}
local CFrameUtility = require(script.Parent.CFrameUtility)
local VectorUtility = require(script.Parent.VectorUtility)
local CharacterUtility = require(script.Parent.CharacterUtility)
u0.DefaultHeadMarginScale = 1.1
u0.DefaultBodyMarginScale = 1.1
u0.DefaultBodyPartMarginScale = 1.2
u0.XRotForFullBody = 15
u0.XRotForCloseup = 0
u0.DistanceScaleForFullBody = 1
local u26 = CFrame.fromEulerAnglesYXZ(-0.3490658503988659, 0.3490658503988659, 0)
local u31 = CFrame.fromEulerAnglesYXZ(-0.3490658503988659, -0.3490658503988659, 0)
local u36 = CFrame.Angles(0.4363323129985824, 0.4363323129985824, 0)
local u41 = CFrame.Angles(0, 1.5707963267948966, 0)
local u46 = CFrame.Angles(0, -1.5707963267948966, 0)

function u0.GetCameraCFrame(a1, a2) -- Line: 59; types: a1: userdata, a2: vector
    return CFrame.lookAt(a1 * a2, a1.Position)
end

function u0.CreateThumbnailCamera() -- Line: 71
    local Camera = Instance.new("Camera")
    Camera.Name = "ThumbnailCamera"
    Camera.CameraType = Enum.CameraType.Scriptable
    Camera.Parent = workspace:GetChildren()[1]

    return Camera
end

function u0.CalculateBaseDistanceToCamera(a1, a2, a3, a4)
    -- Line: 87
    -- types: a1: number, a2: vector, a3: vector, a4: number
    local v1 = math.max((a3.X - a2.X) / 2, (a3.Y - a2.Y) / 2)
    local v2 = math.tan(a1 / 2)

    return v1 * a4 / v2
end

function u0.SetupCamera(a1, a2)
    -- Line: 118
    -- upvalues: u0 (val), CFrameUtility (val), VectorUtility (val)
    -- types: a1: userdata, a2: table
    if a2.optFieldOfView then
        a1.FieldOfView = a2.optFieldOfView
    end

    local v1 = u0.CalculateBaseDistanceToCamera(math.rad(a2.optFieldOfViewForDistanceScale or a1.FieldOfView), a2.minExtent, a2.maxExtent, a2.extentScale)

    if a2.optCameraDistanceScale then
        v1 = v1 * a2.optCameraDistanceScale
    end

    a1.CFrame = u0.GetCameraCFrame(CFrameUtility.AdjustTargetCFrameWithExtents(a2.targetCFrame, a2.minExtent, a2.maxExtent), (VectorUtility.Vector3FromXYRotPlusDistance(a2.optCameraXRot or 0, a2.optCameraYRot or 0, v1)))
end

function u0.SetupBodyPartCamera(a1, a2, a3, a4)
    -- Line: 157
    -- upvalues: u31 (val), u26 (val), CharacterUtility (val), u0 (val)
    -- types: a1: userdata, a2: boolean, a3: table, a4: userdata
    local v1 = {}

    if #a3 > 0 then
        local v2

        for k, v in pairs(a3) do
            v2 = a1:FindFirstChild(v, true)

            if v2 then
                table.insert(v1, v2)
            end
        end
    end

    local CFrame_2 = a1:FindFirstChild("HumanoidRootPart").CFrame
    local v3 = (if not a2 then u26 else u31) * CFrame_2
    local v4, v5 = CharacterUtility.CalculateBodyPartsExtents(v3, v1)

    u0.SetupCamera(
        a4,
        {
            optFieldOfView = 30,
            targetCFrame = v3,
            minExtent = v4,
            maxExtent = v5,
            extentScale = u0.DefaultBodyPartMarginScale,
        }
    )
end

function u0.SetupHeadCamera(a1, a2)
    -- Line: 195
    -- upvalues: CFrameUtility (val), CharacterUtility (val), u0 (val)
    -- types: a1: userdata, a2: userdata
    local v1 = CFrameUtility.CalculateTargetCFrame((a1:FindFirstChild("Head")).CFrame)
    v1 = CFrame.fromEulerAnglesYXZ(0.2617993877991494, 0.5235987755982988, 0) * v1
    local v2, v3 = CharacterUtility.CalculateHeadExtents(a1, v1)

    u0.SetupCamera(
        a2,
        {
            optFieldOfView = 30,
            extentScale = 1.1,
            targetCFrame = v1,
            minExtent = v2,
            maxExtent = v3,
        }
    )
end

local function isLeftShoe(a1) -- Line: 224; types: a1: userdata
    local MeshPart = a1:FindFirstChildWhichIsA("MeshPart")

    if not MeshPart then
        return false
    end

    assert(MeshPart, "Assert handle is not nil to silence type checker")

    return MeshPart:FindFirstChild("LeftFootAttachment") ~= nil
end

local function isRightShoe(a1) -- Line: 233; types: a1: userdata
    local MeshPart = a1:FindFirstChildWhichIsA("MeshPart")

    if not MeshPart then
        return false
    end

    assert(MeshPart, "Assert handle is not nil to silence type checker")

    return MeshPart:FindFirstChild("RightFootAttachment") ~= nil
end

local function getAccessoryAngle(a1) -- Line: 242; upvalues: u41 (val), u46 (val), u36 (val); types: a1: userdata
    local v1
    local MeshPart = a1:FindFirstChildWhichIsA("MeshPart")

    if MeshPart then
        assert(MeshPart, "Assert handle is not nil to silence type checker")

        v1 = MeshPart:FindFirstChild("LeftFootAttachment") ~= nil
    else
        v1 = false
    end

    if v1 then
        return u41
    end

    local MeshPart_2 = a1:FindFirstChildWhichIsA("MeshPart")

    if MeshPart_2 then
        assert(MeshPart_2, "Assert handle is not nil to silence type checker")

        v1 = MeshPart_2:FindFirstChild("RightFootAttachment") ~= nil
    else
        v1 = false
    end

    if v1 then
        return u46
    end

    return u36
end

function u0.SetupAccessoryCamera(a1, a2)
    -- Line: 251
    -- upvalues: u41 (val), u46 (val), u36 (val), CharacterUtility (val), u0 (val)
    -- types: a1: userdata, a2: userdata
    local v1, v2, v3
    local Children = a1:GetChildren()

    assert(#Children == 1, "Assert SetupMeshPartAccessoryCamera accessoryModel only has accessory as a child.")

    local v4 = Children[1]
    local Handle = v4:FindFirstChild("Handle")

    assert(Handle, "Assert Accessory has handle for camera setup.")

    Handle.CFrame = CFrame.new()
    local CFrame_2 = Handle.CFrame
    local MeshPart = v4:FindFirstChildWhichIsA("MeshPart")

    if MeshPart then
        assert(MeshPart, "Assert handle is not nil to silence type checker")

        v3 = MeshPart:FindFirstChild("LeftFootAttachment") ~= nil
    else
        v3 = false
    end

    if not v3 then
        local MeshPart_2 = v4:FindFirstChildWhichIsA("MeshPart")

        if MeshPart_2 then
            assert(MeshPart_2, "Assert handle is not nil to silence type checker")

            v3 = MeshPart_2:FindFirstChild("RightFootAttachment") ~= nil
        else
            v3 = false
        end

        v2 = if not v3 then u36 else u46
    else
        v2 = u41
    end

    local v5 = CFrame_2 * v2
    v1, v2 = CharacterUtility.CalculateModelExtents(a1, v5)

    u0.SetupCamera(
        a2,
        {
            optFieldOfView = 20,
            extentScale = 1.1,
            targetCFrame = v5,
            minExtent = v1,
            maxExtent = v2,
        }
    )
end

return u0