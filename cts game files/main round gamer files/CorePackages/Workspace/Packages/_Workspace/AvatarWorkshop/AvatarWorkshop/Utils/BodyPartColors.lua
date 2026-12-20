-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.BodyPartColors
-- Decompile time: 4.54 ms

local u8 = table.freeze({
    Enum.BodyPart.Head,
    Enum.BodyPart.Torso,
    Enum.BodyPart.LeftArm,
    Enum.BodyPart.RightArm,
    Enum.BodyPart.LeftLeg,
    Enum.BodyPart.RightLeg,
})

local function getColor(a1, a2) -- Line: 15; types: a1: userdata
    if a2 == Enum.BodyPart.Head then
        return a1.HeadColor
    end

    if a2 == Enum.BodyPart.Torso then
        return a1.TorsoColor
    end

    if a2 == Enum.BodyPart.LeftArm then
        return a1.LeftArmColor
    end

    if a2 == Enum.BodyPart.RightArm then
        return a1.RightArmColor
    end

    if a2 == Enum.BodyPart.LeftLeg then
        return a1.LeftLegColor
    end

    return a1.RightLegColor
end

return {
    BODY_PARTS = u8,
    getColor = getColor,
    getColors = function(a1) -- Line: 52; upvalues: u8 (val), getColor (val); types: a1: userdata
        local v1 = table.create(#u8)

        for i, j in u8 do
            table.insert(v1, (getColor(a1, j)))
        end

        return v1
    end,
    setColor = function(a1, a2, a3) -- Line: 31; upvalues: getColor (val); types: a1: userdata, a3: userdata
        if getColor(a1, a2) == a3 then
            return false
        end

        if a2 == Enum.BodyPart.Head then
            a1.HeadColor = a3
        elseif a2 == Enum.BodyPart.Torso then
            a1.TorsoColor = a3
        elseif a2 == Enum.BodyPart.LeftArm then
            a1.LeftArmColor = a3
        elseif a2 == Enum.BodyPart.RightArm then
            a1.RightArmColor = a3
        elseif a2 ~= Enum.BodyPart.LeftLeg then
            a1.RightLegColor = a3
        else
            a1.LeftLegColor = a3
        end

        return true
    end,
}