-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.Controllers.RiftController
-- Decompile time: 6.35 ms

local Parent = (script:FindFirstAncestor("VrCommon")).Parent
local Create = (require(Parent.AppCommonLib)).Create
local Granite = Enum.Material.Granite
local u11 = {}
u11.__index = u11

function u11.new(a1) -- Line: 13; upvalues: u11 (val), Create (val), Granite (val)
    local v1 = setmetatable(
        {},
        u11
    )
    v1.userCFrame = a1
    v1.model = Create("Model")({Name = "RiftController", Archivable = false})
    v1.origin = Create("Part")({
        Name = "Origin",
        Anchored = true,
        Transparency = 1,
        Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806),
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Parent = v1.model,
    })
    v1.parts = {}
    local v2 = Create("Part")({
        Name = "body",
        Anchored = true,
        Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806),
        Transparency = 0.25,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Parent = v1.model,
        Material = Granite,
        CFrame = v1.origin.CFrame,
    })
    v1.mesh = Create("SpecialMesh")({
        Name = "Mesh",
        TextureId = "rbxassetid://9597123835",
        Scale = Vector3.new(0.03200000151991844, 0.03200000151991844, 0.03200000151991844),
        Parent = v2,
        MeshId = if a1 ~= Enum.UserCFrame.LeftHand then "rbxassetid://9597101144" else "rbxassetid://9597097835",
    })

    Create("Weld")({Name = "Weld", Parent = v2, Part0 = v1.origin, Part1 = v2})

    v1.parts.body = v2
    v1.model.PrimaryPart = v1.origin

    return v1
end

function u11.setCFrame(a1, a2) -- Line: 68
    a1.model:SetPrimaryPartCFrame(a2 * CFrame.Angles(0.3490658503988659, 0, 0) * (CFrame.new(0, -0.03, 0.06)))
end

function u11.setCFrameAndScale(a1, a2, a3) -- Line: 72
    a1.model:SetPrimaryPartCFrame(a2 * CFrame.Angles(0.3490658503988659, 0, 0) * (CFrame.new(0, -0.03 * a3, 0.06 * a3)))

    a1.mesh.Scale = Vector3.new(0.03200000151991844, 0.03200000151991844, 0.03200000151991844) * a3
end

function u11.onButtonInputChanged(a1, a2, a3) -- Line: 79
end

function u11.onInputBegan(a1, a2) -- Line: 81
    a1:onButtonInputChanged(a2, true)
end

function u11.onInputChanged(a1, a2) -- Line: 85
end

function u11.onInputEnded(a1, a2) -- Line: 87
    a1:onButtonInputChanged(a2, false)
end

function u11.onTouchpadModeChanged(a1, a2, a3) -- Line: 91
end

return u11