-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.ItemSlots.BodySlot
-- Decompile time: 4.77 ms

local Players = game:GetService("Players")
local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local React = require(Parent.React)
local u18 = Color3.fromRGB(218, 203, 173)
local u23 = Color3.fromRGB(163, 162, 165)

local function createBodyDescription(a1) -- Line: 36; upvalues: u23 (val); types: a1: table
    local HumanoidDescription = Instance.new("HumanoidDescription")
    HumanoidDescription.Head = a1.head
    HumanoidDescription.Torso = a1.torso
    HumanoidDescription.RightArm = a1.rightArm
    HumanoidDescription.LeftArm = a1.leftArm
    HumanoidDescription.RightLeg = a1.rightLeg
    HumanoidDescription.LeftLeg = a1.leftLeg
    HumanoidDescription.HeadColor = u23
    HumanoidDescription.TorsoColor = u23
    HumanoidDescription.RightArmColor = u23
    HumanoidDescription.LeftArmColor = u23
    HumanoidDescription.RightLegColor = u23
    HumanoidDescription.LeftLegColor = u23

    return HumanoidDescription
end

return function(a1) -- Line: 55; upvalues: React (val), Players (val), u23 (val), u18 (val); types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local u12 = React.useRef(nil)
    local v1, u18_2 = React.useBinding(CFrame.new())

    React.useLayoutEffect(
        function() -- Line: 61; upvalues: u4 (val), u12 (val)
            if u4.current then
                u4.current.CurrentCamera = u12.current
            end
        end,
        {}
    )

    local head = a1.head
    local torso = a1.torso
    local rightArm = a1.rightArm
    local leftArm = a1.leftArm
    local rightLeg = a1.rightLeg
    local leftLeg = a1.leftLeg
    local v2 = {head, torso, rightArm, leftArm, rightLeg, leftLeg}

    React.useEffect(
        function()
            -- Line: 70
            -- upvalues: Players (upval), head (val), torso (val), rightArm (val), leftArm (val), rightLeg (val)
            -- upvalues: leftLeg (val), u23 (upval), u8 (val), u18_2 (val)
            local u0 = false
            task.spawn(function()
                -- Line: 73
                -- upvalues: Players (upval), head (upval), torso (upval), rightArm (upval), leftArm (upval)
                -- upvalues: rightLeg (upval), leftLeg (upval), u23 (upval), u8 (upval), u0 (ref), u18_2 (upval)
                local success, err = pcall(function()
                    -- Line: 74
                    -- upvalues: Players (upval), head (upval), torso (upval), rightArm (upval), leftArm (upval)
                    -- upvalues: rightLeg (upval), leftLeg (upval), u23 (upval)
                    local v1 = Players
                    local v2 = {
                        head = head,
                        torso = torso,
                        rightArm = rightArm,
                        leftArm = leftArm,
                        rightLeg = rightLeg,
                        leftLeg = leftLeg,
                    }
                    local v3 = Instance.new("HumanoidDescription")
                    v3.Head = v2.head
                    v3.Torso = v2.torso
                    v3.RightArm = v2.rightArm
                    v3.LeftArm = v2.leftArm
                    v3.RightLeg = v2.rightLeg
                    v3.LeftLeg = v2.leftLeg
                    v3.HeadColor = u23
                    v3.TorsoColor = u23
                    v3.RightArmColor = u23
                    v3.LeftArmColor = u23
                    v3.RightLegColor = u23
                    v3.LeftLegColor = u23

                    return v1:CreateHumanoidModelFromDescriptionAsync(v3, Enum.HumanoidRigType.R15)
                end)
                local v1 = if not success then nil else err
                local current = u8.current

                if not u0 and current ~= nil then
                    current:ClearAllChildren()

                    if not v1 then
                        warn("Players:CreateHumanoidModelFromDescriptionAsync error:", err)
                        return
                    end

                    local HumanoidRootPart = v1:FindFirstChild("HumanoidRootPart")

                    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
                        HumanoidRootPart.Anchored = true
                    end

                    v1:PivotTo((CFrame.new()))

                    local Pivot = v1:GetPivot()
                    u18_2((CFrame.new(Pivot.Position + Pivot.LookVector * 6, Pivot.Position)) - Vector3.new(0, 0.75, 0))

                    v1.Parent = current

                    return
                end

                if v1 then
                    v1:Destroy()
                end
            end)

            return function() -- Line: 121; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v2
    )

    return React.createElement(
        "ViewportFrame",
        {
            BackgroundTransparency = 1,
            LightDirection = Vector3.new(-1, -1, 2),
            Size = UDim2.fromScale(1, 1),
            LightColor = u18,
            ref = u4,
        },
        {
            WorldModel = React.createElement(
                "WorldModel",
                {ref = u8}
            ),
            Camera = React.createElement(
                "Camera",
                {CameraType = Enum.CameraType.Scriptable, CFrame = v1, ref = u12}
            ),
        }
    )
end