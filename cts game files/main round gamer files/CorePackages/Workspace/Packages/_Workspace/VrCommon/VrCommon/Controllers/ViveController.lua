-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.Controllers.ViveController
-- Decompile time: 36.81 ms

local VRService = game:GetService("VRService")
local Parent = (script:FindFirstAncestor("VrCommon")).Parent
local Create = require(Parent.AppCommonLib).Create
local u15 = {}
u15.Body = {
    size = Vector3.new(0.39100000262260437, 0.2770000100135803, 0.7310000061988831),
    meshId = "rbxassetid://433286977",
    textureId = "rbxassetid://433287000",
    offset = CFrame.new(0, -0.115, 0.213),
}
u15.RightGrip = {
    meshId = "rbxassetid://433290663",
    textureId = "rbxassetid://433290688",
    offset = CFrame.new(0.057, -0.047, 0.29),
    moveOffset = CFrame.new(-0.005, 0, 0),
}
u15.LeftGrip = {
    meshId = "rbxassetid://433289821",
    textureId = "rbxassetid://433289832",
    offset = CFrame.new(-0.057, -0.047, 0.29),
    moveOffset = CFrame.new(0.005, 0, 0),
}
u15.SystemButton = {
    meshId = "rbxassetid://433291265",
    textureId = "rbxassetid://433291278",
    offset = CFrame.new(0, 0.005, 0.294),
    moveOffset = CFrame.new((Vector3.new(-0, -0.0009974209824576974, -7.177444058470428e-05))),
}
u15.MenuButton = {
    meshId = "rbxassetid://433288124",
    textureId = "rbxassetid://433288134",
    offset = CFrame.new(0, 0.016, 0.068),
    moveOffset = CFrame.new((Vector3.new(-0, -0.000999877811409533, 1.5630490452167578e-05))),
}
u15.Trackpad = {
    meshId = "rbxassetid://433288821",
    textureId = "rbxassetid://433288836",
    offset = CFrame.new(0, 0, 0.163),
    moveOffset = CFrame.new((Vector3.new(-0, -0.0009935068665072322, -0.000113772286567837))),
}
u15.Trigger = {
    meshId = "rbxassetid://433288767",
    textureId = "rbxassetid://433288775",
    offset = CFrame.new(0, -0.093, 0.163),
}
u15.LED = {
    meshId = "rbxassetid://433293218",
    textureId = "rbxassetid://433293231",
    offset = CFrame.new(0, 0.007, 0.32),
}
u15.ButtonA = {
    meshId = "rbxassetid://922444331",
    textureId = "rbxasset://textures/ui/VR/ButtonA.png",
    offset = (CFrame.new(-0, 0.0115499999, 0.197307006)) * CFrame.Angles(0, 3.141592653589793, 0),
    moveOffset = CFrame.new(0, -0.005, 0),
}
u15.ButtonB = {
    meshId = "rbxassetid://922454202",
    textureId = "rbxasset://textures/ui/VR/ButtonB.png",
    offset = (CFrame.new(0.0391042456, 0.0154935224, 0.161779419)) * CFrame.Angles(0, 3.141592653589793, 0),
    moveOffset = CFrame.new(0, -0.005, 0),
}
u15.ButtonX = {
    meshId = "rbxassetid://922453111",
    textureId = "rbxasset://textures/ui/VR/ButtonX.png",
    offset = (CFrame.new(-0.0390719995, 0.0154770007, 0.161733001)) * CFrame.Angles(0, 3.141592653589793, 0),
    moveOffset = CFrame.new(0, -0.005, 0),
}
u15.ButtonY = {
    meshId = "rbxassetid://922455502",
    textureId = "rbxasset://textures/ui/VR/ButtonY.png",
    offset = (CFrame.new(0, 0.0197229274, 0.126810834)) * CFrame.Angles(0, 3.141592653589793, 0),
    moveOffset = CFrame.new(0, -0.005, 0),
}
local u151 = {
    [Enum.KeyCode.ButtonL1] = "LeftGrip",
    [Enum.KeyCode.ButtonL2] = "Trigger",
    [Enum.KeyCode.ButtonL3] = "Trackpad",
    [Enum.KeyCode.ButtonR1] = "RightGrip",
    [Enum.KeyCode.ButtonR2] = "Trigger",
    [Enum.KeyCode.ButtonR3] = "Trackpad",
    [Enum.KeyCode.Thumbstick1] = "Trackpad",
    [Enum.KeyCode.Thumbstick2] = "Trackpad",
    [Enum.KeyCode.ButtonSelect] = "MenuButton",
    [Enum.KeyCode.ButtonStart] = "MenuButton",
    [Enum.KeyCode.ButtonA] = "ButtonA",
    [Enum.KeyCode.ButtonB] = "ButtonB",
    [Enum.KeyCode.ButtonX] = "ButtonX",
    [Enum.KeyCode.ButtonY] = "ButtonY",
}
local Granite = Enum.Material.Granite
local u181 = {}
u181.__index = u181
local u182 = {}
u182[Enum.UserCFrame.LeftHand] = Enum.VRTouchpad.Left
u182[Enum.UserCFrame.RightHand] = Enum.VRTouchpad.Right

