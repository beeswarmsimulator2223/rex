-- Script path: game:GetService("ReplicatedStorage").PlayerModule.ControlModule.ClickToMoveDisplay
-- Decompile time: 24.60 ms

local v1 = {}
local u1 = "rbxasset://textures/ui/traildot.png"
local u2 = "rbxasset://textures/ui/waypoint.png"
local u3 = false
local u9 = UDim2.new(0, 42, 0, 50)
local u13 = Vector2.new(0, 0.5)
local u17 = Vector2.new(0, 1)
local u21 = Vector2.new(0, 0.5)
local u25 = Vector2.new(0.1, 0.5)
local u29 = Vector2.new(-0.1, 0.5)
local u33 = Vector2.new(1.5, 1.5)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer

local function CreateWaypointTemplates()
    -- Line: 43
    -- upvalues: u33 (ref), u3 (ref), u1 (ref), u9 (val), u13 (val), u2 (ref), u21 (val)
    local Part = Instance.new("Part")
    Part.Size = Vector3.new(1, 1, 1)
    Part.Anchored = true
    Part.CanCollide = false
    Part.Name = "TrailDot"
    Part.Transparency = 1
    local ImageHandleAdornment = Instance.new("ImageHandleAdornment")
    ImageHandleAdornment.Name = "TrailDotImage"
    ImageHandleAdornment.Size = u33
    ImageHandleAdornment.SizeRelativeOffset = Vector3.new(0, 0, -0.10000000149011612)
    ImageHandleAdornment.AlwaysOnTop = u3
    ImageHandleAdornment.Image = u1
    ImageHandleAdornment.Adornee = Part
    ImageHandleAdornment.Parent = Part
    local Part_2 = Instance.new("Part")
    Part_2.Size = Vector3.new(2, 2, 2)
    Part_2.Anchored = true
    Part_2.CanCollide = false
    Part_2.Name = "EndWaypoint"
    Part_2.Transparency = 1
    local ImageHandleAdornment_2 = Instance.new("ImageHandleAdornment")
    ImageHandleAdornment_2.Name = "TrailDotImage"
    ImageHandleAdornment_2.Size = u33
    ImageHandleAdornment_2.SizeRelativeOffset = Vector3.new(0, 0, -0.10000000149011612)
    ImageHandleAdornment_2.AlwaysOnTop = u3
    ImageHandleAdornment_2.Image = u1
    ImageHandleAdornment_2.Adornee = Part_2
    ImageHandleAdornment_2.Parent = Part_2
    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.Name = "EndWaypointBillboard"
    BillboardGui.Size = u9
    BillboardGui.LightInfluence = 0
    BillboardGui.SizeOffset = u13
    BillboardGui.AlwaysOnTop = true
    BillboardGui.Adornee = Part_2
    BillboardGui.Parent = Part_2
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Image = u2
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Size = UDim2.new(1, 0, 1, 0)
    ImageLabel.Parent = BillboardGui
    local Part_3 = Instance.new("Part")
    Part_3.Size = Vector3.new(2, 2, 2)
    Part_3.Anchored = true
    Part_3.CanCollide = false
    Part_3.Name = "FailureWaypoint"
    Part_3.Transparency = 1
    local v1 = Instance.new("ImageHandleAdornment")
    v1.Name = "TrailDotImage"
    v1.Size = u33
    v1.SizeRelativeOffset = Vector3.new(0, 0, -0.10000000149011612)
    v1.AlwaysOnTop = u3
    v1.Image = u1
    v1.Adornee = Part_3
    v1.Parent = Part_3
    v1 = Instance.new("BillboardGui")
    v1.Name = "FailureWaypointBillboard"
    v1.Size = u9
    v1.LightInfluence = 0
    v1.SizeOffset = u21
    v1.AlwaysOnTop = true
    v1.Adornee = Part_3
    v1.Parent = Part_3
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.new(0, 0, 0, 0)
    Frame.Position = UDim2.new(0.5, 0, 1, 0)
    Frame.Parent = v1
    v1 = Instance.new("ImageLabel")
    v1.Image = u2
    v1.BackgroundTransparency = 1
    v1.Position = UDim2.new(0, -u9.X.Offset / 2, 0, -u9.Y.Offset)
    v1.Size = u9
    v1.Parent = Frame

    return Part, Part_2, Part_3
end

local u57, u58, u59 = CreateWaypointTemplates()

