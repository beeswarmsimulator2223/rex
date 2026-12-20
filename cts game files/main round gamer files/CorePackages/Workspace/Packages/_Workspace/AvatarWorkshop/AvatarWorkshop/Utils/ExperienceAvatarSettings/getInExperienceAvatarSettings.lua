-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.ExperienceAvatarSettings.getInExperienceAvatarSettings
-- Decompile time: 28.43 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarSettingsEngineFeatures = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.AvatarSettingsEngineFeatures)

require(AvatarWorkshop.Utils.ExperienceAvatarSettings.ExperienceAvatarSettingsTypes)

local u15 = {
    AvatarBodyRules = true,
    AvatarAnimationRules = true,
    AvatarCollisionRules = true,
    AvatarAccessoryRules = true,
    AvatarClothingRules = true,
    AvatarAbilityRules = true,
}

local function readBodyOverrides(a1) -- Line: 57; types: a1: userdata
    local v1 = {}
    v1[Enum.AvatarAssetType.Head] = a1.HeadOverride
    v1[Enum.AvatarAssetType.Torso] = a1.TorsoOverride
    v1[Enum.AvatarAssetType.LeftArm] = a1.LeftArmOverride
    v1[Enum.AvatarAssetType.RightArm] = a1.RightArmOverride
    v1[Enum.AvatarAssetType.LeftLeg] = a1.LeftLegOverride
    v1[Enum.AvatarAssetType.RightLeg] = a1.RightLegOverride

    return v1
end

local function readAccessoryOverrides(a1) -- Line: 68; types: a1: userdata
    local v1 = {}
    v1[Enum.AvatarAssetType.Hat] = a1.HeadAccessoryOverride
    v1[Enum.AvatarAssetType.HairAccessory] = a1.HairAccessoryOverride
    v1[Enum.AvatarAssetType.FaceAccessory] = a1.FaceAccessoryOverride
    v1[Enum.AvatarAssetType.NeckAccessory] = a1.NeckAccessoryOverride
    v1[Enum.AvatarAssetType.ShoulderAccessory] = a1.ShoulderAccessoryOverride
    v1[Enum.AvatarAssetType.FrontAccessory] = a1.FrontAccessoryOverride
    v1[Enum.AvatarAssetType.BackAccessory] = a1.BackAccessoryOverride
    v1[Enum.AvatarAssetType.WaistAccessory] = a1.WaistAccessoryOverride

    return v1
end

local function readClothingOverrides(a1) -- Line: 81; types: a1: userdata
    local v1 = {}
    v1[Enum.AvatarAssetType.TShirtAccessory] = a1.TShirtAccessoryOverride
    v1[Enum.AvatarAssetType.ShirtAccessory] = a1.ShirtAccessoryOverride
    v1[Enum.AvatarAssetType.JacketAccessory] = a1.JacketAccessoryOverride
    v1[Enum.AvatarAssetType.SweaterAccessory] = a1.SweaterAccessoryOverride
    v1[Enum.AvatarAssetType.PantsAccessory] = a1.PantsAccessoryOverride
    v1[Enum.AvatarAssetType.ShortsAccessory] = a1.ShortsAccessoryOverride
    v1[Enum.AvatarAssetType.DressSkirtAccessory] = a1.DressSkirtAccessoryOverride

    return v1
end

local function readRenamedClothingOverrides(a1) -- Line: 94; types: a1: userdata
    local v1 = {}
    v1[Enum.AvatarAssetType.LeftShoeAccessory] = a1.LeftShoeAccessoryOverride
    v1[Enum.AvatarAssetType.RightShoeAccessory] = a1.RightShoeAccessoryOverride
    v1[Enum.AvatarAssetType.Shirt] = a1.ClassicShirtOverride
    v1[Enum.AvatarAssetType.TShirt] = a1.ClassicTShirtOverride
    v1[Enum.AvatarAssetType.Pants] = a1.ClassicPantsOverride

    return v1
end

