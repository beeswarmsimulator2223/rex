-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.Controllers.TouchController
-- Decompile time: 27.23 ms

local VrCommon = script:FindFirstAncestor("VrCommon")
local Parent = VrCommon.Parent
local Create = require(Parent.AppCommonLib).Create
local FIntVRTouchControllerTransparency = require(VrCommon.Flags.FIntVRTouchControllerTransparency)
local u14 = {}
local RightHand = Enum.UserCFrame.RightHand
u14[RightHand] = {
    Body = {
        meshId = "rbxassetid://12954883737",
        textureId = "rbxassetid://12954905146",
        offset = (CFrame.new(0, 0, 0)) * CFrame.Angles(0, 3.141592653589793, 0),
    },
    Grip = {
        meshId = "rbxassetid://12954884971",
        textureId = "rbxassetid://12954905146",
        offset = (CFrame.new(0.015, -0.078, 0.005)) * CFrame.Angles(0, 3.141592653589793, 0),
        moveOffset = (CFrame.new(-0.01, 0.005, 0)) * CFrame.Angles(0, 0, -0.12217304763960307),
    },
    Stick = {
        meshId = "rbxassetid://12954884012",
        textureId = "rbxassetid://12954905146",
        offset = (CFrame.new(0.056, 0.027, -0.074)) * CFrame.Angles(0, 3.141592653589793, 0),
        moveOffset = CFrame.new(0, -0.001, 0),
    },
    Trigger = {
        meshId = "rbxassetid://12954885295",
        textureId = "rbxassetid://12954905146",
        offset = (CFrame.new(0.014, -0.049, -0.131)) * CFrame.Angles(0, 3.141592653589793, 0),
    },
    MenuButton = {
        meshId = "rbxassetid://12954884231",
        textureId = "rbxassetid://12954905146",
        offset = (CFrame.new(0.07, 0.017, -0.017)) * CFrame.Angles(0, 3.141592653589793, 0),
        moveOffset = CFrame.new(0, -0.001, 0),
    },
    ButtonA = {
        meshId = "rbxassetid://12954884749",
        textureId = "rbxassetid://12954905146",
        offset = (CFrame.new(0.011, 0.014, -0.026)) * CFrame.Angles(0, 3.141592653589793, 0),
        moveOffset = CFrame.new(0, -0.005, 0),
    },
    ButtonB = {
        meshId = "rbxassetid://12954884464",
        textureId = "rbxassetid://12954905146",
        offset = (CFrame.new(-0.013, 0.015, -0.07)) * CFrame.Angles(0, 3.141592653589793, 0),
        moveOffset = CFrame.new(0, -0.005, 0),
    },
}
local LeftHand = Enum.UserCFrame.LeftHand
u14[LeftHand] = {
    Body = {
        meshId = "rbxassetid://12954878407",
        textureId = "rbxassetid://12954905425",
        offset = (CFrame.new(0, 0, 0)) * CFrame.Angles(0, 3.141592653589793, 0),
    },
    Grip = {
        meshId = "rbxassetid://12954878772",
        textureId = "rbxassetid://12954905425",
        offset = (CFrame.new(-0.015, -0.078, 0.005)) * CFrame.Angles(0, 3.141592653589793, 0),
        moveOffset = CFrame.new(0.0125, 0.005, 0.001),
    },
    Stick = {
        meshId = "rbxassetid://12954879211",
        textureId = "rbxassetid://12954905425",
        offset = (CFrame.new(-0.056, 0.027, -0.074)) * CFrame.Angles(0, 3.141592653589793, 0),
        moveOffset = CFrame.new(0, -0.001, 0),
    },
    Trigger = {
        meshId = "rbxassetid://12954878599",
        textureId = "rbxassetid://12954905425",
        offset = (CFrame.new(-0.014, -0.049, -0.131)) * CFrame.Angles(0, 3.141592653589793, 0),
    },
    MenuButton = {
        meshId = "rbxassetid://12954879390",
        textureId = "rbxassetid://12954905425",
        offset = (CFrame.new(-0.07, 0.017, -0.017)) * CFrame.Angles(0, 3.141592653589793, 0),
        moveOffset = CFrame.new(0, -0.001, 0),
    },
    ButtonX = {
        meshId = "rbxassetid://12954879064",
        textureId = "rbxassetid://12954905425",
        offset = (CFrame.new(-0.011, 0.013, -0.026)) * CFrame.Angles(0, 3.141592653589793, 0),
        moveOffset = CFrame.new(0, -0.005, 0),
    },
    ButtonY = {
        meshId = "rbxassetid://12954878913",
        textureId = "rbxassetid://12954905425",
        offset = (CFrame.new(0.013, 0.015, -0.07)) * CFrame.Angles(0, 3.141592653589793, 0),
        moveOffset = CFrame.new(0, -0.005, 0),
    },
}
local u243 = {
    [Enum.KeyCode.ButtonL1] = "Grip",
    [Enum.KeyCode.ButtonL2] = "Trigger",
    [Enum.KeyCode.ButtonL3] = "Stick",
    [Enum.KeyCode.ButtonR1] = "Grip",
    [Enum.KeyCode.ButtonR2] = "Trigger",
    [Enum.KeyCode.ButtonR3] = "Stick",
    [Enum.KeyCode.Thumbstick1] = "Stick",
    [Enum.KeyCode.Thumbstick2] = "Stick",
    [Enum.KeyCode.ButtonSelect] = "MenuButton",
    [Enum.KeyCode.ButtonStart] = "MenuButton",
    [Enum.KeyCode.ButtonA] = "ButtonA",
    [Enum.KeyCode.ButtonB] = "ButtonB",
    [Enum.KeyCode.ButtonX] = "ButtonX",
    [Enum.KeyCode.ButtonY] = "ButtonY",
}
local Granite = Enum.Material.Granite
local u273 = {}
u273.__index = u273