function u181.new(a1)
    -- Line: 109
    -- upvalues: u181 (val), u182 (val), VRService (val), Create (val), u15 (val), Granite (val)
    local v1, v2
    local u85 = setmetatable(
        {},
        u181
    )
    u85.userCFrame = a1
    u85.touchpad = u182[u85.userCFrame]
    u85.touchpadMode = VRService:GetTouchpadMode(u85.touchpad)
    u85.onTouchpadModeChangedConn = VRService.TouchpadModeChanged:connect(function(...)
        -- Line: 114
        -- upvalues: u85 (val)
        u85:onTouchpadModeChanged(...)
    end)
    u85.model = Create("Model")({Name = "ViveController", Archivable = false})
    u85.origin = Create("Part")({
        Name = "Origin",
        Anchored = true,
        Transparency = 1,
        Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806),
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Parent = u85.model,
    })
    u85.scale = 1
    u85.parts = {}

    for k, v in pairs(u15) do
        v1 = Vector3.new(0.032999999821186066, 0.032999999821186066, 0.032999999821186066)

        if v.scale then
            v1 = v1 * v.scale
        end

        v2 = Create("Part")({
            Anchored = true,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            Parent = u85.model,
            Name = k,
            Material = Granite,
            Size = v.size or Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806),
            CFrame = u85.origin.CFrame * v.offset,
        })
        Create("SpecialMesh")({
            Name = "Mesh",
            Parent = v2,
            MeshId = v.meshId,
            TextureId = v.textureId,
            Scale = v1,
        })

        Create("Weld")({
            Name = "Weld",
            Parent = v2,
            Part0 = u85.origin,
            Part1 = v2,
            C0 = v.offset,
        })

        u85.parts[k] = v2
    end

    local v3 = Create("Part")({
        Name = "TrackpadIndicator",
        Anchored = true,
        Transparency = 1,
        Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806),
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Parent = u85.model,
        Material = Enum.Material.Neon,
        BrickColor = BrickColor.new("Institutional white"),
        Shape = Enum.PartType.Ball,
    })
    Create("Weld")({
        Name = "Weld",
        Parent = v3,
        Part0 = u85.origin,
        Part1 = v3,
        C0 = u15.Trackpad.offset,
    })

    u85.parts.TrackpadIndicator = v3
    u85.model.PrimaryPart = u85.origin

    u85:onTouchpadModeChanged(u85.touchpad, (VRService:GetTouchpadMode(u85.touchpad)))

    return u85
end

function u181:setPartVisible(a2, a3) -- Line: 200
    local v1 = self.parts[a2]

    if v1 then
        v1.Transparency = if not a3 then 1 else 0
    end
end

function u181:setABXYEnabled(a2) -- Line: 207
    self:setPartVisible("ButtonA", a2)
    self:setPartVisible("ButtonB", a2)
    self:setPartVisible("ButtonX", a2)
    self:setPartVisible("ButtonY", a2)
end

function u181.setCFrame(a1, a2) -- Line: 214
    a1.model:SetPrimaryPartCFrame(a2)
end

