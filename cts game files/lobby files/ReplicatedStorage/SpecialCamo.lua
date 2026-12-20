-- Script path: game:GetService("ReplicatedStorage").SpecialCamo
-- Decompile time: 4.19 ms

local CollectionService = game:GetService("CollectionService")
local u5 = {TAG = "SpecialCamo", ATTRIBUTE = "SpecialCamo"}
local u8 = {}
u8.sigma = {kind = "solid", colour = Color3.fromRGB(0, 0, 255)}
u8.Hi = {kind = "rainbow", period = 5}

function u5.get(a1) -- Line: 13; upvalues: u8 (val)
    if typeof(a1) ~= "string" then
        return nil
    end

    return u8[a1]
end

function u5.solid(a1) -- Line: 19; upvalues: u5 (val)
    local v1 = u5.get(a1)

    if v1 and v1.kind == "solid" then
        return v1.colour
    end

    return nil
end

function u5.isAnimated(a1) -- Line: 27; upvalues: u5 (val)
    local v1 = u5.get(a1)
    local v2 = false

    if v1 ~= nil then
        v2 = v1.kind == "rainbow"
    end

    return v2
end

function u5.mark(a1, a2) -- Line: 33; upvalues: u5 (val), CollectionService (val)
    if not a1 then
        return
    end

    if not u5.get(a2) then
        a1:SetAttribute(u5.ATTRIBUTE, nil)
        CollectionService:RemoveTag(a1, u5.TAG)

        return
    end

    a1:SetAttribute(u5.ATTRIBUTE, a2)

    if CollectionService:HasTag(a1, u5.TAG) then
        return
    end

    CollectionService:AddTag(a1, u5.TAG)
end

function u5.apply(a1, a2) -- Line: 46; upvalues: u5 (val)
    if not a1 then
        return
    end

    local v1 = u5.get(a2)

    if v1 and v1.kind == "solid" then
        local colour, colour_2

        for i, v in ipairs(a1:GetDescendants()) do
            if v:IsA("BasePart") and v.MaterialVariant == a2 then
                v.Color = v1.colour

                if v:GetAttribute("OriginalColor") ~= nil then
                    colour_2 = v1.colour
                    v:SetAttribute("OriginalColor", colour_2)
                end
            end
        end

        for i2, i3 in ipairs(a1:GetDescendants()) do
            if i3:IsA("MeshPart") and not i3:GetAttribute("Health") then
                i3.Material = Enum.Material.Metal
                i3.Color = v1.colour

                if i3:GetAttribute("OriginalColor") ~= nil then
                    colour = v1.colour
                    i3:SetAttribute("OriginalColor", colour)
                end
            end
        end
    end

    u5.mark(a1, a2)
end

function u5.rainbow(a1, a2) -- Line: 73; upvalues: u5 (val)
    local v1 = u5.get(a1)

    if v1 and v1.kind == "rainbow" then
        return Color3.fromHSV(a2 % v1.period / v1.period, 1, 1)
    end

    return nil
end

return u5