local u20 = {}
local v1 = {
    className = "AvatarBodyRules",
    modeProperty = "AppearanceMode",
    slots = {
        {property = "CustomHead", assetType = Enum.AvatarAssetType.Head},
        {property = "CustomTorso", assetType = Enum.AvatarAssetType.Torso},
        {property = "CustomLeftArm", assetType = Enum.AvatarAssetType.LeftArm},
        {property = "CustomRightArm", assetType = Enum.AvatarAssetType.RightArm},
        {property = "CustomLeftLeg", assetType = Enum.AvatarAssetType.LeftLeg},
        {property = "CustomRightLeg", assetType = Enum.AvatarAssetType.RightLeg},
    },
}
local v2 = {
    className = "AvatarAccessoryRules",
    modeProperty = "CustomAccessoryMode",
    slots = {
        {property = "CustomHeadAccessory", assetType = Enum.AvatarAssetType.Hat},
        {property = "CustomHairAccessory", assetType = Enum.AvatarAssetType.HairAccessory},
        {property = "CustomFaceAccessory", assetType = Enum.AvatarAssetType.FaceAccessory},
        {property = "CustomNeckAccessory", assetType = Enum.AvatarAssetType.NeckAccessory},
        {
            property = "CustomShoulderAccessory",
            assetType = Enum.AvatarAssetType.ShoulderAccessory,
        },
        {property = "CustomFrontAccessory", assetType = Enum.AvatarAssetType.FrontAccessory},
        {property = "CustomBackAccessory", assetType = Enum.AvatarAssetType.BackAccessory},
        {property = "CustomWaistAccessory", assetType = Enum.AvatarAssetType.WaistAccessory},
    },
}
local v3 = {
    className = "AvatarClothingRules",
    modeProperty = "CustomClothingMode",
    slots = {
        {
            property = "CustomTShirtAccessory",
            assetType = Enum.AvatarAssetType.TShirtAccessory,
        },
        {property = "CustomShirtAccessory", assetType = Enum.AvatarAssetType.ShirtAccessory},
        {property = "CustomPantsAccessory", assetType = Enum.AvatarAssetType.PantsAccessory},
        {
            property = "CustomShortsAccessory",
            assetType = Enum.AvatarAssetType.ShortsAccessory,
        },
        {
            property = "CustomDressSkirtAccessory",
            assetType = Enum.AvatarAssetType.DressSkirtAccessory,
        },
        {
            property = "CustomJacketAccessory",
            assetType = Enum.AvatarAssetType.JacketAccessory,
        },
        {
            property = "CustomSweaterAccessory",
            assetType = Enum.AvatarAssetType.SweaterAccessory,
        },
        {
            property = "CustomLeftShoesAccessory",
            assetType = Enum.AvatarAssetType.LeftShoeAccessory,
        },
        {
            property = "CustomRightShoesAccessory",
            assetType = Enum.AvatarAssetType.RightShoeAccessory,
        },
        {property = "CustomClassicShirtsAccessory", assetType = Enum.AvatarAssetType.Shirt},
        {
            property = "CustomClassicTShirtsAccessory",
            assetType = Enum.AvatarAssetType.TShirt,
        },
        {property = "CustomClassicPantsAccessory", assetType = Enum.AvatarAssetType.Pants},
    },
}
u20[1] = v1
u20[2] = v2
u20[3] = v3

local function asAvatarRules(a1) -- Line: 156; types: a1: userdata?
    if a1 and a1:IsA("AvatarRules") then
        return a1
    end

    return nil
end

