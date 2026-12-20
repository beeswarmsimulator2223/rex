-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.OutfitViewport.OutfitViewportUtils
-- Decompile time: 7.16 ms

local Players = game:GetService("Players")
local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = (script:FindFirstAncestor("AvatarSwitcher")).Parent
local u16 = {}
local u22 = game:DefineFastString("AvatarSwitcherEmoteIds", "3344650532,3344585679,5911729486")
local FFlagAvatarSwitcherAccurateAvatarWarning = require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherAccurateAvatarWarning
local u32 = game:DefineFastFlag("AvatarSwitcherMakeupSupport", false)

function u16.buildOutfitModel(a1, a2)
    -- Line: 17
    -- upvalues: Players (val), AvatarEditorService (val), FFlagAvatarSwitcherAccurateAvatarWarning (val)
    -- types: a1: number
    local v1 = AvatarEditorService:ConformToAvatarRulesAsync((Players:GetHumanoidDescriptionFromOutfitIdAsync(a1)))
    local v2 = Players:CreateHumanoidModelFromDescriptionAsync(v1, a2)

    if FFlagAvatarSwitcherAccurateAvatarWarning then
        return v2, v1
    end

    return v2
end

function u16.getCameraDistance(a1, a2) -- Line: 29; types: a1: userdata, a2: number
    local BoundingBox_2
    _, BoundingBox_2 = a1:GetBoundingBox()

    return (BoundingBox_2 / 2).Magnitude / math.sin((math.rad(a2 / 2)))
end

function u16.loadIdleAnimationForAvatar(a1) -- Line: 37; types: a1: userdata
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")
    local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

    if not Animator then
        return nil
    end

    local Animate = a1:FindFirstChild("Animate")

    if not Animate then
        return nil
    end

    local idle = Animate:FindFirstChild("idle")

    if not idle then
        return nil
    end

    local Animation = idle:FindFirstChildOfClass("Animation")

    if not Animation then
        return nil
    end

    local v1 = Animator:LoadAnimation(Animation)
    v1.Looped = true

    return v1
end

function u16.loadAnimationTrackForAvatar(a1, a2) -- Line: 65; types: a1: string, a2: userdata
    local Humanoid = a2:FindFirstChildOfClass("Humanoid")
    local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

    if not Animator then
        return nil
    end

    local Animation = Instance.new("Animation")
    Animation.AnimationId = "rbxassetid://" .. a1

    return (Animator:LoadAnimation(Animation))
end

local u37 = nil

function u16.playRandomEmote(a1) -- Line: 80; upvalues: u22 (val), u37 (ref), u16 (val); types: a1: userdata
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")
    local v1 = Humanoid and Humanoid.RigType == Enum.HumanoidRigType.R15
    local u35 = nil
    local success, err = pcall(function() -- Line: 85; upvalues: u22 (upval)
        return string.split(u22)
    end)

    if v1 and success and #err > 0 then
        local v2

        repeat
            v2 = err[math.random(#err)]
        until v2 ~= u37 or #err == 1

        u35 = u16.loadAnimationTrackForAvatar(v2, a1)
        u37 = v2
    end

    task.spawn(function() -- Line: 100; upvalues: u35 (ref), a1 (val), u16 (upval)
        if u35 then
            u35.Looped = false
            u35:Play()
            u35.Stopped:Wait()
        end

        if a1.Parent == nil then
            return
        end

        local v1 = u16.loadIdleAnimationForAvatar(a1)

        if v1 then
            v1.Looped = true
            v1:Play()
        end
    end)
end

function u16.hasMissingAccessoriesInHumanoid(a1, a2) -- Line: 124; types: a1: userdata, a2: userdata
    local Accessories = a2:GetAccessories(true)
    local Accessories_2 = a1:GetAccessories()
    local v1 = #Accessories

    return #Accessories_2 < v1
end

local function getAssetIdsInHumanoidDescription(a1) -- Line: 136; upvalues: u32 (val); types: a1: userdata
    local v1 = {}

    for i, j in a1:GetAccessories(true) do
        v1[j.AssetId] = true
    end

    v1[a1.Face] = true
    v1[a1.Head] = true
    v1[a1.Torso] = true
    v1[a1.LeftArm] = true
    v1[a1.RightArm] = true
    v1[a1.LeftLeg] = true
    v1[a1.RightLeg] = true
    v1[a1.GraphicTShirt] = true
    v1[a1.Pants] = true
    v1[a1.Shirt] = true
    v1[a1.ClimbAnimation] = true
    v1[a1.FallAnimation] = true
    v1[a1.IdleAnimation] = true
    v1[a1.JumpAnimation] = true
    v1[a1.MoodAnimation] = true
    v1[a1.RunAnimation] = true
    v1[a1.SwimAnimation] = true
    v1[a1.WalkAnimation] = true

    if u32 then
        for k, n in a1:GetChildren() do
            if n:IsA("MakeupDescription") then
                v1[n.AssetId] = true
            end
        end
    end

    return v1
end

function u16.hasMissingAssetsInDescription(a1, a2)
    -- Line: 177
    -- upvalues: getAssetIdsInHumanoidDescription (val)
    -- types: a1: userdata, a2: table
    local v1 = getAssetIdsInHumanoidDescription(a1)

    for i, j in a2 do
        if not v1[j] then
            return true
        end
    end

    return false
end

return u16