local function getTrailDotParent() -- Line: 128; upvalues: Workspace (val)
    local CurrentCamera = Workspace.CurrentCamera
    local ClickToMoveDisplay = CurrentCamera:FindFirstChild("ClickToMoveDisplay")

    if not ClickToMoveDisplay then
        ClickToMoveDisplay = Instance.new("Model")
        ClickToMoveDisplay.Name = "ClickToMoveDisplay"
        ClickToMoveDisplay.Parent = CurrentCamera
    end

    return ClickToMoveDisplay
end

local function placePathWaypoint(a1, a2)
    -- Line: 139
    -- upvalues: Workspace (val), LocalPlayer (val)
    -- types: a2: vector
    local v1, v2, v3 = Workspace:FindPartOnRayWithIgnoreList(
        Ray.new(a2 + Vector3.new(0, 2.5, 0), (Vector3.new(0, -10, 0))),
        {Workspace.CurrentCamera, LocalPlayer.Character}
    )

    if v1 then
        a1.CFrame = CFrame.new(v2, v2 + v3)
        local CurrentCamera = Workspace.CurrentCamera
        local ClickToMoveDisplay = CurrentCamera:FindFirstChild("ClickToMoveDisplay")

        if not ClickToMoveDisplay then
            ClickToMoveDisplay = Instance.new("Model")
            ClickToMoveDisplay.Name = "ClickToMoveDisplay"
            ClickToMoveDisplay.Parent = CurrentCamera
        end

        a1.Parent = ClickToMoveDisplay
    end
end

local u62 = {}
u62.__index = u62

function u62:Destroy() -- Line: 154
    self.DisplayModel:Destroy()
end

function u62.NewDisplayModel(a1, a2) -- Line: 158; upvalues: u57 (ref), placePathWaypoint (val)
    local v1 = u57:Clone()
    placePathWaypoint(v1, a2)

    return v1
end

function u62.new(a1, a2) -- Line: 164; upvalues: u62 (val)
    local v1 = setmetatable(
        {},
        u62
    )
    v1.DisplayModel = v1:NewDisplayModel(a1)
    v1.ClosestWayPoint = a2

    return v1
end

local u66 = {}
u66.__index = u66

function u66:Destroy() -- Line: 176
    self.Destroyed = true
    self.Tween:Cancel()
    self.DisplayModel:Destroy()
end

function u66.NewDisplayModel(a1, a2) -- Line: 182; upvalues: u58 (ref), placePathWaypoint (val)
    local v1 = u58:Clone()
    placePathWaypoint(v1, a2)

    return v1
end

function u66:CreateTween() -- Line: 188; upvalues: TweenService (val), u17 (val)
    local v1 = TweenService:Create(
        self.DisplayModel.EndWaypointBillboard,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, -1, true),
        {SizeOffset = u17}
    )
    v1:Play()

    return v1
end

function u66:TweenInFrom(a2) -- Line: 199; upvalues: TweenService (val); types: self: table, a2: vector
    local v1 = a2 - self.DisplayModel.Position
    self.DisplayModel.EndWaypointBillboard.StudsOffset = Vector3.new(0, v1.Y, 0)
    local v2 = TweenService:Create(
        self.DisplayModel.EndWaypointBillboard,
        TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
        {StudsOffset = Vector3.new(0, 0, 0)}
    )

    v2:Play()

    return v2
end

function u66.new(a1, a2, a3) -- Line: 213; upvalues: u66 (val); types: a1: vector, a2: number?, a3: vector?
    local u6 = setmetatable(
        {},
        u66
    )
    u6.DisplayModel = u6:NewDisplayModel(a1)
    u6.Destroyed = false

    if not a3 or not (5 < (a3 - a1).magnitude) then
        u6.Tween = u6:CreateTween()
    else
        u6.Tween = u6:TweenInFrom(a3)
        coroutine.wrap(function() -- Line: 220; upvalues: u6 (val)
            u6.Tween.Completed:Wait()

            if not u6.Destroyed then
                u6.Tween = u6:CreateTween()
            end
        end)()
    end

    u6.ClosestWayPoint = a2

    return u6
end

local u72 = {}
u72.__index = u72

function u72:Hide() -- Line: 237
    self.DisplayModel.Parent = nil
end

function u72:Destroy() -- Line: 241
    self.DisplayModel:Destroy()
end