function u273.new(a1)
    -- Line: 119
    -- upvalues: u273 (val), Create (val), u14 (val), Granite (val), FIntVRTouchControllerTransparency (val)
    local v1, v2
    local v3 = setmetatable(
        {},
        u273
    )
    v3.userCFrame = a1
    v3.model = Create("Model")({Name = "TouchController", Archivable = false})
    v3.origin = Create("Part")({
        Name = "Origin",
        Anchored = true,
        Transparency = 1,
        Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806),
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Parent = v3.model,
    })
    v3.scale = 1
    v3.parts = {}

    for k, v in pairs(u14[a1]) do
        v1 = Vector3.new(0.03200000151991844, 0.03200000151991844, 0.03200000151991844)

        if v.scale then
            v1 = v1 * v.scale
        end

        v2 = Create("Part")({
            Anchored = true,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            Parent = v3.model,
            Name = k,
            Material = Granite,
            Size = v.size or Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806),
            CFrame = v3.origin.CFrame * v.offset,
            Transparency = FIntVRTouchControllerTransparency / 100,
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
            Part0 = v3.origin,
            Part1 = v2,
            C0 = v.offset,
        })

        v3.parts[k] = v2
    end

    v3.model.PrimaryPart = v3.origin

    return v3
end

function u273.setCFrame(a1, a2) -- Line: 183
    if a1.userCFrame == Enum.UserCFrame.RightHand then
        a1.model:SetPrimaryPartCFrame(a2 * CFrame.Angles(0.3490658503988659, 0, 0) * (CFrame.new(-0.03, 0.08, -0.06)))
        return
    end

    a1.model:SetPrimaryPartCFrame(a2 * CFrame.Angles(0.3490658503988659, 0, 0) * (CFrame.new(0.03, 0.08, -0.06)))
end

function u273.setCFrameAndScale(a1, a2, a3) -- Line: 191; upvalues: u14 (val)
    local v1 = if a1.userCFrame ~= Enum.UserCFrame.RightHand then -1 else 1
    a1.model:SetPrimaryPartCFrame(a2 * CFrame.Angles(0.3490658503988659, 0, 0) * (CFrame.new(-0.03 * a3 * v1, 0.08 * a3, -0.06 * a3)))

    if a1.scale ~= a3 then
        local Mesh, Weld, offset, v2, v3, v4
        a1.scale = a3
        local v5 = a1

        for k, v in pairs(u14[a1.userCFrame]) do
            v4 = v5.parts[k]

            if v4 then
                v2 = Vector3.new(0.03200000151991844, 0.03200000151991844, 0.03200000151991844)

                if v.scale then
                    v2 = v2 * v.scale
                end

                Mesh = v4:FindFirstChild("Mesh")
                Weld = v4:FindFirstChild("Weld")
                offset = v.offset
                v3 = (CFrame.new(offset.p * v5.scale)) * (offset - offset.p)
                v4.CFrame = v5.origin.CFrame * v3

                if Mesh then
                    Mesh.Scale = v2 * v5.scale
                end

                if Weld then
                    Weld.C0 = v3
                end
            end
        end
    end
end

function u273:setButtonState(a2, a3) -- Line: 224; upvalues: u14 (val)
    local v1 = u14[self.userCFrame][a2]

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

function u273:setTriggerState(a2) -- Line: 261; upvalues: u14 (val)
    local offset = u14[self.userCFrame].Trigger.offset
    local v1 = (CFrame.new(offset.p * self.scale)) * (offset - offset.p)
    local Trigger = self.parts.Trigger
    local Weld = Trigger:FindFirstChild("Weld")

    if Weld then
        local v2 = Vector3.new(0, 0.05000000074505806, 0.02500000037252903) * self.scale
        local v3 = a2 * 0.3490658503988659 + 0
        local v4 = v1 * CFrame.new(v2) * CFrame.Angles(v3, 0, 0)
            * CFrame.new(-v2)
        Trigger.CFrame = self.origin.CFrame * v4
        Weld.C0 = v4
    end