function u181.setCFrameAndScale(a1, a2, a3) -- Line: 218; upvalues: u15 (val)
    a1.model:SetPrimaryPartCFrame(a2)

    if a1.scale ~= a3 then
        local Mesh, Weld, v1, v2, v3
        a1.scale = a3
        local v4, v5 = a1, a2

        for k, v in pairs(u15) do
            v2 = v4.parts[k]

            if v2 then
                v3 = Vector3.new(0.032999999821186066, 0.032999999821186066, 0.032999999821186066)

                if v.scale then
                    v3 = v3 * v.scale
                end

                Mesh = v2:FindFirstChild("Mesh")
                Weld = v2:FindFirstChild("Weld")
                v1 = (CFrame.new(v.offset.p * v4.scale))
                    * (v.offset - v.offset.p)
                v2.CFrame = v5 * v1

                if Mesh then
                    Mesh.Scale = v3 * v4.scale
                end

                if Weld then
                    Weld.C0 = v1
                end
            end
        end
    end
end

function u181:setButtonState(a2, a3) -- Line: 247; upvalues: u15 (val)
    local v1 = u15[a2]

    if not v1 then
        return
    end

    local offset = v1.offset
    local moveOffset = v1.moveOffset

    if offset and moveOffset then
        local v2 = (CFrame.new(offset.p * self.scale)) * (offset - offset.p)
        local v3 = (CFrame.new(moveOffset.p * self.scale))
            * (moveOffset - moveOffset.p)
        local v4 = self.parts[a2]

        if v4 then
            local Mesh = v4:FindFirstChild("Mesh")
            local Weld = v4:FindFirstChild("Weld")

            if Weld then
                if not a3 then
                    v4.CFrame = self.origin.CFrame * v2
                    Weld.C0 = v2
                else
                    v4.CFrame = self.origin.CFrame * v2 * v3
                    Weld.C0 = v2 * v3
                end
            end

            if Mesh then
                if a3 then
                    Mesh.VertexColor = Vector3.new(0.5, 0.5, 0.5)
                    return
                end

                Mesh.VertexColor = Vector3.new(1, 1, 1)
            end
        end
    end
end

function u181:setTriggerState(a2) -- Line: 284; upvalues: u15 (val)
    local offset = u15.Trigger.offset
    local v1 = (CFrame.new(offset.p * self.scale)) * (offset - offset.p)
    local Trigger = self.parts.Trigger
    local Weld = Trigger:FindFirstChild("Weld")

    if Weld then
        local v2 = Vector3.new(0, 0.05 * self.scale, -0.025 * self.scale)
        local v3 = a2 * -0.3490658503988659 + 0
        local v4 = v1 * CFrame.new(v2) * CFrame.Angles(v3, 0, 0)
            * CFrame.new(-v2)
        Trigger.CFrame = self.origin.CFrame * v4
        Weld.C0 = v4
    end
end

function u181:setTrackpadState(a2) -- Line: 302; upvalues: u15 (val)
    local TrackpadIndicator = self.parts.TrackpadIndicator
    local Weld = TrackpadIndicator:FindFirstChild("Weld")
    local offset = u15.Trackpad.offset
    local v1 = (CFrame.new(offset.p * self.scale)) * (offset - offset.p)

    if Weld then
        local v2 = Vector3.new(a2.X, 0, -a2.Y) * 0.055
        local v3 = (CFrame.Angles(0.11344640137963143, 0, 0))
            * CFrame.new(0, 0.002 * self.scale * a2.magnitude ^ 3, 0)
        local v4 = v1 * CFrame.new(0, 0.01 * self.scale, 0)
            * v3:toWorldSpace((CFrame.new(v2)))
        TrackpadIndicator.CFrame = self.origin.CFrame * v4
        Weld.C0 = v4
    end
end

function u181:onButtonInputChanged(a2, a3) -- Line: 318
    if self.userCFrame == Enum.UserCFrame.RightHand
        and a2.KeyCode == Enum.KeyCode.ButtonR3 then
        self:setButtonState("Trackpad", a3)
        return
    end

    if self.userCFrame == Enum.UserCFrame.LeftHand
        and a2.KeyCode == Enum.KeyCode.ButtonL3 then
        self:setButtonState("Trackpad", a3)
        return
    end

    if self.userCFrame == Enum.UserCFrame.RightHand
        and a2.KeyCode == Enum.KeyCode.ButtonR1 then
        self:setButtonState("LeftGrip", a3)
        self:setButtonState("RightGrip", a3)

        return
    end

    if self.userCFrame == Enum.UserCFrame.LeftHand
        and a2.KeyCode == Enum.KeyCode.ButtonL1 then
        self:setButtonState("LeftGrip", a3)
        self:setButtonState("RightGrip", a3)

        return
    end

    if self.userCFrame == Enum.UserCFrame.RightHand
        and a2.KeyCode == Enum.KeyCode.ButtonStart then
        self:setButtonState("MenuButton", a3)
        return
    end

    if self.userCFrame == Enum.UserCFrame.LeftHand
        and a2.KeyCode == Enum.KeyCode.ButtonSelect then
        self:setButtonState("MenuButton", a3)
        return
    end

    if self.touchpadMode == Enum.VRTouchpadMode.ABXY then
        if a2.KeyCode == Enum.KeyCode.ButtonA then
            self:setButtonState("ButtonA", a3)
            return
        end

        if a2.KeyCode == Enum.KeyCode.ButtonB then
            self:setButtonState("ButtonB", a3)
            return
        end

        if a2.KeyCode == Enum.KeyCode.ButtonX then
            self:setButtonState("ButtonX", a3)
            return
        end

        if a2.KeyCode == Enum.KeyCode.ButtonY then
            self:setButtonState("ButtonY", a3)
        end
    end
