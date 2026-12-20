-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Gun["155mm XM297E2"].Config.GravityGun
-- Decompile time: 13.28 ms

local v1 = {}
local ContextActionService = game:GetService("ContextActionService")
local u6 = {}
local v2 = {
    id = "normal",
    action = "gravitygunnormal",
    label = "NORMAL",
    symbol = "~",
    colour = Color3.fromRGB(64, 223, 255),
}
local v3 = {
    id = "rigid",
    action = "gravitygunrigid",
    label = "RIGID",
    symbol = "■",
    rigid = true,
    colour = Color3.fromRGB(255, 176, 97),
}
local v4 = {
    id = "rotate",
    action = "gravitygunrotate",
    label = "ROTATE",
    symbol = "↻",
    rigid = true,
    turns = true,
    colour = Color3.fromRGB(96, 236, 122),
}
u6[1] = v2
u6[2] = v3
u6[3] = v4
local u25 = u6[1]
local u26 = u6[2]
local u27 = nil

local function guiModule() -- Line: 46; upvalues: u27 (ref)
    if u27 == nil then
        local GuiCreator = game.ReplicatedStorage.VehicleModuleScripts:FindFirstChild("GuiCreator")
        local success, err = pcall(require, GuiCreator)
        u27 = success
            and type(err) == "table" and not (type(err.gravitygunbar) ~= "function") and err
            or false
    end

    return u27 or nil
end

