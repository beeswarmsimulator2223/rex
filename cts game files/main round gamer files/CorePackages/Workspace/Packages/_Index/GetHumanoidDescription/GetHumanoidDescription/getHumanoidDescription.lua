-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GetHumanoidDescription.GetHumanoidDescription.getHumanoidDescription
-- Decompile time: 5.53 ms

local Players = game:GetService("Players")
local u10 = game:DefineFastFlag("GetHumanoidDescriptionUpdatesV2B", false)
local Parent = (script:FindFirstAncestor("GetHumanoidDescription")).Parent
local GetFFlagGetHumanoidDescriptionUpdatesV2E = (require(Parent.SharedFlags)).GetFFlagGetHumanoidDescriptionUpdatesV2E

local function u22(a1) -- Line: 65
    local v1 = {}

    for i, v in ipairs(a1) do
        table.insert(
            v1,
            {
                AccessoryType = v.AccessoryType.Value,
                AssetId = v.AssetId,
                IsLayered = v.IsLayered,
                Order = v.Order,
                Puffiness = v.Puffiness,
            }
        )
    end

    return v1
end

local function u23(a1, a2) -- Line: 79
    local v1
    local v2 = {}

    for i, v in ipairs(a2) do
        v1 = a1[v.Name]

        if v1 then
            for i2 = 1, (math.min(8, #v1)) do
                table.insert(v2, v1[i2])
            end
        end
    end

    return v2
end

local function u24(a1) -- Line: 93
    local v1
    local v2 = {}
    local v3 = a1:GetPlayingAnimationTracks()
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        v1 = string.match(j.Animation.AnimationId, "(%d+)$")

        if v1 then
            table.insert(v2, v1)
        end

        if #v2 >= 8 then
            break
        end
    end

    return v2
end

return function(a1)
    -- Line: 108
    -- upvalues: Players (val), u22 (val), u10 (val), u23 (val), GetFFlagGetHumanoidDescriptionUpdatesV2E (val)
    -- upvalues: u24 (val)
    -- types: a1: number
    local v1
    local PlayerByUserId = Players:GetPlayerByUserId(a1)
    local u6 = {
        BackAccessory = "",
        BodyTypeScale = 0,
        ClimbAnimation = 0,
        DepthScale = 0,
        Face = 0,
        FaceAccessory = "",
        FallAnimation = 0,
        FrontAccessory = "",
        GraphicTShirt = 0,
        HairAccessory = "",
        HatAccessory = "",
        Head = 0,
        HeadColor = {0, 0, 0},
        HeadScale = 0,
        HeightScale = 0,
        IdleAnimation = 0,
        JumpAnimation = 0,
        LeftArm = 0,
        LeftArmColor = {0, 0, 0},
        LeftLeg = 0,
        LeftLegColor = {0, 0, 0},
        MoodAnimation = 0,
        NeckAccessory = "",
        Pants = 0,
        ProportionScale = 0,
        RightArm = 0,
        RightArmColor = {0, 0, 0},
        RightLeg = 0,
        RightLegColor = {0, 0, 0},
        RunAnimation = 0,
        Shirt = 0,
        ShouldersAccessory = "",
        SwimAnimation = 0,
        Torso = 0,
        TorsoColor = {0, 0, 0},
        WaistAccessory = "",
        WalkAnimation = 0,
        WidthScale = 0,
    }

    if not PlayerByUserId then
        return u6, "ERR_RA_HUMPLAYER"
    end

    local Character = PlayerByUserId.Character

    if not Character then
        return u6, "ERR_RA_CHARACTER"
    end

    local Humanoid = Character:WaitForChild("Humanoid", 1)

    if not Humanoid then
        return u6, "ERR_RA_HUMOBJ"
    end

    local success, err = pcall(function() -- Line: 167; upvalues: Humanoid (val)
        return (Humanoid:GetAppliedDescription())
    end)
    local u80 = err

    if not success then
        return u6, "ERR_RA_HUMOBJ"
    end

    if not u80 then
        return u6, "ERR_RA_HUMDESC"
    end

    local v2 = 0

    for k, v in pairs(u6) do
        if not pcall(
            function(a1) -- Line: 180; upvalues: u80 (ref), u6 (val)
                if typeof(u80[a1]) ~= "Color3" then
                    u6[a1] = u80[a1]
                else
                    u6[a1] = {u80[a1].R, u80[a1].G, u80[a1].B}
                end
            end,
            k
        ) then
            v2 = v2 + 1
        end
    end

    local v3 = u80
    local success_2, err_2 = pcall(u80.GetAccessories, v3, false)

    if not success_2 then
        v2 = v2 + 1
    else
        local success_3, err_3 = pcall(u22, err_2)

        if not success_3 then
            v2 = v2 + 1
        else
            u6.AccessoryBlob = err_3
        end
    end

    if u10 then
        v1 = u80
        local success_4, err_4 = pcall(u80.GetEmotes, v1)

        if not success_4 then
            v2 = v2 + 1
        else
            u6.Emotes = err_4
        end
    end

    v1 = u80
    local success_5, err_5 = pcall(u80.GetEquippedEmotes, v1)
    local v4 = u80
    local success_6, err_6 = pcall(u80.GetEmotes, v4)

    if not success_5 or not success_6 then
        v2 = v2 + 1
    else
        local success_7, err_7 = pcall(u23, err_6, err_5)

        if success_7 then
            u6.Emotes = err_7

            if GetFFlagGetHumanoidDescriptionUpdatesV2E() then
                local success_8, err_8 = pcall(u24, Humanoid)

                if not success_8 then
                    v2 = v2 + 1
                else
                    u6.CurrentlyPlayingAnimationIds = err_8
                end
            end
        end
    end

    u6.FieldErrorCount = v2

    return u6, "OK"
end