end

function u181.onInputBegan(a1, a2) -- Line: 368
    a1:onButtonInputChanged(a2, true)

    if a1.userCFrame ~= Enum.UserCFrame.RightHand then
        if a1.userCFrame == Enum.UserCFrame.LeftHand
            and a2.KeyCode == Enum.KeyCode.Thumbstick1 then
            a1:setPartVisible("TrackpadIndicator", true)
        end
    elseif a2.KeyCode == Enum.KeyCode.Thumbstick2
        or a1.userCFrame == Enum.UserCFrame.LeftHand
            and a2.KeyCode == Enum.KeyCode.Thumbstick1 then
        a1:setPartVisible("TrackpadIndicator", true)
    end
end

function u181.onInputChanged(a1, a2) -- Line: 378
    if a1.userCFrame ~= Enum.UserCFrame.RightHand then
        if a1.userCFrame == Enum.UserCFrame.LeftHand
            and a2.KeyCode == Enum.KeyCode.ButtonL2 then
            a1:setTriggerState(a2.Position.Z)
        end
    elseif a2.KeyCode == Enum.KeyCode.ButtonR2
        or a1.userCFrame == Enum.UserCFrame.LeftHand
            and a2.KeyCode == Enum.KeyCode.ButtonL2 then
        a1:setTriggerState(a2.Position.Z)
    end

    if a1.userCFrame ~= Enum.UserCFrame.RightHand then
        if a1.userCFrame == Enum.UserCFrame.LeftHand
            and a2.KeyCode == Enum.KeyCode.Thumbstick1 then
            a1:setTrackpadState(a2.Position)
        end
    elseif a2.KeyCode == Enum.KeyCode.Thumbstick2
        or a1.userCFrame == Enum.UserCFrame.LeftHand
            and a2.KeyCode == Enum.KeyCode.Thumbstick1 then
        a1:setTrackpadState(a2.Position)
    end
end

function u181.onInputEnded(a1, a2) -- Line: 393
    a1:onButtonInputChanged(a2, false)

    if a1.userCFrame ~= Enum.UserCFrame.RightHand then
        if a1.userCFrame == Enum.UserCFrame.LeftHand
            and a2.KeyCode == Enum.KeyCode.Thumbstick1 then
            a1:setPartVisible("TrackpadIndicator", false)
        end
    elseif a2.KeyCode == Enum.KeyCode.Thumbstick2
        or a1.userCFrame == Enum.UserCFrame.LeftHand
            and a2.KeyCode == Enum.KeyCode.Thumbstick1 then
        a1:setPartVisible("TrackpadIndicator", false)
    end
end

function u181:onTouchpadModeChanged(a2, a3) -- Line: 403
    if a2 ~= self.touchpad then
        return
    end

    self.touchpadMode = a3

    if a3 == Enum.VRTouchpadMode.ABXY then
        self:setABXYEnabled(true)
        return
    end

    self:setABXYEnabled(false)
end

function u181.destroy(a1) -- Line: 417
    if a1.onTouchpadModeChangedConn then
        a1.onTouchpadModeChangedConn:disconnect()

        a1.onTouchpadModeChangedConn = nil
    end

    a1.model:Destroy()
end

function u181.getButtonPart(a1, a2) -- Line: 425; upvalues: u151 (val)
    local v1 = u151[a2]

    if v1 then
        return a1.parts[v1]
    end

    return nil
end

return u181