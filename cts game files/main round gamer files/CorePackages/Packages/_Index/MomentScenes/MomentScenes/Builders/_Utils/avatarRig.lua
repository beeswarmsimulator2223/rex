-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders._Utils.avatarRig
-- Decompile time: 6.29 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local loadAsset = require(script.Parent.loadAsset)
local u35 = (CFrame.new(0, -1, 0)) * CFrame.Angles(-1.5707963267948966, 0, 0)

local function staged(a1, a2, a3) -- Line: 37; types: a1: userdata, a2: userdata, a3: function
    local Parent = a1.Parent
    local Folder = Instance.new("Folder")
    Folder.Name = "MomentScenesStaging"
    Folder.Parent = a2
    a1.Parent = Folder
    local success, err = pcall(function() -- Line: 44; upvalues: a3 (val)
        a3()
        return nil
    end)
    a1.Parent = Parent

    Folder:Destroy()

    if not success then
        error(err)
    end
end

local function emoteAnimationId(a1) -- Line: 141; upvalues: loadAsset (val); types: a1: number
    local v1 = ("rbxassetid://%*"):format(a1)
    local success, err = pcall(loadAsset.loadAsset, a1)

    if success and err ~= nil and typeof(err) == "Instance" then
        local Animation = err:FindFirstChildWhichIsA("Animation")
        local AnimationId = if Animation == nil then
            v1
        else
            if Animation.AnimationId == "" then v1 else Animation.AnimationId

        err:Destroy()

        return AnimationId
    end

    return v1
end

local function playAnimation(a1, a2, a3)
    -- Line: 153
    -- upvalues: staged (val), ReplicatedStorage (val), RunService (val)
    -- types: a1: userdata, a2: string, a3: string
    local u17
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")

    if Humanoid == nil then
        return nil
    end

    local Animator = Humanoid:FindFirstChildOfClass("Animator")

    if Animator == nil then
        u17 = Instance.new("Animator")
        u17.Parent = Humanoid
    else
        u17 = Animator
    end

    local Animation = Instance.new("Animation")
    Animation.Name = a2
    Animation.AnimationId = a3
    Animation.Parent = a1
    local u24 = nil

    staged(
        a1,
        ReplicatedStorage,
        function() -- Line: 181; upvalues: u17 (ref), Animation (val), RunService (upval), u24 (ref)
            local success, err = pcall(function() -- Line: 182; upvalues: u17 (upval), Animation (upval)
                return u17:LoadAnimation(Animation)
            end)

            if success and err ~= nil then
                err.Looped = true
                err:Play(0)

                local v1 = os.clock()

                while err.Length == 0 do
                    if not RunService:IsRunning() then
                        wait(0)
                    else
                        task.wait()
                    end

                    if 2 < os.clock() - v1 then
                        break
                    end
                end

                err:AdjustSpeed(0)

                u24 = err
            end
        end
    )

    return u24
end

local function applyGearGrip(a1, a2, a3, a4)
    -- Line: 223
    -- upvalues: u35 (val)
    -- types: a1: userdata, a2: userdata, a3: userdata
    local v1 = a1:FindFirstChild(if a4 ~= Enum.HumanoidRigType.R6 then "RightHand" else "Right Arm")

    if v1 ~= nil and v1:IsA("BasePart") then
        local RightGrip = v1:FindFirstChild("RightGrip")

        if RightGrip ~= nil then
            if RightGrip ~= nil and RightGrip:IsA("JointInstance") then
                if a4 == Enum.HumanoidRigType.R6 then
                    RightGrip.C0 = u35
                end

                RightGrip.Part1 = a3
                RightGrip.C1 = a2.Grip
            end

            return
        end

        local RightGripAttachment = v1:FindFirstChild("RightGripAttachment")

        if RightGripAttachment ~= nil and RightGripAttachment:IsA("Attachment") then
            local Weld = Instance.new("Weld")
            Weld.Name = "RightGrip"
            Weld.Part0 = v1
            Weld.C0 = if a4 ~= Enum.HumanoidRigType.R6 then
                RightGripAttachment.CFrame
            else
                u35
            Weld.Parent = v1
            RightGrip = Weld

            if RightGrip ~= nil and RightGrip:IsA("JointInstance") then
                if a4 == Enum.HumanoidRigType.R6 then
                    RightGrip.C0 = u35
                end

                RightGrip.Part1 = a3
                RightGrip.C1 = a2.Grip
            end
        end
    end
