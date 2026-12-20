-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.SplitHumanoidRigDescriptionForUpload
-- Decompile time: 5.13 ms

local Parent_2 = script.Parent.Parent
local Constants = require(Parent_2.Constants)

return {
    fixUploadInstance = function(a1) -- Line: 17; upvalues: Constants (val); types: a1: userdata
        local Attachment0, Attachment1, HumanoidRigDescription_2, Joint, JointRangeMax, JointRangeMin, JointSize,
            TposeAdjustment, v1, v2
        local HumanoidRigDescription = a1:FindFirstChildWhichIsA("HumanoidRigDescription")

        if not HumanoidRigDescription then
            return
        end

        local v3 = nil
        local v4 = nil
        local v5 = a1

        for i, j in Constants.R15_BODY_PARTS, v3, v4 do
            v1 = v5:FindFirstChild(j)

            if v1 then
                HumanoidRigDescription_2 = v1:FindFirstChildWhichIsA("HumanoidRigDescription")

                if HumanoidRigDescription_2 ~= nil then
                    v2 = HumanoidRigDescription_2
                else
                    v2 = Instance.new("HumanoidRigDescription")
                    v2.Parent = v1
                end

                if v1.Name == "LowerTorso" then
                    v2.OriginOffset = HumanoidRigDescription.OriginOffset
                end

                for k, n in v2:GetContainedJointLabels(j) do
                    Joint = HumanoidRigDescription:GetJoint(n)

                    if Joint then
                        if not Joint:IsA("AnimationConstraint") then
                            v2:SetJoint(n, Joint)

                            TposeAdjustment = HumanoidRigDescription:GetTposeAdjustment(n)
                            v2:SetTposeAdjustment(n, TposeAdjustment)

                            JointSize = HumanoidRigDescription:GetJointSize(n)
                            v2:SetJointSize(n, JointSize)

                            JointRangeMin = HumanoidRigDescription:GetJointRangeMin(n)
                            v2:SetJointRangeMin(n, JointRangeMin)

                            JointRangeMax = HumanoidRigDescription:GetJointRangeMax(n)
                            v2:SetJointRangeMax(n, JointRangeMax)
                        elseif not Joint.Attachment0 then
                            if Joint.Attachment1 and Joint.Attachment1:IsDescendantOf(v1) then
                                Attachment1 = Joint.Attachment1
                                v2:SetJoint(n, Attachment1)

                                TposeAdjustment = HumanoidRigDescription:GetTposeAdjustment(n)
                                v2:SetTposeAdjustment(n, TposeAdjustment)

                                JointSize = HumanoidRigDescription:GetJointSize(n)
                                v2:SetJointSize(n, JointSize)

                                JointRangeMin = HumanoidRigDescription:GetJointRangeMin(n)
                                v2:SetJointRangeMin(n, JointRangeMin)

                                JointRangeMax = HumanoidRigDescription:GetJointRangeMax(n)
                                v2:SetJointRangeMax(n, JointRangeMax)
                            end
                        elseif Joint.Attachment0:IsDescendantOf(v1) then
                            Attachment0 = Joint.Attachment0
                            v2:SetJoint(n, Attachment0)

                            TposeAdjustment = HumanoidRigDescription:GetTposeAdjustment(n)
                            v2:SetTposeAdjustment(n, TposeAdjustment)

                            JointSize = HumanoidRigDescription:GetJointSize(n)
                            v2:SetJointSize(n, JointSize)

                            JointRangeMin = HumanoidRigDescription:GetJointRangeMin(n)
                            v2:SetJointRangeMin(n, JointRangeMin)

                            JointRangeMax = HumanoidRigDescription:GetJointRangeMax(n)
                            v2:SetJointRangeMax(n, JointRangeMax)
                        elseif Joint.Attachment1 and Joint.Attachment1:IsDescendantOf(v1) then
                            Attachment1 = Joint.Attachment1
                            v2:SetJoint(n, Attachment1)

                            TposeAdjustment = HumanoidRigDescription:GetTposeAdjustment(n)
                            v2:SetTposeAdjustment(n, TposeAdjustment)

                            JointSize = HumanoidRigDescription:GetJointSize(n)
                            v2:SetJointSize(n, JointSize)

                            JointRangeMin = HumanoidRigDescription:GetJointRangeMin(n)
                            v2:SetJointRangeMin(n, JointRangeMin)

                            JointRangeMax = HumanoidRigDescription:GetJointRangeMax(n)
                            v2:SetJointRangeMax(n, JointRangeMax)
                        end
                    end
                end
            end
        end

        local LeftHand = v5:FindFirstChild("LeftHand")
        local RightHand = v5:FindFirstChild("RightHand")

        for m, i5 in HumanoidRigDescription:GetChildren() do
            if i5:IsA("DigitsRigDescription") then
                if i5.Side ~= Enum.DigitsRigDescriptionSide.Left then
                    if i5.Side == Enum.DigitsRigDescriptionSide.Right and RightHand then
                        i5:Clone().Parent = RightHand
                    end
                elseif LeftHand then
                    i5:Clone().Parent = LeftHand
                elseif i5.Side == Enum.DigitsRigDescriptionSide.Right and RightHand then
                    i5:Clone().Parent = RightHand
                end
            end
        end
    end,
}