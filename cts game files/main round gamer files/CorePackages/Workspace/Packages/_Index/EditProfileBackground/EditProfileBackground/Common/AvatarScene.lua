-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Common.AvatarScene
-- Decompile time: 5.95 ms

local Parent = script:FindFirstAncestor("EditProfileBackground").Parent
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagProfilePlatformMeTabMobileProfileHero = (require(Parent.SharedFlags)).FFlagProfilePlatformMeTabMobileProfileHero

local function getAnimator(a1) -- Line: 30; types: a1: userdata
    local Humanoid = a1:FindFirstChild("Humanoid")
    local Animator = Humanoid and Humanoid:FindFirstChild("Animator")

    if Animator and Animator:IsA("Animator") then
        return Animator
    end

    return nil
end

return {
    place = function(a1, a2, a3)
        -- Line: 39
        -- upvalues: FFlagProfilePlatformNewProfileHeader (val), FFlagProfilePlatformMeTabMobileProfileHero (val)
        -- types: a1: userdata, a2: userdata?, a3: number?
        local PrimaryPart = a1.PrimaryPart

        if not PrimaryPart then
            return
        end

        PrimaryPart.CFrame = CFrame.lookAt(Vector3.new(0, 0, 0), (Vector3.new(0, 0, -10)))
        local RightFoot = a1:FindFirstChild("RightFoot") or a1:FindFirstChild("Right Leg")

        if RightFoot and RightFoot:IsA("BasePart") then
            PrimaryPart.CFrame = CFrame.lookAt(Vector3.new(0, PrimaryPart.Position.Y + (-3 - (RightFoot.Position.Y - RightFoot.Size.Y / 2)), 0), (Vector3.new(0, 0, -10)))

            if FFlagProfilePlatformNewProfileHeader and a2 then
                local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()
                local v1 = FFlagProfilePlatformMeTabMobileProfileHero and a3 or 1
                a2.CFrame = CFrame.lookAt(Vector3.new(0, 0, -(math.clamp((BoundingBox_2.Y + 2) / 1.4004150764194194 * v1, 6.5 * v1, 8 * v1))), (Vector3.new(0, BoundingBox.Position.Y, 10)))
            end
        end
    end,
    playIdle = function(a1) -- Line: 67; types: a1: userdata
        local Animate = a1:FindFirstChild("Animate")
        local idle = Animate and Animate:FindFirstChild("idle")
        local Animation1 = idle and idle:FindFirstChild("Animation1")
        local Humanoid = a1:FindFirstChild("Humanoid")
        local Animator = Humanoid and Humanoid:FindFirstChild("Animator")
        local v1 = if not Animator then nil else if not Animator:IsA("Animator") then nil else Animator

        if Animation1 and Animation1:IsA("Animation") and v1 then
            local v2 = v1:LoadAnimation(Animation1)
            v2:Play()

            return v2
        end

        return nil
    end,
    playEmote = function(a1, a2, a3) -- Line: 80; types: a1: userdata, a2: userdata, a3: userdata?
        local v1
        local Humanoid = a1:FindFirstChild("Humanoid")
        local Animator = Humanoid and Humanoid:FindFirstChild("Animator")

        if not (if not Animator then nil else if not Animator:IsA("Animator") then nil else Animator) then
            return
        end

        local v2 = v1:LoadAnimation(a2)
        v2.Looped = false

        if a3 then
            a3:Stop(0.2)

            v2.Stopped:Once(function() -- Line: 89; upvalues: a1 (val), a3 (val)
                if a1.Parent ~= nil then
                    a3:Play(0.2)
                end
            end)
        end

        v2:Play(0.2)
    end,
    getEquippedEmoteAssetId = function(a1) -- Line: 99; types: a1: userdata
        local Humanoid = a1:FindFirstChildOfClass("Humanoid")

        if not Humanoid then
            return nil
        end

        local success, err = pcall(function() -- Line: 104; upvalues: Humanoid (val)
            return Humanoid:GetAppliedDescription()
        end)

        if success and err then
            local v1 = nil
            local v2 = (err:GetEquippedEmotes())
            local v3 = nil
            local v4 = nil

            for i, j in v2, v3, v4 do
                if v1 == nil or j.Slot < v1.Slot then
                    v1 = j
                end
            end

            if v1 == nil then
                return nil
            end

            v2 = (err:GetEmotes())[v1.Name]

            if v2 then
                return v2[1]
            end

            return nil
        end

        return nil
    end,
}