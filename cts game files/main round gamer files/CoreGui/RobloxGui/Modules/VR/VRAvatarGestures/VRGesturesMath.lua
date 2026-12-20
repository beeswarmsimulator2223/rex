-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.VRAvatarGestures.VRGesturesMath
-- Decompile time: 1.03 ms

local u0 = {
    FIRST_PERSON_THRESHOLD_DISTANCE = 5,
    HEAD_OFFSET_FORWARD_RATIO = 0.125,
    HEAD_OFFSET_HEIGHT_RATIO = 0.25,
}

function u0.isVRFirstPerson(a1, a2, a3, a4)
    -- Line: 14
    -- upvalues: u0 (val)
    -- types: a1: vector, a2: vector, a3: number, a4: boolean
    local FIRST_PERSON_THRESHOLD_DISTANCE = u0.FIRST_PERSON_THRESHOLD_DISTANCE

    if a4 then
        FIRST_PERSON_THRESHOLD_DISTANCE = u0.FIRST_PERSON_THRESHOLD_DISTANCE * a3
    end

    return (a1 - a2).Magnitude <= FIRST_PERSON_THRESHOLD_DISTANCE
end

function u0.getThirdPersonHeadTargetPosition(a1) -- Line: 28; upvalues: u0 (val); types: a1: userdata
    return (a1 * CFrame.new(0, a1.Position.Y * u0.HEAD_OFFSET_HEIGHT_RATIO, -a1.Position.Y * u0.HEAD_OFFSET_FORWARD_RATIO)).Position
end

return u0