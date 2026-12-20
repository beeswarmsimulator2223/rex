-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.GunnerSight
-- Decompile time: 17.66 ms

local v1 = {}
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local u11 = {2, 4, 8, 16}
local u16 = nil
local u17 = 0

function v1.init(a1) -- Line: 16; upvalues: u16 (ref), u17 (ref), UserInputService (val), u11 (val), RunService (val)
    local v1
    local CurrentCamera = workspace.CurrentCamera

    if u16 then
        pcall(u16, false)

        u16 = nil
    end

    u17 = u17 + 1
    local u47 = u17

    local function superseded() -- Line: 27; upvalues: u17 (upval), u47 (val), a1 (val)
        local v1 = true

        if u17 == u47 then
            v1 = not a1.Parent
        end

        return v1
    end

    shared.gunnerSightActive = false
    local u35 = nil

    for i = 1, 20 do
        v1 = true

        if u17 == u47 then
            v1 = not a1.Parent
        end

        if v1 then
            return
        end

        u35 = a1:FindFirstChild("GunnerSight", true)

        if u35 then
            break
        end

        task.wait(0.5)
    end

    local v2 = true

    if u17 == u47 then
        v2 = not a1.Parent
    end

    if v2 then
        return
    end

    if not u35 then
        warn("[GunnerSight] no GunnerSight part found anywhere under chassis; sight disabled")
        return
    end

    local Parent = script.Parent
    local ScopeGlass = Parent:WaitForChild("ScopeGlass", 5)
    local ScopeDecal = Parent:WaitForChild("ScopeDecal", 5)

    if ScopeGlass and ScopeDecal then
        local dispose, u123, u92
        v1 = true

        if u17 == u47 then
            v1 = not a1.Parent
        end

        if v1 then
            return
        end

        if not ScopeDecal:IsA("BasePart") then
            u92 = Instance.new("Part")
            u92.Name = "ScopeDecalPart"
            u92.Size = Vector3.new(1, 1, 0.05000000074505806)
            ScopeDecal:Clone().Parent = u92
        else
            u92 = ScopeDecal:Clone()
        end

        u92.Anchored = true
        u92.CanCollide = false
        u92.CanQuery = false
        u92.CanTouch = false
        u92.CollisionGroup = "1IGNORED"
        u92.Transparency = 1
        u92.Massless = true
        u92.Parent = u35

        if not ScopeGlass:IsA("BasePart") then
            u123 = Instance.new("Part")
            u123.Name = "ScopeGlassPart"
            u123.Size = Vector3.new(1, 1, 0)
            ScopeGlass:Clone().Parent = u123
        else
            u123 = ScopeGlass:Clone()
        end

        u123.Anchored = true
        u123.CanCollide = false
        u123.CanQuery = false
        u123.CanTouch = false
        u123.CollisionGroup = "1IGNORED"
        u123.Transparency = 1
        u123.Massless = true
        u123.Parent = u35
        local SurfaceGui = u123:FindFirstChildOfClass("SurfaceGui")

        if not SurfaceGui then
            SurfaceGui = Instance.new("SurfaceGui")
            SurfaceGui.Name = "sg"
            SurfaceGui.Face = Enum.NormalId.Back
            SurfaceGui.LightInfluence = 0
            SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
            SurfaceGui.CanvasSize = Vector2.new(1024, 1024)
            SurfaceGui.Parent = u123
        end

        SurfaceGui.Name = "sg"
        local ScopeImg = SurfaceGui:FindFirstChild("ScopeImg")

        if not ScopeImg then
            ScopeImg = Instance.new("ImageLabel")
            ScopeImg.Name = "ScopeImg"
            ScopeImg.BackgroundTransparency = 1
            ScopeImg.ImageColor3 = Color3.fromRGB(0, 0, 0)
            ScopeImg.Image = "rbxassetid://16972236562"
            ScopeImg.Size = UDim2.new(1, 0, 1, 0)
            ScopeImg.Parent = SurfaceGui
        end

        ScopeImg.ImageTransparency = 1
        shared.heliScopeSurface = SurfaceGui
        shared.heliScopeImg = ScopeImg
        local u184 = false
        local u185 = 1
        local u186 = 0
        local u187 = 0
        local u188 = nil

        local function seedSlewFromSightPart() -- Line: 130; upvalues: u35 (ref), u186 (ref), u187 (ref)
            local LookVector = u35.CFrame.LookVector
            u186 = math.atan2(-LookVector.X, -LookVector.Z)
            u187 = math.clamp(math.asin((math.clamp(LookVector.Y, -1, 1))), -1.4835298641951802, 1.4835298641951802)
        end

        local function setDecalFacesVisible(a1) -- Line: 136; upvalues: u92 (ref)
            for i, v in ipairs(u92:GetChildren()) do
                if v:IsA("Decal") or v:IsA("Texture") then
                    v.Transparency = if not a1 then 1 else 0
                end
            end
        end

        setDecalFacesVisible(false)

        local function setActive(a1)
            -- Line: 145
            -- upvalues: u184 (ref), setDecalFacesVisible (val), u35 (ref), u186 (ref), u187 (ref)
            -- upvalues: UserInputService (upval), CurrentCamera (val), u92 (ref), ScopeImg (ref)
            u184 = a1

            if shared.zoomed then
                shared.zoomed.Value = a1
            end

            shared.gunnerSightActive = a1

            if a1 then
                setDecalFacesVisible(true)

                local LookVector = u35.CFrame.LookVector
                u186 = math.atan2(-LookVector.X, -LookVector.Z)
                u187 = math.clamp(math.asin((math.clamp(LookVector.Y, -1, 1))), -1.4835298641951802, 1.4835298641951802)
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
                UserInputService.MouseIconEnabled = false

                return
            end

            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            UserInputService.MouseIconEnabled = false
            CurrentCamera.FieldOfView = 48
            CurrentCamera.CameraType = Enum.CameraType.Scriptable
            u92.Transparency = 1

            setDecalFacesVisible(false)

            ScopeImg.ImageTransparency = 1
        end

        local function setZoom(a1) -- Line: 169; upvalues: u185 (ref), u11 (upval)
            u185 = math.clamp(a1, 1, #u11)
        end

        local u216 = UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 173; upvalues: u188 (ref)
            if a2 then
                return
            end

            if a1.KeyCode == Enum.KeyCode.LeftShift then
                u188 = tick()
                task.delay(
                    0.2,
                    function() -- Line: 178; upvalues: u188 (upval)
                        if u188 then
                            u188 = nil
                        end
                    end
                )
            end
        end)
        local u222 = UserInputService.InputChanged:Connect(function(a1, a2)
            -- Line: 184
            -- upvalues: u184 (ref), u185 (ref), u11 (upval)
            if a2 or not u184 then
                return
            end

            if a1.UserInputType == Enum.UserInputType.MouseWheel then
                local v1 = if not (0 < a1.Position.Z) then -1 else 1
                u185 = math.clamp(u185 + v1, 1, #u11)
            end
        end)
        local u228 = UserInputService.InputEnded:Connect(function(a1)
            -- Line: 193
            -- upvalues: u188 (ref), setActive (val), u184 (ref)
            if a1.KeyCode ~= Enum.KeyCode.LeftShift then
                return
            end

            if u188 and tick() - u188 < 0.2 then
                u188 = nil
                setActive(not u184)
            end
        end)

        local function altHeld() -- Line: 201; upvalues: UserInputService (upval)
            return UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
                or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)
        end

        local u230 = {}

        local function guardMouse() -- Line: 207; upvalues: u184 (ref), UserInputService (upval)
            if not u184 then
                return
            end

            local v1 = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
                or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)

            if not v1
                and not _G.qonsoleshowing
                and not _G.settingsshowing
                and not _G.minimapshowing then
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
                UserInputService.MouseIconEnabled = false

                return
            end

            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            UserInputService.MouseIconEnabled = true
        end

        table.insert(u230, (RunService.RenderStepped:Connect(guardMouse)))
        table.insert(u230, (RunService.Heartbeat:Connect(guardMouse)))

        local u257 = "GunnerSight_" .. tostring((math.random(1, 1000000000)))
        RunService:BindToRenderStep(
            u257,
            Enum.RenderPriority.Camera.Value + 1,
            function()
                -- Line: 222
                -- upvalues: u184 (ref), a1 (val), u35 (ref), UserInputService (upval), CurrentCamera (val), u92 (ref)
                -- upvalues: setDecalFacesVisible (val), ScopeImg (ref), u11 (upval), u185 (ref), u186 (ref), u187 (ref)
                -- upvalues: u123 (ref)
                if not u184 then
                    return
                end

                if a1.Parent and u35.Parent then
                    local v1 = u11[u185]
                    local v2 = 48 / v1
                    CurrentCamera.CameraType = Enum.CameraType.Scriptable
                    CurrentCamera.FieldOfView = v2
                    local MouseDelta = UserInputService:GetMouseDelta()
                    local v3 = math.rad(0.25 / v1)
                    u186 = u186 - MouseDelta.X * v3
                    u187 = math.clamp(u187 - MouseDelta.Y * v3, -1.4835298641951802, 1.4835298641951802)
                    v3 = (CFrame.new(u35.Position)) * CFrame.fromOrientation(u187, u186, 0)
                    CurrentCamera.CFrame = v3
                    u92.Size = Vector3.new(0.26, 0.26, 0.3 * (50 / v2) ^ 0.7)
                    u92.Transparency = 0
                    u92.CFrame = v3
                    local v4 = math.clamp(2.5 - 48 / v2, 1, 2) * 1
                    u123.Size = Vector3.new(v4, v4, 0)
                    u123.CFrame = u92.CFrame * CFrame.new(0, 0, -0.3)
                    ScopeImg.ImageTransparency = 0

                    return
                end

                u184 = false

                if shared.zoomed then
                    shared.zoomed.Value = false
                end

                shared.gunnerSightActive = false
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
                UserInputService.MouseIconEnabled = false
                CurrentCamera.FieldOfView = 48
                CurrentCamera.CameraType = Enum.CameraType.Scriptable
                u92.Transparency = 1

                setDecalFacesVisible(false)

                ScopeImg.ImageTransparency = 1
            end
        )

        local u274 = nil
        local u275 = false

        function dispose(a1)
            -- Line: 256
            -- upvalues: u275 (ref), u16 (upval), dispose (val), u184 (ref), UserInputService (upval)
            -- upvalues: CurrentCamera (val), u92 (ref), setDecalFacesVisible (val), ScopeImg (ref), u216 (val)
            -- upvalues: u228 (val), u222 (val), u230 (val), RunService (upval), u257 (val), u274 (ref), u123 (ref)
            -- upvalues: SurfaceGui (ref)
            if u275 then
                return
            end

            u275 = true

            if u16 == dispose then
                u16 = nil
            end

            if u184 then
                u184 = false

                if shared.zoomed then
                    shared.zoomed.Value = false
                end

                shared.gunnerSightActive = false
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
                UserInputService.MouseIconEnabled = false
                CurrentCamera.FieldOfView = 48
                CurrentCamera.CameraType = Enum.CameraType.Scriptable
                u92.Transparency = 1

                setDecalFacesVisible(false)

                ScopeImg.ImageTransparency = 1
            end

            shared.gunnerSightActive = false
            u216:Disconnect()
            u228:Disconnect()
            u222:Disconnect()

            for i, v in ipairs(u230) do
                v:Disconnect()
            end

            local v1 = RunService
            pcall(RunService.UnbindFromRenderStep, v1, u257)

            if u274 then
                u274:Disconnect()
            end

            if u92 then
                u92:Destroy()
            end

            if u123 then
                u123:Destroy()
            end

            if shared.heliScopeSurface == SurfaceGui then
                shared.heliScopeSurface = nil
            end

            if shared.heliScopeImg == ScopeImg then
                shared.heliScopeImg = nil
            end

            if a1 then
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
                UserInputService.MouseIconEnabled = true
                CurrentCamera.CameraType = Enum.CameraType.Custom
            end
        end

        u16 = dispose
        u274 = (a1.AncestryChanged:Connect(function() -- Line: 285; upvalues: a1 (val), dispose (val)
            if not a1.Parent then
                dispose(true)
            end
        end))

        if not a1.Parent then
            dispose(true)
        end

        return
    end

    warn("[GunnerSight] ScopeGlass or ScopeDecal template missing under HeliHi")
end

return v1