local function isWellFormed(a1) -- Line: 160; upvalues: u15 (val); types: a1: userdata
    local ClassName
    local v1 = {}

    for i, j in a1:GetChildren() do
        ClassName = j.ClassName

        if u15[ClassName] and not v1[ClassName] and not (#j:GetChildren() > 0) then
            v1[ClassName] = true
            continue
        end

        return false
    end

    return true
end

local function tryRead(a1) -- Line: 173; types: a1: function
    local success, err = pcall(a1)

    if success then
        return err
    end

    return nil
end

local function readScaleLimits(a1) -- Line: 178; types: a1: userdata
    if a1.BuildMode ~= Enum.AvatarSettingsBuildMode.CustomBuild then
        return nil
    end

    return {
        height = a1.CustomBuildHeight,
        width = a1.CustomBuildWidth,
        head = a1.CustomBuildHead,
        bodyType = a1.CustomBuildBodyType,
        proportion = a1.CustomBuildProportions,
    }
end

return function(a1, a2)
    -- Line: 193
    -- upvalues: AvatarSettingsEngineFeatures (val), isWellFormed (val), readBodyOverrides (val)
    -- upvalues: readAccessoryOverrides (val), readClothingOverrides (val), readRenamedClothingOverrides (val)
    -- upvalues: u20 (val)
    -- types: a1: table?, a2: table?
    local v1, v2

    local function getAvatarSettings() -- Line: 198; upvalues: a1 (val)
        return a1 or game:GetService("AvatarSettings")
    end

    local function getStarterPlayer() -- Line: 202; upvalues: a2 (val)
        return a2 or game:GetService("StarterPlayer")
    end

    local success, err = pcall(function() -- Line: 206; upvalues: a1 (val)
        local DefaultAvatarRules = (a1 or game:GetService("AvatarSettings")):FindFirstChild("DefaultAvatarRules")

        if DefaultAvatarRules and DefaultAvatarRules:IsA("AvatarRules") then
            return DefaultAvatarRules
        end

        return nil
    end)
    local u482 = if not success then nil else err
    local success_2, err_2 = pcall(function()
        -- Line: 209
        -- upvalues: AvatarSettingsEngineFeatures (upval), a2 (val), isWellFormed (upval)
        if not AvatarSettingsEngineFeatures.isPlaceAvatarRulesSupported() then
            return nil
        end

        local PlaceAvatarRules = (a2 or game:GetService("StarterPlayer")).PlaceAvatarRules
        local v1 = if not PlaceAvatarRules then
            nil
        else
            if not PlaceAvatarRules:IsA("AvatarRules") then nil else PlaceAvatarRules

        if v1 and isWellFormed(v1) then
            return v1
        end

        return nil
    end)
    local u484 = if not success_2 then nil else err_2

    local function resolveSubRules(a1) -- Line: 217; upvalues: u484 (val), u482 (val); types: a1: string
        local success, err = pcall(function() -- Line: 218; upvalues: u484 (upval), a1 (val)
            return u484 and u484:FindFirstChildWhichIsA(a1)
        end)
        local v1 = if not success then nil else err

        if not v1 then
            local success_2, err_2 = pcall(function() -- Line: 220; upvalues: u482 (upval), a1 (val)
                return u482 and u482:FindFirstChildWhichIsA(a1)
            end)

            if success_2 then
                return err_2
            end

            v1 = nil
        end

        return v1
    end

    local success_3, err_3 = pcall(function() -- Line: 225; upvalues: AvatarSettingsEngineFeatures (upval), a1 (val)
        if AvatarSettingsEngineFeatures.isOverridesSchemaSupported() then
            return (a1 or game:GetService("AvatarSettings")).RulesSchemaVersion
        end

        return nil
    end)
    local v3 = if not success_3 then nil else err_3
    local u36 = false

    if v3 ~= nil then
        u36 = v3 >= 3
    end

    local u37 = "AvatarBodyRules"
    local success_4, err_4 = pcall(function() -- Line: 218; upvalues: u484 (val), u37 (val)
        return u484 and u484:FindFirstChildWhichIsA(u37)
    end)
    local u486 = if not success_4 then nil else err_4

    if not u486 then
        local u48 = "AvatarBodyRules"
        local success_5, err_5 = pcall(function() -- Line: 220; upvalues: u482 (val), u48 (val)
            return u482 and u482:FindFirstChildWhichIsA(u48)
        end)
        u486 = if not success_5 then nil else err_5
    end

    local u59 = "AvatarAnimationRules"
    local success_6, err_6 = pcall(function() -- Line: 218; upvalues: u484 (val), u59 (val)
        return u484 and u484:FindFirstChildWhichIsA(u59)
    end)
    local u488 = if not success_6 then nil else err_6

    if not u488 then
        local u70 = "AvatarAnimationRules"
        local success_7, err_7 = pcall(function() -- Line: 220; upvalues: u482 (val), u70 (val)
            return u482 and u482:FindFirstChildWhichIsA(u70)
        end)
        u488 = if not success_7 then nil else err_7
    end

    local success_8, err_8 = pcall(function() -- Line: 236; upvalues: u36 (val), u486 (val), u482 (val)
        if u36 then
            if u486 then
                return u486.AvatarType
            end

            return nil
        end

        if u482 then
            return u482.AvatarType
        end

        return nil
    end)
    local u492 = {}

    local function addOverrides(a1) -- Line: 245; upvalues: u492 (val); types: a1: table?
        if not a1 then
            return
        end

        for i, j in a1 do
            if j >= 0 then
                u492[i] = j
            end
        end
    end

    if not u36 then
        local err_20, err_21, err_22, err_23, success_20, success_21, success_22, success_23, v4, v5, v6, v7, v8
        v1 = nil
        v2 = nil

        for i, j in u20, v1, v2 do
            local className = j.className
            success_20, err_20 = pcall(function() -- Line: 218; upvalues: u484 (val), className (val)
                return u484 and u484:FindFirstChildWhichIsA(className)
            end)

            if not success_20 then
                u500 = nil
            else
                local u500 = err_20
            end

            if not u500 then
                success_21, err_21 = pcall(function() -- Line: 220; upvalues: u482 (val), className (val)
                    return u482 and u482:FindFirstChildWhichIsA(className)
                end)
                u500 = if not success_21 then nil else err_21
            end

            success_22, err_22 = pcall(function() -- Line: 280; upvalues: u500 (val), j (val)
                if u500 then
                    return u500[j.modeProperty]
                end

                return nil
            end)
            v4 = if not success_22 then nil else err_22

            if u500 and v4 and v4.Name ~= "PlayerChoice" then
                v5 = nil
                v6 = nil

                for k, n in j.slots, v5, v6 do
                    success_23, err_23 = pcall(function() -- Line: 285; upvalues: u500 (val), n (val)
                        if u500[n.property .. "Enabled"] == true then
                            return u500[n.property .. "Id"]
                        end

                        return nil
                    end)
                    v7 = if not success_23 then nil else err_23

                    if v7 then
                        v8 = {[n.assetType] = v7}

                        if v8 then
                            for m, i5 in v8 do
                                if i5 >= 0 then
                                    u492[m] = i5
                                end
                            end
                        end
                    end
                end
            end
        end
    else
        local u99 = "AvatarAccessoryRules"
        local success_9, err_9 = pcall(function() -- Line: 218; upvalues: u484 (val), u99 (val)
            return u484 and u484:FindFirstChildWhichIsA(u99)
        end)
        local u120 = if not success_9 then nil else err_9

        if not u120 then
            local u111 = "AvatarAccessoryRules"
            local success_10, err_10 = pcall(function() -- Line: 220; upvalues: u482 (val), u111 (val)
                return u482 and u482:FindFirstChildWhichIsA(u111)
            end)
            u120 = if not success_10 then nil else err_10
        end

        local u121 = "AvatarClothingRules"
        local success_11, err_11 = pcall(function() -- Line: 218; upvalues: u484 (val), u121 (val)
            return u484 and u484:FindFirstChildWhichIsA(u121)
        end)
        local u141 = if not success_11 then nil else err_11

        if not u141 then
            local u132 = "AvatarClothingRules"
            local success_12, err_12 = pcall(function() -- Line: 220; upvalues: u482 (val), u132 (val)
                return u482 and u482:FindFirstChildWhichIsA(u132)
            end)
            u141 = if not success_12 then nil else err_12
        end

        local success_13, err_13 = pcall(function() -- Line: 260; upvalues: u486 (val), readBodyOverrides (upval)
            if u486 then
                return (readBodyOverrides(u486))
            end

            return nil
        end)
        v2 = if not success_13 then nil else err_13

        if v2 then
            for i6, i7 in v2 do
                if i7 >= 0 then
                    u492[i6] = i7
                end
            end
        end

        local success_14, err_14 = pcall(function() -- Line: 263; upvalues: u120 (val), readAccessoryOverrides (upval)
            if u120 then
                return (readAccessoryOverrides(u120))
            end

            return nil
        end)
        v2 = if not success_14 then nil else err_14

        if v2 then
            for i8, i9 in v2 do
                if i9 >= 0 then
                    u492[i8] = i9
                end
            end
        end

        local success_15, err_15 = pcall(function() -- Line: 266; upvalues: u141 (val), readClothingOverrides (upval)
            if u141 then
                return (readClothingOverrides(u141))
            end

            return nil
        end)
        v2 = if not success_15 then nil else err_15

        if v2 then
            for i10, i11 in v2 do
                if i11 >= 0 then
                    u492[i10] = i11
                end
            end
        end

        local success_16, err_16 = pcall(function()
            -- Line: 269
            -- upvalues: u141 (val), AvatarSettingsEngineFeatures (upval), readRenamedClothingOverrides (upval)
            if u141 and AvatarSettingsEngineFeatures.isClothingOverrideRenamesSupported() then
                return (readRenamedClothingOverrides(u141))
            end

            return nil
        end)
        v2 = if not success_16 then nil else err_16

        if v2 then
            for i12, i13 in v2 do
                if i13 >= 0 then
                    u492[i12] = i13
                end
            end
        end
    end

    local v9 = {}
    v1 = if not success_8 then nil else err_8

    if not v1 then
        local success_17, err_17 = pcall(function() -- Line: 299; upvalues: a2 (val)
            return (a2 or game:GetService("StarterPlayer")).GameSettingsAvatar
        end)
        v1 = if not success_17 then nil else err_17
    end

    v9.avatarType = v1
    v9.assetOverrides = u492
    local success_18, err_18 = pcall(function() -- Line: 303; upvalues: u486 (val)
        if not u486 or u486.BuildMode ~= Enum.AvatarSettingsBuildMode.CustomBuild then
            return nil
        end

        return {
            height = u486.CustomBuildHeight,
            width = u486.CustomBuildWidth,
            head = u486.CustomBuildHead,
            bodyType = u486.CustomBuildBodyType,
            proportion = u486.CustomBuildProportions,
        }
    end)
    v9.scaleLimits = if not success_18 then nil else err_18
    local success_19, err_19 = pcall(function() -- Line: 306; upvalues: u488 (val)
        if u488 then
            return u488.AnimationPacksMode
        end

        return nil
    end)
    v9.animationPacksMode = if not success_19 then nil else err_19

    return v9
end