end

function u273:setStickState(a2) -- Line: 278; upvalues: u14 (val)
    local offset = u14[self.userCFrame].Stick.offset
    local v1 = (CFrame.new(offset.p * self.scale)) * (offset - offset.p)
    local Stick = self.parts.Stick
    local Weld = Stick:FindFirstChild("Weld")

    if Weld then
        local v2 = Vector3.new(-0.0007999999797903001, -0.026900000870227814, 0.0013000000035390258)
            * self.scale
        local v3 = a2.X * 0.3490658503988659 + 0
        local v4 = a2.Y * 0.3490658503988659 + 0
        local v5 = v1 * CFrame.new(v2) * CFrame.Angles(v4, 0, v3)
            * CFrame.new(-v2)
        Stick.CFrame = self.origin.CFrame * v5
        Weld.C0 = v5
    end
end

function u273:onInputPositionChanged(a2) -- Line: 296
    if self.userCFrame == Enum.UserCFrame.RightHand
        and a2.KeyCode == Enum.KeyCode.ButtonR2 then
        self:setTriggerState(a2.Position.Z)
        return
    end

    if self.userCFrame == Enum.UserCFrame.LeftHand
        and a2.KeyCode == Enum.KeyCode.ButtonL2 then
        self:setTriggerState(a2.Position.Z)
        return
    end

    if self.userCFrame == Enum.UserCFrame.RightHand
        and a2.KeyCode == Enum.KeyCode.Thumbstick2 then
        self:setStickState(a2.Position)
        return
    end

    if self.userCFrame == Enum.UserCFrame.LeftHand
        and a2.KeyCode == Enum.KeyCode.Thumbstick1 then
        self:setStickState(a2.Position)
    end
end

function u273:onButtonInputChanged(a2, a3) -- Line: 314; upvalues: u243 (val)
    local dispatch = 0

    while true do
        if dispatch < 9 then
            dispatch = if dispatch < 4 then
                if dispatch < 2 then
                    if dispatch < 1 then
                        if self.userCFrame ~= Enum.UserCFrame.LeftHand then 2 else 1
                    else
                        if a2.KeyCode == Enum.KeyCode.ButtonL1 then 16 else 2
                else
                    if dispatch < 3 then
                        if self.userCFrame ~= Enum.UserCFrame.RightHand then 4 else 3
                    else
                        if a2.KeyCode == Enum.KeyCode.ButtonR1 then 16 else 4
            else
                if dispatch < 6 then
                    if dispatch < 5 then
                        if self.userCFrame ~= Enum.UserCFrame.LeftHand then 6 else 5
                    else
                        if a2.KeyCode == Enum.KeyCode.ButtonL3 then 16 else 6
                else
                    if dispatch < 7 then
                        if self.userCFrame ~= Enum.UserCFrame.RightHand then 8 else 7
                    else
                        if dispatch < 8 then
                            if a2.KeyCode == Enum.KeyCode.ButtonR3 then 16 else 8
                        else
                            if self.userCFrame ~= Enum.UserCFrame.LeftHand then 10 else 9
        elseif dispatch < 13 then
            dispatch = if dispatch < 11 then
                if dispatch < 10 then
                    if a2.KeyCode == Enum.KeyCode.ButtonSelect then 16 else 10
                else
                    if self.userCFrame ~= Enum.UserCFrame.RightHand then 12 else 11
            else
                if dispatch < 12 then
                    if a2.KeyCode == Enum.KeyCode.ButtonStart then 16 else 12
                else
                    if a2.KeyCode == Enum.KeyCode.ButtonA then 16 else 13
        elseif dispatch < 15 then
            dispatch = if dispatch < 14 then
                if a2.KeyCode == Enum.KeyCode.ButtonB then 16 else 14
            else
                if a2.KeyCode == Enum.KeyCode.ButtonX then 16 else 15
        elseif dispatch < 16 then
            dispatch = if a2.KeyCode ~= Enum.KeyCode.ButtonY then 17 else 16
        else
            if not (dispatch < 17) then
                return
            end

            self:setButtonState(u243[a2.KeyCode], a3)

            dispatch = 17
        end
    end
end

function u273.onInputBegan(a1, a2) -- Line: 335
    a1:onButtonInputChanged(a2, true)
end

function u273.onInputChanged(a1, a2) -- Line: 339
    a1:onInputPositionChanged(a2)
end

function u273.onInputEnded(a1, a2) -- Line: 343
    a1:onInputPositionChanged(a2)
    a1:onButtonInputChanged(a2, false)
end

function u273.onTouchpadModeChanged(a1, a2, a3) -- Line: 348
end

function u273.destroy(a1) -- Line: 350
    a1.model:Destroy()
end

function u273.getButtonPart(a1, a2) -- Line: 354; upvalues: u243 (val)
    local v1 = u243[a2]

    if v1 then
        return a1.parts[v1]
    end

    return nil
end

return u273