function v1.init(a1)
    -- Line: 55
    -- upvalues: u25 (val), u26 (val), ContextActionService (val), guiModule (val), u6 (val)
    local Attribute, __G
    local u1 = nil

    local function getRemote() -- Line: 58; upvalues: u1 (ref)
        u1 = u1 or game.ReplicatedStorage:FindFirstChild("GravityGrab")
        return u1
    end

    if not a1.gunModel then
        Attribute = 600
    else
        Attribute = a1.gunModel:GetAttribute("GrabRange")

        if not Attribute then
            Attribute = 600
        end
    end

    local gunModel = a1.gunModel and a1.gunModel:GetAttribute("GrabRigid") == false
    local u61 = nil
    local u21 = {
        holding = false,
        grabDistance = 0,
        holdOffset = Vector3.new(0, 0, 0),
        lastSend = 0,
        turns = 0,
        lastStep = 0,
        carryVel = Vector3.new(0, 0, 0),
    }
    u21.mode = gunModel and u25 or u26
    local u30 = RaycastParams.new()
    u30.FilterType = Enum.RaycastFilterType.Exclude

    local function aimRay() -- Line: 90
        local CurrentCamera = workspace.CurrentCamera
        local v1 = CurrentCamera:ViewportPointToRay(CurrentCamera.ViewportSize.X / 2, CurrentCamera.ViewportSize.Y / (if not shared.zoomed.Value then 3 else 2), 0)

        return CurrentCamera.CFrame.Position, v1.Direction, CurrentCamera.CFrame
    end

    local function carryPoint(a1, a2, a3) -- Line: 96; upvalues: u21 (val)
        return a1 + a2 * u21.grabDistance + a3:VectorToWorldSpace(u21.holdOffset)
    end

    local function onWheel(a1_2, a2, a3)
        -- Line: 100
        -- upvalues: u21 (val), a1 (val), ContextActionService (upval), Attribute (val)
        if u21.holding and a1.chassis and a1.chassis.Parent then
            local Z = a3.Position.Z

            if Z ~= 0 then
                if not u21.mode.turns then
                    u21.grabDistance = math.clamp(u21.grabDistance * 1.15 ^ Z, 25, Attribute)
                else
                    local v1 = u21
                    local turns = v1.turns
                    v1.turns = turns + (if not (Z > 0) then -1 else 1)
                end
            end

            return Enum.ContextActionResult.Sink
        end

        u21.release()
        ContextActionService:UnbindAction("GravityGunHoldDistance")

        return Enum.ContextActionResult.Pass
    end

    function u21.release() -- Line: 117; upvalues: u21 (val), ContextActionService (upval), u1 (ref)
        if u21.holding then
            ContextActionService:UnbindAction("GravityGunHoldDistance")

            local targetNode = u21.targetNode

            if targetNode
                and targetNode.Parent
                and not targetNode.Anchored
                and u21.carryVel.Magnitude < 25 then
                pcall(function() -- Line: 123; upvalues: targetNode (val)
                    targetNode.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    targetNode.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                end)
            end

            u21.holding = false
            u21.targetNode = nil
            u21.holdRot = nil
            u21.lastCarry = nil
            u21.holdOffset = Vector3.new(0, 0, 0)
            u21.carryVel = Vector3.new(0, 0, 0)
            u1 = u1 or game.ReplicatedStorage:FindFirstChild("GravityGrab")

            if u1 then
                u1:FireServer("release")
            end
        end
    end

    function u21.setmode(a1) -- Line: 140; upvalues: u21 (val), u61 (ref)
        if u21.mode == a1 then
            return
        end

        u21.release()

        u21.mode = a1

        if u61 then
            u61.setactive(a1)
        end
    end

    function u21.update(a1_2)
        -- Line: 151
        -- upvalues: u1 (ref), u21 (val), u30 (val), a1 (val), Attribute (val), ContextActionService (upval)
        -- upvalues: onWheel (val)
        local v1
        u1 = u1 or game.ReplicatedStorage:FindFirstChild("GravityGrab")

        if not u1 then
            return
        end

        if not a1_2 then
            u21.release()
            return
        end

        local CurrentCamera = workspace.CurrentCamera
        local v2 = CurrentCamera:ViewportPointToRay(CurrentCamera.ViewportSize.X / 2, CurrentCamera.ViewportSize.Y / (if not shared.zoomed.Value then 3 else 2), 0)
        local Position = CurrentCamera.CFrame.Position
        local Direction = v2.Direction
        local CFrame_2 = CurrentCamera.CFrame

        if u21.holding then
            v1 = Position + Direction * u21.grabDistance
                + CFrame_2:VectorToWorldSpace(u21.holdOffset)
            local targetNode = u21.targetNode

            if targetNode then
                if not targetNode.Parent or targetNode.Anchored then
                    u21.targetNode = nil
                else
                    local v3 = os.clock()

                    if u21.lastCarry and u21.lastStep < v3 then
                        u21.carryVel = u21.carryVel:Lerp((v1 - u21.lastCarry) / (v3 - u21.lastStep), 0.5)
                    end

                    u21.lastStep = v3
                    u21.lastCarry = v1
                    local v4 = u21.mode.turns
                        and (CFrame.new(v1))
                            * CFrame.Angles(0, math.rad(u21.turns * 15), 0)
                            * u21.holdRot
                        or u21.holdRot + v1
                    targetNode.CFrame = v4
                    targetNode.AssemblyLinearVelocity = u21.carryVel
                    targetNode.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                end
            end

            v2 = os.clock()

            if 0.05 <= v2 - u21.lastSend then
                u21.lastSend = v2
                u1:FireServer("move", v1)
            end

            return
        end

        u30.FilterDescendantsInstances = {
            a1.chassis,
            workspace:FindFirstChild("VehiclesSim"),
            workspace.Projectiles,
            workspace.CurrentCamera,
        }
        v1 = workspace:Raycast(Position, Direction * Attribute, u30)
        local Instance = v1 and v1.Instance

        if Instance and Instance:IsDescendantOf(workspace.Vehicles) and Instance:GetAttribute("Owner") then
            local Parent = Instance

            while Parent.Parent do
                if Parent.Parent == workspace.Vehicles then
                    break
                end

                Parent = Parent.Parent
            end

            local HullNode = not (Parent.Parent ~= workspace.Vehicles)
                and Parent:FindFirstChild("HullNode")
                or nil
            u21.holding = true
            u21.lastSend = 0
            u21.turns = 0
            local Position_2 = HullNode and HullNode.Position or v1.Position
            u21.grabDistance = math.clamp((Position_2 - Position):Dot(Direction), 25, Attribute)
            u21.holdOffset = CFrame_2:VectorToObjectSpace(Position_2 - (Position + Direction * u21.grabDistance))
            u21.lastCarry = Position + Direction * u21.grabDistance
                + CFrame_2:VectorToWorldSpace(u21.holdOffset)
            u21.lastStep = os.clock()
            u21.carryVel = Vector3.new(0, 0, 0)

            ContextActionService:BindActionAtPriority("GravityGunHoldDistance", onWheel, false, Enum.ContextActionPriority.High.Value, Enum.UserInputType.MouseWheel)

            if u21.mode.rigid and HullNode then
                u21.targetNode = HullNode
                u21.holdRot = HullNode.CFrame.Rotation
            end

            u1:FireServer("grab", Instance, a1.gunBrick, if not u21.mode.rigid then "normal" else "rigid")
        end
    end

    local function alive() -- Line: 226; upvalues: a1 (val)
        return a1.chassis
            and a1.chassis.Parent and not a1.chassis:GetAttribute("Dead")
    end

    local v1 = guiModule()

    if v1 then
        u61 = v1.gravitygunbar(
            u6,
            u21.mode,
            function(a1_2) -- Line: 230; upvalues: a1 (val), u21 (val)
                local chassis = a1.chassis
                    and a1.chassis.Parent and not a1.chassis:GetAttribute("Dead")

                if chassis then
                    u21.setmode(a1_2)
                end
            end
        )
    end

    for i, v in ipairs(u6) do
        __G = _G

        __G[v.action] = function() -- Line: 243; upvalues: v (val), a1 (val), u21 (val)
            local chassis = a1.chassis
                and a1.chassis.Parent and not a1.chassis:GetAttribute("Dead")

            if chassis then
                u21.setmode(v)
            end
        end
    end

    v1 = {}

    local function teardown() -- Line: 250; upvalues: u61 (ref), u6 (upval)
        if u61 then
            u61.destroy()

            u61 = nil
        end

        for i, v in ipairs(u6) do
            _G[v.action] = nil
        end
    end

    table.insert(
        v1,
        (a1.chassis.Destroying:Connect(function() -- Line: 261; upvalues: u21 (val), u61 (ref), u6 (upval)
            u21.release()

            if u61 then
                u61.destroy()

                u61 = nil
            end

            for i, v in ipairs(u6) do
                _G[v.action] = nil
            end
        end))
    )

    if shared.gunConns then
        for i2, i3 in ipairs(v1) do
            table.insert(shared.gunConns, i3)
        end
    end

    shared.clearGravityGunHint = teardown

    return u21
end

return v1