function u72.NewDisplayModel(a1, a2)
    -- Line: 245
    -- upvalues: u59 (ref), placePathWaypoint (val), Workspace (val), LocalPlayer (val)
    local v1 = u59:Clone()
    placePathWaypoint(v1, a2)

    local v2, v3, v4 = Workspace:FindPartOnRayWithIgnoreList(
        Ray.new(a2 + Vector3.new(0, 2.5, 0), (Vector3.new(0, -10, 0))),
        {Workspace.CurrentCamera, LocalPlayer.Character}
    )

    if v2 then
        v1.CFrame = CFrame.new(v3, v3 + v4)
        local CurrentCamera = Workspace.CurrentCamera
        local ClickToMoveDisplay = CurrentCamera:FindFirstChild("ClickToMoveDisplay")

        if not ClickToMoveDisplay then
            ClickToMoveDisplay = Instance.new("Model")
            ClickToMoveDisplay.Name = "ClickToMoveDisplay"
            ClickToMoveDisplay.Parent = CurrentCamera
        end

        v1.Parent = ClickToMoveDisplay
    end

    return v1
end

function u72:RunFailureTween() -- Line: 259; upvalues: TweenService (val), u25 (val), u29 (val), u21 (val)
    wait(0.125)

    local v1 = TweenInfo.new(0.0625, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    local v2 = TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard,
        v1,
        {SizeOffset = u25}
    )

    v2:Play()

    TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard.Frame,
        v1,
        {Rotation = 10}
    ):Play()

    v2.Completed:wait()

    local v3 = TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard,
        TweenInfo.new(0.125, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 3, true),
        {SizeOffset = u29}
    )
    v3:Play()

    v1 = TweenInfo.new(0.125, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 3, true)
    TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard.Frame.ImageLabel,
        v1,
        {ImageColor3 = Color3.new(0.75, 0.75, 0.75)}
    ):Play()

    TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard.Frame,
        v1,
        {Rotation = -10}
    ):Play()

    v3.Completed:wait()

    v1 = TweenInfo.new(0.0625, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    v3 = TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard,
        v1,
        {SizeOffset = u21}
    )

    v3:Play()

    TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard.Frame,
        v1,
        {Rotation = 0}
    ):Play()

    v3.Completed:wait()
    wait(0.125)
end

function u72.new(a1) -- Line: 305; upvalues: u72 (val)
    local v1 = setmetatable(
        {},
        u72
    )
    v1.DisplayModel = v1:NewDisplayModel(a1)

    return v1
end

local Animation = Instance.new("Animation")
Animation.AnimationId = "rbxassetid://2874840706"
local u82 = nil

local function getFailureAnimationTrack(a1) -- Line: 319; upvalues: u82 (ref), Animation (val)
    if a1 == nil then
        return u82
    end

    u82 = a1:LoadAnimation(Animation)
    u82.Priority = Enum.AnimationPriority.Action
    u82.Looped = false

    return u82
end

local function findPlayerHumanoid() -- Line: 329; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character

    if Character then
        return Character:FindFirstChildOfClass("Humanoid")
    end
end