end

return {
    createAvatar = function(a1, a2) -- Line: 93; upvalues: Players (val), staged (val), Workspace (val); types: a1: userdata
        local success, err = pcall(function() -- Line: 94; upvalues: Players (upval), a1 (val), a2 (val)
            return Players:CreateHumanoidModelFromDescriptionAsync(a1, a2)
        end)

        if not success or err == nil then
            error((("avatarRig.createAvatar: CreateHumanoidModelFromDescriptionAsync failed: %*"):format(err)))
        end

        local HumanoidRootPart = err:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart ~= nil and HumanoidRootPart:IsA("BasePart") then
            HumanoidRootPart.Anchored = true
            err.PrimaryPart = HumanoidRootPart
        end

        staged(
            err,
            Workspace,
            function() -- Line: 83; upvalues: err (val)
                local CFrame_2

                for i, j in err:GetDescendants() do
                    if j:IsA("BasePart") then
                        CFrame_2 = j.CFrame
                    end
                end
            end
        )

        return err
    end,
    solveJoints = function(a1) -- Line: 82; upvalues: staged (val), Workspace (val); types: a1: userdata
        staged(
            a1,
            Workspace,
            function() -- Line: 83; upvalues: a1 (val)
                local CFrame_2

                for i, j in a1:GetDescendants() do
                    if j:IsA("BasePart") then
                        CFrame_2 = j.CFrame
                    end
                end
            end
        )
    end,
    playEmote = function(a1, a2)
        -- Line: 209
        -- upvalues: playAnimation (val), emoteAnimationId (val)
        -- types: a1: userdata, a2: number
        if a1:FindFirstChildOfClass("Humanoid") == nil then
            return nil
        end

        return (playAnimation(a1, "Live3DEmote", (emoteAnimationId(a2))))
    end,
    emoteAnimationId = emoteAnimationId,
    equipGear = function(a1, a2, a3)
        -- Line: 261
        -- upvalues: loadAsset (val), applyGearGrip (val), playAnimation (val)
        -- types: a1: userdata, a2: number
        local success, err = pcall(loadAsset.loadAsset, a2)

        if not success then
            warn((("avatarRig.equipGear: Gear %* failed to load (%*)"):format(a2, err)))
            return nil
        end

        if typeof(err) ~= "Instance" then
            warn((("avatarRig.equipGear: Gear %* loaded a %*, expected an Instance"):format(a2, (typeof(err)))))
            return nil
        end

        local Tool = err:FindFirstChildWhichIsA("Tool", true)

        if Tool == nil then
            err:Destroy()
            return nil
        end

        local Handle = Tool:FindFirstChild("Handle")

        if Handle ~= nil and Handle:IsA("BasePart") then
            for i, j in Tool:GetDescendants() do
                if j:IsA("LuaSourceContainer") then
                    j:Destroy()
                end
            end

            Tool.Parent = a1
            applyGearGrip(a1, Tool, Handle, a3)
            err:Destroy()

            return (playAnimation(a1, "Live3DGearEquipped", (("rbxassetid://%*"):format(if a3 ~= Enum.HumanoidRigType.R6 then 507768375 else 182393478))))
        end

        err:Destroy()

        return nil
    end,
    equippedAnimationId = function(a1) -- Line: 216
        if a1 == Enum.HumanoidRigType.R6 then
            return 182393478
        end

        return 507768375
    end,
}