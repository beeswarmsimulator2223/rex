-- Script path: game:GetService("ReplicatedStorage").PlayerModule.CameraModule.ClassicCamera
-- Decompile time: 41.70 ms

Vector2.new(0, 0)

local u4 = 0
local u10 = CFrame.fromOrientation(-0.2617993877991494, 0, 0)
local Players = game:GetService("Players")
local VRService = game:GetService("VRService")
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"))
local BaseCamera = require(script.Parent:WaitForChild("BaseCamera"))
local u48 = setmetatable(
    {},
    BaseCamera
)
u48.__index = u48

function u48.new() -- Line: 22; upvalues: BaseCamera (val), u48 (val), CameraUtils (val)
    local v1 = BaseCamera.new()
    local v2 = setmetatable(v1, u48)
    v2.isFollowCamera = false
    v2.isCameraToggle = false
    v2.lastUpdate = tick()
    v2.cameraToggleSpring = CameraUtils.Spring.new(5, 0)

    return v2
end

function u48:GetCameraToggleOffset(a2)
    -- Line: 33
    -- upvalues: CameraInput (val), CameraUtils (val)
    -- types: self: table, a2: number
    if not self.isCameraToggle then
        return (Vector3.new())
    end

    local currentSubjectDistance = self.currentSubjectDistance

    if not CameraInput.getTogglePan() then
        self.cameraToggleSpring.goal = 0
    else
        self.cameraToggleSpring.goal = math.clamp(CameraUtils.map(currentSubjectDistance, 0.5, self.FIRST_PERSON_DISTANCE_THRESHOLD, 0, 1), 0, 1)
    end

    return (Vector3.new(0, self.cameraToggleSpring:step(a2) * ((math.clamp(CameraUtils.map(currentSubjectDistance, 0.5, 64, 0, 1), 0, 1)) + 1), 0))
end

function u48.SetCameraMovementMode(a1, a2) -- Line: 50; upvalues: BaseCamera (val)
    BaseCamera.SetCameraMovementMode(a1, a2)

    a1.isFollowCamera = a2 == Enum.ComputerCameraMovementMode.Follow
    a1.isCameraToggle = a2 == Enum.ComputerCameraMovementMode.CameraToggle
end

