-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.TestUtils.createFakeAvatarModelBuilder
-- Decompile time: 3.35 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
require(AvatarWorkshop.Components.AvatarPreview.AvatarModelBuilder)

return function() -- Line: 18
    local u0 = nil

    local function syncWrapLayer(a1, a2) -- Line: 22; upvalues: u0 (ref); types: a1: userdata, a2: userdata
        local FakeLayeredClothing = a1:FindFirstChild("FakeLayeredClothing")

        if FakeLayeredClothing then
            FakeLayeredClothing:Destroy()
        end

        if #a2:GetAccessories(false) > 0 and u0.wrapsLayeredAccessories then
            local MeshPart = Instance.new("MeshPart")
            MeshPart.Name = "FakeLayeredClothing"
            Instance.new("WrapLayer").Parent = MeshPart
            MeshPart.Parent = a1
        end
    end

    u0 = {
        wrapsLayeredAccessories = true,
        createdModels = {},
        createdDescriptions = {},
        appliedDescriptions = {},
        applyDefaultClothing = function(a1) -- Line: 42; types: a1: userdata
            return a1
        end,
        createModel = function(a1, a2) -- Line: 45; upvalues: syncWrapLayer (val), u0 (ref); types: a1: userdata
            local Model = Instance.new("Model")
            Model.Name = a2.Name
            local Part = Instance.new("Part")
            Part.Name = "HumanoidRootPart"
            Part.Size = Vector3.new(2, 2, 1)
            Part.Parent = Model
            Instance.new("Humanoid").Parent = Model

            syncWrapLayer(Model, a1)
            table.insert(u0.createdModels, Model)
            table.insert(u0.createdDescriptions, a1)

            return Model
        end,
        applyDescription = function(a1, a2) -- Line: 61; upvalues: u0 (ref), syncWrapLayer (val); types: a1: userdata, a2: userdata
            table.insert(u0.appliedDescriptions, a2)

            local Parent = a1.Parent

            if Parent and Parent:IsA("Model") then
                syncWrapLayer(Parent, a2)
            end
        end,
    }

    return u0
end