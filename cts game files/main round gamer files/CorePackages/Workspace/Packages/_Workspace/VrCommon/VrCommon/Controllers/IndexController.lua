-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.Controllers.IndexController
-- Decompile time: 12.12 ms

local Parent = (script:FindFirstAncestor("VrCommon")).Parent
local EngineFeature = game:GetEngineFeature("OpenXrForWin32")
local Create = require(Parent.AppCommonLib).Create
local Granite = Enum.Material.Granite
local u17 = if not EngineFeature then
    Vector3.new(3.5999999046325684, 3.5999999046325684, 3.5999999046325684)
else
    Vector3.new(3.4000000953674316, 3.4000000953674316, 3.4000000953674316)
local u18 = {}
u18.__index = u18

function u18.new(a1) -- Line: 15; upvalues: u18 (val), Create (val), Granite (val), u17 (val)
    local v1 = setmetatable(
        {},
        u18
    )
    v1.userCFrame = a1
    v1.model = Create("Model")({Name = "IndexController", Archivable = false})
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
        Parent = v2,
        MeshId = if a1 ~= Enum.UserCFrame.LeftHand then "rbxassetid://9605114549" else "rbxassetid://9605099531",
        TextureId = if a1 ~= Enum.UserCFrame.LeftHand then "rbxassetid://9605114771" else "rbxassetid://9605099774",
        Scale = u17,
    })

    Create("Weld")({Name = "Weld", Parent = v2, Part0 = v1.origin, Part1 = v2})

    v1.parts.body = v2
    v1.model.PrimaryPart = v1.origin

    return v1
end

function u18.setCFrame(a1, a2) -- Line: 70; upvalues: EngineFeature (val)
    if EngineFeature then
        if a1.userCFrame == Enum.UserCFrame.RightHand then
            a1.model:SetPrimaryPartCFrame(a2 * CFrame.Angles(0.6981317007977318, 3.141592653589793, 0) * (CFrame.new(-0.1, 0.08, -0.01)))
            return
        end

        a1.model:SetPrimaryPartCFrame(a2 * CFrame.Angles(0.6981317007977318, 3.141592653589793, 0) * (CFrame.new(0.1, 0.08, -0.01)))

        return
    end

    if a1.userCFrame == Enum.UserCFrame.RightHand then
        a1.model:SetPrimaryPartCFrame(a2 * CFrame.Angles(0.3490658503988659, 3.141592653589793, 0) * (CFrame.new(-0.1, -0.03, -0.4)))
        return
    end

    a1.model:SetPrimaryPartCFrame(a2 * CFrame.Angles(0.3490658503988659, 3.141592653589793, 0) * (CFrame.new(0.1, -0.03, -0.4)))
end

function u18.setCFrameAndScale(a1, a2, a3) -- Line: 94; upvalues: EngineFeature (val), u17 (val)
    local v1 = if a1.userCFrame ~= Enum.UserCFrame.RightHand then -1 else 1

    if not EngineFeature then
        a1.model:SetPrimaryPartCFrame(a2 * CFrame.Angles(0.3490658503988659, 3.141592653589793, 0) * (CFrame.new(-0.1 * a3 * v1, -0.03 * a3, -0.4 * a3)))
    else
        a1.model:SetPrimaryPartCFrame(a2 * CFrame.Angles(0.6981317007977318, 3.141592653589793, 0) * (CFrame.new(-0.1 * a3 * v1, 0.08 * a3, -0.01 * a3)))
    end

    a1.mesh.Scale = u17 * a3
end

function u18.onButtonInputChanged(a1, a2, a3) -- Line: 112
end

function u18.onInputBegan(a1, a2) -- Line: 114
    a1:onButtonInputChanged(a2, true)
end

function u18.onInputChanged(a1, a2) -- Line: 118
end

function u18.onInputEnded(a1, a2) -- Line: 120
    a1:onButtonInputChanged(a2, false)
end

function u18.onTouchpadModeChanged(a1, a2, a3) -- Line: 124
end

return u18