local function createTrailDots(a1, a2) -- Line: 336; upvalues: u62 (val), u66 (val); types: a1: table, a2: vector
    local v1, v2
    local v3 = {}
    local v4 = 1
    local v5 = #a1 - 1

    for i = 1, v5 do
        v1 = (a1[i].Position - a1[#a1].Position).magnitude < 3
        v2 = false

        if i % 2 == 0 then
            v2 = not v1
        end

        if v2 then
            v3[v4] = (u62.new(a1[i].Position, i))
            v4 = v4 + 1
        end
    end

    table.insert(v3, (u66.new(a1[#a1].Position, #a1, a2)))

    v5 = {}
    v4 = 1

    for j = #v3, 1, -1 do
        v5[v4] = v3[j]
        v4 = v4 + 1
    end

    return v5
end

local function getTrailDotScale(a1, a2) -- Line: 361; types: a1: number, a2: userdata
    return a2 * (math.clamp(a1 - 10, 0, 90) / 90 * 1.5 + 1)
end

local u87 = 0

function v1.CreatePathDisplay(a1, a2)
    -- Line: 370
    -- upvalues: u87 (ref), createTrailDots (val), RunService (val), Workspace (val), u33 (ref)
    u87 = u87 + 1
    local u7 = createTrailDots(a1, a2)

    local function removePathBeforePoint(a1) -- Line: 374; upvalues: u7 (val)
        local v1

        for i = #u7, 1, -1 do
            v1 = u7[i]

            if not (v1.ClosestWayPoint <= a1) then
                break
            end

            v1:Destroy()

            u7[i] = nil
        end
    end

    local u11 = "ClickToMoveResizeTrail" .. u87

    RunService:BindToRenderStep(
        u11,
        Enum.RenderPriority.Camera.Value - 1,
        function() -- Line: 388; upvalues: u7 (val), RunService (upval), u11 (val), Workspace (upval), u33 (upval)
            local TrailDotImage, magnitude

            if #u7 == 0 then
                RunService:UnbindFromRenderStep(u11)
                return
            end

            local p = Workspace.CurrentCamera.CFrame.p
            local v1 = #u7

            for i = 1, v1 do
                TrailDotImage = u7[i].DisplayModel:FindFirstChild("TrailDotImage")

                if TrailDotImage then
                    magnitude = (u7[i].DisplayModel.Position - p).magnitude
                    TrailDotImage.Size = u33 * (math.clamp(magnitude - 10, 0, 90) / 90 * 1.5 + 1)
                end
            end
        end
    )

    return function() -- Line: 404; upvalues: removePathBeforePoint (val), a1 (val)
        removePathBeforePoint(#a1)
    end, removePathBeforePoint
end

local u89 = nil

function v1.DisplayFailureWaypoint(a1) -- Line: 412; upvalues: u89 (ref), u72 (val)
    if u89 then
        u89:Hide()
    end

    local u10 = u72.new(a1)
    u89 = u10

    coroutine.wrap(function() -- Line: 418; upvalues: u10 (ref)
        u10:RunFailureTween()
        u10:Destroy()

        u10 = nil
    end)()
end

function v1.CreateEndWaypoint(a1) -- Line: 425; upvalues: u66 (val)
    return u66.new(a1)
end

function v1.PlayFailureAnimation() -- Line: 429; upvalues: LocalPlayer (val), u82 (ref), Animation (val)
    local Character = LocalPlayer.Character
    local v1 = if not Character then nil else Character:FindFirstChildOfClass("Humanoid")

    if v1 then
        if v1 ~= nil then
            u82 = v1:LoadAnimation(Animation)
            u82.Priority = Enum.AnimationPriority.Action
            u82.Looped = false
        end

        u82:Play()
    end
end

function v1.CancelFailureAnimation() -- Line: 437; upvalues: u82 (ref)
    if u82 ~= nil and u82.IsPlaying then
        u82:Stop()
    end
end

function v1.SetWaypointTexture(a1)
    -- Line: 443
    -- upvalues: u1 (ref), u57 (ref), u58 (ref), u59 (ref), CreateWaypointTemplates (val)
    u1 = a1
    local v1, v2, v3 = CreateWaypointTemplates()
    u57 = v1
    u58 = v2
    u59 = v3
end

function v1.GetWaypointTexture() -- Line: 448; upvalues: u1 (ref)
    return u1
end

function v1.SetWaypointRadius(a1)
    -- Line: 452
    -- upvalues: u33 (ref), u57 (ref), u58 (ref), u59 (ref), CreateWaypointTemplates (val)
    u33 = Vector2.new(a1, a1)
    local v1, v2, v3 = CreateWaypointTemplates()
    u57 = v1
    u58 = v2
    u59 = v3
end

function v1.GetWaypointRadius() -- Line: 457; upvalues: u33 (ref)
    return u33.X
end

function v1.SetEndWaypointTexture(a1)
    -- Line: 461
    -- upvalues: u2 (ref), u57 (ref), u58 (ref), u59 (ref), CreateWaypointTemplates (val)
    u2 = a1
    local v1, v2, v3 = CreateWaypointTemplates()
    u57 = v1
    u58 = v2
    u59 = v3
end

function v1.GetEndWaypointTexture() -- Line: 466; upvalues: u2 (ref)
    return u2
end

function v1.SetWaypointsAlwaysOnTop(a1)
    -- Line: 470
    -- upvalues: u3 (ref), u57 (ref), u58 (ref), u59 (ref), CreateWaypointTemplates (val)
    u3 = a1
    local v1, v2, v3 = CreateWaypointTemplates()
    u57 = v1
    u58 = v2
    u59 = v3
end

function v1.GetWaypointsAlwaysOnTop() -- Line: 475; upvalues: u3 (ref)
    return u3
end

return v1