function u48.Update(a1)
    -- Line: 57
    -- upvalues: u10 (val), Players (val), CameraInput (val), u4 (ref), CameraUtils (val), VRService (val)
    local CFrame_2, CameraHeight, CameraSubject, CameraToSubjectDistance, CameraToggleOffset, CurrentCamera, Focus,
        Humanoid, HumanoidRootPart, LocalPlayer, MouseLockOffset, SubjectPosition, VREnabled, lookVector,
        lookVector_2, lookVector_3, magnitude, p, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    local dispatch = 0

    while true do
        if dispatch < 44 then
            if dispatch < 22 then
                if dispatch < 11 then
                    if dispatch < 5 then
                        if dispatch < 2 then
                            if dispatch < 1 then
                                v1 = tick()
                                v9 = v1 - a1.lastUpdate
                                CurrentCamera = workspace.CurrentCamera
                                CFrame_2 = CurrentCamera.CFrame
                                Focus = CurrentCamera.Focus
                                lookVector = nil
                                dispatch = if not a1.resetCameraAngle then 5 else 1
                            else
                                HumanoidRootPart = a1:GetHumanoidRootPart()
                                dispatch = if not HumanoidRootPart then 3 else 2
                            end
                        elseif dispatch < 3 then
                            lookVector = (HumanoidRootPart.CFrame * u10).lookVector
                            dispatch = 4
                        elseif dispatch < 4 then
                            lookVector = u10.lookVector
                            dispatch = 4
                        else
                            a1.resetCameraAngle = false
                            dispatch = 5
                        end
                    elseif dispatch < 8 then
                        if dispatch < 6 then
                            LocalPlayer = Players.LocalPlayer
                            Humanoid = a1:GetHumanoid()
                            CameraSubject = CurrentCamera.CameraSubject
                            v2 = CameraSubject
                            dispatch = if not v2 then 7 else 6
                        elseif dispatch < 7 then
                            v2 = CameraSubject:IsA("VehicleSeat")
                            dispatch = 7
                        else
                            v3 = CameraSubject
                            dispatch = if not v3 then 9 else 8
                        end
                    elseif dispatch < 9 then
                        v3 = CameraSubject:IsA("SkateboardPlatform")
                        dispatch = 9
                    elseif dispatch < 10 then
                        v4 = Humanoid
                        dispatch = if not v4 then 13 else 10
                    else
                        dispatch = if (Humanoid:GetState()) == Enum.HumanoidStateType.Climbing then
                            12
                        else
                            11
                    end
                elseif dispatch < 16 then
                    if dispatch < 13 then
                        v4 = not (dispatch < 12)
                        dispatch = 13
                    elseif dispatch < 14 then
                        dispatch = if a1.lastUpdate == nil then 15 else 14
                    elseif dispatch < 15 then
                        dispatch = if not (v9 > 1) then 16 else 15
                    else
                        a1.lastCameraTransform = nil
                        dispatch = 16
                    end
                elseif dispatch < 19 then
                    if dispatch < 17 then
                        v5 = CameraInput.getRotation()
                        a1:StepZoom()

                        CameraHeight = a1:GetCameraHeight()
                        dispatch = if CameraInput.getRotation() == Vector2.new() then 18 else 17
                    elseif dispatch < 18 then
                        u4 = 0
                        a1.lastUserPanCamera = tick()
                        dispatch = 18
                    else
                        dispatch = if v1 - a1.lastUserPanCamera < 2 then 20 else 19
                    end
                elseif dispatch < 20 then
                    v6 = false
                    dispatch = 21
                elseif dispatch < 21 then
                    v6 = true
                    dispatch = 21
                else
                    SubjectPosition = a1:GetSubjectPosition()
                    dispatch = if not SubjectPosition then 87 else 22
                end
            elseif dispatch < 33 then
                if dispatch < 27 then
                    if dispatch < 24 then
                        dispatch = if dispatch < 23 then
                            if not LocalPlayer then 87 else 23
                        else
                            if not CurrentCamera then 87 else 24
                    elseif dispatch < 25 then
                        CameraToSubjectDistance = a1:GetCameraToSubjectDistance()
                        dispatch = if not (CameraToSubjectDistance < 0.5) then 26 else 25
                    elseif dispatch < 26 then
                        CameraToSubjectDistance = 0.5
                        dispatch = 26
                    else
                        dispatch = if not a1:GetIsMouseLocked() then 30 else 27
                    end
                elseif dispatch < 30 then
                    if dispatch < 28 then
                        dispatch = if a1:IsInFirstPerson() then 30 else 28
                    elseif dispatch < 29 then
                        v7 = a1:CalculateNewLookCFrameFromArg(lookVector, v5)
                        MouseLockOffset = a1:GetMouseLockOffset()
                        v10 = MouseLockOffset.X * v7.rightVector
                            + MouseLockOffset.Y * v7.upVector
                            + MouseLockOffset.Z * v7.lookVector
                        dispatch = if not CameraUtils.IsFiniteVector3(v10) then 66 else 29
                    else
                        SubjectPosition = SubjectPosition + v10
                        dispatch = 66
                    end
                elseif dispatch < 31 then
                    dispatch = if CameraInput.getRotation() ~= Vector2.new() then 32 else 31
                else
                    v7 = not (dispatch < 32)
                    dispatch = 33
                end
            elseif not (dispatch < 38) then
                dispatch = if dispatch < 41 then
                    if dispatch < 39 then
                        if not v4 then 58 else 39
                    else
                        if dispatch < 40 then
                            if not a1.lastUpdate then 58 else 40
                        else
                            if not Humanoid then 58 else 41
                else
                    if dispatch < 42 then
                        if not Humanoid.Torso then 58 else 42
                    else
                        if dispatch < 43 then
                            if not v8 then 50 else 43
                        else
                            if not a1.lastSubjectCFrame then 66 else 44
            elseif dispatch < 35 then
                dispatch = if dispatch < 34 then
                    if v7 then 66 else 34
                else
                    if not a1.lastCameraTransform then 66 else 35
            elseif dispatch < 36 then
                v8 = a1:IsInFirstPerson()
                dispatch = if v2 then 39 else 36
            else
                dispatch = if dispatch < 37 then
                    if v3 then 39 else 37
                else
                    if not a1.isFollowCamera then 58 else 38
            end
        elseif dispatch < 66 then
            if dispatch < 55 then
                if dispatch < 49 then
                    if dispatch < 46 then
                        dispatch = if dispatch < 45 then
                            if v2 then 46 else 45
                        else
                            if not v3 then 66 else 46
                    elseif dispatch < 47 then
                        dispatch = if not CameraSubject:IsA("BasePart") then 66 else 47
                    elseif dispatch < 48 then
                        v10 = -CameraUtils.GetAngleBetweenXZVectors(a1.lastSubjectCFrame.lookVector, CameraSubject.CFrame.lookVector)
                        dispatch = if not CameraUtils.IsFinite(v10) then 49 else 48
                    else
                        v5 = v5 + Vector2.new(v10, 0)
                        dispatch = 49
                    end
                elseif dispatch < 52 then
                    if dispatch < 50 then
                        u4 = 0
                        dispatch = 66
                    elseif dispatch < 51 then
                        dispatch = if v6 then 66 else 51
                    else
                        lookVector_2 = Humanoid.Torso.CFrame.lookVector
                        u4 = math.clamp(u4 + 3.839724354387525 * v9, 0, 4.363323129985824)
                        v11 = math.clamp(u4 * v9, 0, 1)
                        dispatch = if not a1:IsInFirstPerson() then 55 else 52
                    end
                elseif dispatch < 53 then
                    dispatch = if not a1.isFollowCamera then 54 else 53
                elseif dispatch < 54 then
                    dispatch = if a1.isClimbing then 55 else 54
                else
                    v11 = 1
                    dispatch = 55
                end
            elseif dispatch < 60 then
                if dispatch < 57 then
                    if dispatch < 56 then
                        v12 = CameraUtils.GetAngleBetweenXZVectors(lookVector_2, a1:GetCameraLookVector())
                        dispatch = if not CameraUtils.IsFinite(v12) then 66 else 56
                    else
                        dispatch = if not (0.0001 < (math.abs(v12))) then 66 else 57
                    end
                elseif dispatch < 58 then
                    v5 = v5 + Vector2.new(v12 * v11, 0)
                    dispatch = 66
                else
                    dispatch = if dispatch < 59 then
                        if not a1.isFollowCamera then 66 else 59
                    else
                        if v8 then 66 else 60
                end
            elseif dispatch < 63 then
                if dispatch < 61 then
                    dispatch = if v6 then 66 else 61
                elseif dispatch < 62 then
                    dispatch = if VRService.VREnabled then 66 else 62
                else
                    v11 = CameraUtils.GetAngleBetweenXZVectors(-(a1.lastCameraTransform.p - SubjectPosition), a1:GetCameraLookVector())
                    dispatch = if not CameraUtils.IsFinite(v11) then 66 else 63
                end
            elseif dispatch < 64 then
                dispatch = if not (0.0001 < (math.abs(v11))) then 66 else 64
            elseif dispatch < 65 then
                v12 = math.abs(v11)
                dispatch = if not (0.4 * v9 < v12) then 66 else 65
            else
                v5 = v5 + Vector2.new(v11, 0)
                dispatch = 66
            end
        elseif dispatch < 77 then
            if dispatch < 71 then
                if dispatch < 68 then
                    if dispatch < 67 then
                        dispatch = if a1.isFollowCamera then 78 else 67
                    else
                        VREnabled = VRService.VREnabled
                        dispatch = if not VREnabled then 69 else 68
                    end
                elseif dispatch < 69 then
                    v14 = a1:GetVRFocus(SubjectPosition, v9)
                    dispatch = 70
                elseif dispatch < 70 then
                    v14 = CFrame.new(SubjectPosition)
                    dispatch = 70
                else
                    p = v14.p
                    dispatch = if not VREnabled then 77 else 71
                end
            elseif dispatch < 74 then
                if dispatch < 72 then
                    dispatch = if a1:IsInFirstPerson() then 77 else 72
                elseif dispatch < 73 then
                    magnitude = (SubjectPosition - CurrentCamera.CFrame.p).magnitude
                    v12 = v5
                    dispatch = if CameraToSubjectDistance < magnitude then 74 else 73
                else
                    dispatch = if v12.x == 0 then 82 else 74
                end
            elseif dispatch < 75 then
                v13 = math.min(magnitude, CameraToSubjectDistance)
                v10 = a1:CalculateNewLookVectorFromArg(nil, v5) * v13
                v13 = p - v10
                lookVector_3 = CurrentCamera.CFrame.lookVector
                dispatch = if v12.x == 0 then 76 else 75
            elseif dispatch < 76 then
                lookVector_3 = v10
                dispatch = 76
            else
                CFrame_2 = (CFrame.new(v13, (Vector3.new(v13.x + lookVector_3.x, v13.y, v13.z + lookVector_3.z))))
                    + Vector3.new(0, CameraHeight, 0)
                dispatch = 82
            end
        elseif dispatch < 82 then
            if dispatch < 79 then
                if dispatch < 78 then
                    CFrame_2 = CFrame.new(p - CameraToSubjectDistance * (a1:CalculateNewLookVectorFromArg(lookVector, v5)), p)
                    dispatch = 82
                else
                    v7 = a1:CalculateNewLookVectorFromArg(lookVector, v5)
                    dispatch = if not VRService.VREnabled then 80 else 79
                end
            elseif dispatch < 80 then
                v14 = a1:GetVRFocus(SubjectPosition, v9)
                dispatch = 81
            elseif dispatch < 81 then
                v14 = CFrame.new(SubjectPosition)
                dispatch = 81
            else
                CFrame_2 = (CFrame.new(v14.p - CameraToSubjectDistance * v7, v14.p))
                    + Vector3.new(0, CameraHeight, 0)
                dispatch = 82
            end
        elseif dispatch < 85 then
            if dispatch < 83 then
                CameraToggleOffset = a1:GetCameraToggleOffset(v9)
                Focus = v14 + CameraToggleOffset
                CFrame_2 = CFrame_2 + CameraToggleOffset
                a1.lastCameraTransform = CFrame_2
                a1.lastCameraFocus = Focus
                dispatch = if v2 then 84 else 83
            else
                dispatch = if dispatch < 84 then
                    if not v3 then 86 else 84
                else
                    if not CameraSubject:IsA("BasePart") then 86 else 85
            end
        else
            if dispatch < 86 then
                a1.lastSubjectCFrame = CameraSubject.CFrame
            else
                if not (dispatch < 87) then
                    a1.lastUpdate = v1
                    return CFrame_2, Focus
                end

                a1.lastSubjectCFrame = nil
            end

            dispatch = 87
        end
    end
end

function u48.EnterFirstPerson(a1) -- Line: 223
    a1.inFirstPerson = true
    a1:UpdateMouseBehavior()
end

function u48.LeaveFirstPerson(a1) -- Line: 228
    a1.inFirstPerson = false
    a1:UpdateMouseBehavior()
end

return u48