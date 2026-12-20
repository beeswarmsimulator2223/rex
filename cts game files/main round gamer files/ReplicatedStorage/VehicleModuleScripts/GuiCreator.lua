-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.GuiCreator
-- Decompile time: 1708.76 ms

local __real_registers = {}
local u0 = {}
local Debris = game:GetService("Debris")
local Inputs = require(game.ReplicatedStorage.VehicleModuleScripts.Inputs)
local ViewportHud = require(game.ReplicatedStorage.VehicleModuleScripts.ViewportHud)
local UserInputService = game:GetService("UserInputService")
local GamepadService = game:GetService("GamepadService")
local LocalPlayer = game.Players.LocalPlayer
local ReplicatedStorage = game.ReplicatedStorage
local ClientInputHandler = ReplicatedStorage:WaitForChild("ClientInputHandler")
local u38 = Color3.fromRGB()
local Notification = require(game.ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (LocalPlayer.PlayerGui:WaitForChild("Notifications")):WaitForChild("Notifications")
local select = ReplicatedStorage.VehicleModuleScripts:WaitForChild("select")

local function playSelectSound() -- Line: 22; upvalues: select (val), Debris (val)
    local v1 = select:Clone()
    v1.Parent = game.SoundService

    v1:Play()
    Debris:AddItem(v1, 1)
end

local CollectionService = game:GetService("CollectionService")

function u0.applyTimeTrialHide(a1) -- Line: 32
    if a1 and a1.Parent then
        local v1 = workspace:GetAttribute("timetrialactive") == true

        if a1:IsA("LayerCollector") then
            a1.Enabled = not v1
            return
        end

        a1.Visible = not v1
    end
end

function u0.refreshTimeTrialHide() -- Line: 44; upvalues: CollectionService (val), u0 (val)
    for i, v in ipairs(CollectionService:GetTagged("timetrialhide")) do
        u0.applyTimeTrialHide(v)
    end
end

if not _G.timetrialHideConn then
    __real_registers[2] = _G
    __real_registers[2].timetrialHideConn = (workspace:GetAttributeChangedSignal("timetrialactive")):Connect(u0.refreshTimeTrialHide)
end

local function wireButton(a1) -- Line: 55; upvalues: playSelectSound (val)
    a1.MouseButton1Down:Connect(playSelectSound)
    return a1
end

local u83 = {
    Sight = true,
    Thermals = true,
    NightVision = true,
    XRay = true,
    Binos = true,
    HullAim = true,
}
local u87 = UDim.new(1, 0)
local u92 = Color3.fromRGB(150, 150, 150)
local keysHidden = nil

local function v3() -- Line: 68; upvalues: keysHidden (ref)
    if keysHidden() then
        return 0
    end

    return 0.38
end

local function barCorner() -- Line: 72; upvalues: ReplicatedStorage (val)
    local gui = ReplicatedStorage:FindFirstChild("gui")
    local bar = gui and gui:FindFirstChild("bar")
    local v1 = bar and bar:FindFirstChild("style")
    local Attribute = v1 and v1:GetAttribute("corner")

    if typeof(Attribute) == "UDim" then
        return Attribute
    end

    return (UDim.new(0, 3))
end

local function setCorner(a1, a2) -- Line: 80
    local barcorner = a1:FindFirstChild("barcorner")

    if not a2 then
        if barcorner then
            barcorner:Destroy()
        end

        return
    end

    if not barcorner then
        barcorner = Instance.new("UICorner")
        barcorner.Name = "barcorner"
        barcorner.Parent = a1
    end

    barcorner.CornerRadius = a2
end

local function fitKeyTab(a1) -- Line: 96; upvalues: barCorner (val)
    if a1.Parent and not a1:GetAttribute("barRound") then
        local key = a1:FindFirstChild("key")
        local Visible = false

        if key ~= nil then
            Visible = key.Visible
        end

        local v1 = a1:FindFirstChild("keyoutline")

        if v1 then
            v1.Position = UDim2.fromScale(0, if not Visible then 0 else -0.38)
            v1.Size = UDim2.fromScale(1, if not Visible then 1 else 1.38)
        end

        v1 = a1:FindFirstChild("tabshade")

        if v1 then
            v1.Visible = Visible
        end

        v1 = if not Visible then barCorner() else nil
        local barcorner = a1:FindFirstChild("barcorner")

        if v1 then
            if not barcorner then
                barcorner = Instance.new("UICorner")
                barcorner.Name = "barcorner"
                barcorner.Parent = a1
            end

            barcorner.CornerRadius = v1
        elseif barcorner then
            barcorner:Destroy()
        end

        local LoadingBar = a1:FindFirstChild("LoadingBar")

        if LoadingBar then
            local barcorner_2 = LoadingBar:FindFirstChild("barcorner")

            if v1 then
                if not barcorner_2 then
                    barcorner_2 = Instance.new("UICorner")
                    barcorner_2.Name = "barcorner"
                    barcorner_2.Parent = LoadingBar
                end

                barcorner_2.CornerRadius = v1
            elseif barcorner_2 then
                barcorner_2:Destroy()
            end
        end
    end
end

local function tileText(a1) -- Line: 119
    local textshell = a1:FindFirstChild("textshell")

    if textshell and not textshell:FindFirstChild("barleft") then
        textshell.TextXAlignment = Enum.TextXAlignment.Left
        local UIPadding = Instance.new("UIPadding")
        UIPadding.Name = "barleft"
        UIPadding.PaddingLeft = UDim.new(0.07, 0)
        UIPadding.Parent = textshell
    end
end

local function squareButton(a1) -- Line: 131; upvalues: tileText (val), fitKeyTab (val)
    if not a1:FindFirstChildOfClass("UIAspectRatioConstraint") then
        local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
        UIAspectRatioConstraint.AspectRatio = 1
        UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
        UIAspectRatioConstraint.Parent = a1
    end

    if not a1:FindFirstChild("tabshade") then
        local Frame = Instance.new("Frame")
        Frame.Name = "tabshade"
        Frame.BorderSizePixel = 0

        Frame:AddTag("bar-tabshade")

        Frame.Parent = a1
    end

    a1:AddTag("bar-tile")
    task.defer(tileText, a1)
    task.defer(fitKeyTab, a1)

    return a1
end

local u104 = setmetatable(
    {},
    {__mode = "k"}
)

local function v4() -- Line: 153; upvalues: u104 (val)
    for k, v in pairs(u104) do
        if k.Parent then
            v()
        end
    end
end

local function rowShade(a1, a2, a3) -- Line: 161; upvalues: keysHidden (ref), u104 (val), ViewportHud (val)
    local Parent = a1.Parent and a1.Parent:FindFirstChild(a1.Name .. "Shade")

    if Parent then
        Parent:Destroy()
    end

    local Frame = Instance.new("Frame")
    Frame.Name = a1.Name .. "Shade"
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.ZIndex = -5

    Frame:AddTag("bar-plate")

    local function place() -- Line: 174; upvalues: a2 (val), a1 (val), Frame (val), a3 (val), keysHidden (upval)
        local AbsoluteContentSize = a2.AbsoluteContentSize
        local Visible = a1.Visible

        if Visible then
            Visible = false

            if a1.Parent ~= nil then
                Visible = false

                if 1 < AbsoluteContentSize.X then
                    Visible = 1 < AbsoluteContentSize.Y
                end
            end
        end

        Frame.Visible = Visible

        if not Visible then
            return
        end

        local v1 = math.round(AbsoluteContentSize.Y * (a3 or (if not keysHidden() then 0.38 else 0)))
        local AbsolutePosition = a1.Parent.AbsolutePosition
        local AbsolutePosition_2 = a1.AbsolutePosition
        local AbsoluteSize = a1.AbsoluteSize
        Frame.Position = UDim2.fromOffset(math.round(AbsolutePosition_2.X - AbsolutePosition.X + (AbsoluteSize.X - AbsoluteContentSize.X) / 2), math.round(AbsolutePosition_2.Y - AbsolutePosition.Y + (AbsoluteSize.Y - AbsoluteContentSize.Y) / 2) - v1)
        Frame.Size = UDim2.fromOffset(math.round(AbsoluteContentSize.X), math.round(AbsoluteContentSize.Y) + v1)
    end

    place()

    Frame.Parent = a1.Parent
    u104[Frame] = place

    ;(a2:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(place)
    ;(a1:GetPropertyChangedSignal("AbsolutePosition")):Connect(place)
    ;(a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(place)
    ;(a1:GetPropertyChangedSignal("Visible")):Connect(place)

    a1.Destroying:Connect(function() -- Line: 195; upvalues: Frame (val)
        Frame:Destroy()
    end)

    ViewportHud.watchBlock(Frame)

    return Frame
end

ViewportHud.setBarBlocks(function() -- Line: 202; upvalues: LocalPlayer (val)
    local u58 = {}
    local SSG = LocalPlayer.PlayerGui:FindFirstChild("SSG")

    if SSG and SSG.Enabled then
        local function add(a1) -- Line: 208; upvalues: u58 (val)
            if a1:IsA("GuiObject") and a1.Visible then
                local AbsolutePosition = a1.AbsolutePosition
                local AbsoluteSize = a1.AbsoluteSize

                if 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
                    table.insert(
                        u58,
                        {
                            AbsolutePosition.X,
                            AbsolutePosition.Y,
                            AbsolutePosition.X + AbsoluteSize.X,
                            AbsolutePosition.Y + AbsoluteSize.Y,
                        }
                    )
                end
            end
        end

        for i, v in ipairs(SSG:GetChildren()) do
            if v:IsA("GuiObject") and v.Visible then
                if v:HasTag("bar-plate") then
                    add(v)
                elseif not SSG:FindFirstChild(v.Name .. "Shade") then
                    for i2, i3 in ipairs(v:GetChildren()) do
                        add(i3)
                    end
                end
            end
        end

        return u58
    end

    return u58
end)

local u113 = {
    "Wall",
    "Small Barricade",
    "Tank Trap",
    "67 Wall",
    "Platform",
    "Ramp",
    "Large Platform",
    "Large Ramp",
    "Tall Ramp",
    "Large Ramp Corner",
    "Tall Ramp Corner",
    "Tall Ramp Inner Corner",
    "Large Ramp Edge",
    "Large Ramp Edge 2",
    "Tall Ramp Edge",
    "Tall Ramp Edge 2",
    "Floor Corner",
    "Turret",
    "AmmoCrate",
    "HealthCrate",
}

local function u134() -- Line: 257
end

local applyAutoFlex = nil

local function v5() -- Line: 262
    local UserInputService = game:GetService("UserInputService")
    return UserInputService.TouchEnabled
        and (not UserInputService.MouseEnabled or game:GetService("RunService"):IsStudio())
end

local function v6() -- Line: 269
    local UserInputService = game:GetService("UserInputService")
    return UserInputService.GamepadEnabled
        and (not UserInputService.MouseEnabled and not UserInputService.TouchEnabled
            or game:GetService("RunService"):IsStudio())
end

function shared.padBuildOwnsTrigger() -- Line: 277
    local UserInputService = game:GetService("UserInputService")
    local GamepadEnabled = UserInputService.GamepadEnabled
        and (not UserInputService.MouseEnabled and not UserInputService.TouchEnabled
            or game:GetService("RunService"):IsStudio())

    if GamepadEnabled then
        GamepadEnabled = true

        if shared.placingArmed ~= true then
            GamepadEnabled = shared.structureToolActive == true
        end
    end

    return GamepadEnabled
end

local function placementAim() -- Line: 283; upvalues: GamepadService (val)
    local v1
    local CFrame_2 = workspace.CurrentCamera.CFrame
    local UserInputService = game:GetService("UserInputService")

    if shared.lAltPressed and UserInputService.MouseEnabled then
        local MouseLocation = UserInputService:GetMouseLocation()
        v1 = workspace.CurrentCamera:ViewportPointToRay(MouseLocation.X, MouseLocation.Y, 0)

        return (CFrame.new(v1.Origin, v1.Origin + v1.Direction)), v1.Origin
    end

    if GamepadService.GamepadCursorEnabled then
        local MouseLocation_2 = UserInputService:GetMouseLocation()
        v1 = workspace.CurrentCamera:ViewportPointToRay(MouseLocation_2.X, MouseLocation_2.Y, 0)

        return (CFrame.new(v1.Origin, v1.Origin + v1.Direction)), v1.Origin
    end

    if _G.freeplaceenabled then
        local v2 = game:GetService("UserInputService")
        local TouchEnabled = v2.TouchEnabled
            and (not v2.MouseEnabled or game:GetService("RunService"):IsStudio())

        if TouchEnabled and shared.freeplaceAimPoint then
            local freeplaceAimPoint = shared.freeplaceAimPoint
            v1 = workspace.CurrentCamera:ViewportPointToRay(freeplaceAimPoint.X, freeplaceAimPoint.Y, 0)

            return (CFrame.new(v1.Origin, v1.Origin + v1.Direction)), v1.Origin
        end
    end

    return CFrame_2, CFrame_2.Position + Vector3.new(0, 8, 0)
end

local function v7(a1, a2) -- Line: 312; upvalues: GamepadService (val), LocalPlayer (val)
    if not shared.lAltPressed and not GamepadService.GamepadCursorEnabled then
        return false
    end

    for i, v in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(a1, a2)) do
        if v.Active then
            return true
        end
    end

    return false
end

local function v8() -- Line: 326
    local TouchEnabled = false

    if _G.freeplaceenabled == true then
        local UserInputService = game:GetService("UserInputService")
        TouchEnabled = UserInputService.TouchEnabled
            and (not UserInputService.MouseEnabled or game:GetService("RunService"):IsStudio())
            and shared.placingArmed == true
    end

    return TouchEnabled
end

local function bindBuildCursor(a1) -- Line: 332; upvalues: GamepadService (val)
    local u1 = 0
    local __G = _G

    function __G.buildcursor() -- Line: 336; upvalues: u1 (ref), GamepadService (upval), a1 (val)
        local UserInputService = game:GetService("UserInputService")
        local GamepadEnabled = UserInputService.GamepadEnabled
            and (not UserInputService.MouseEnabled and not UserInputService.TouchEnabled
                or game:GetService("RunService"):IsStudio())

        if not GamepadEnabled then
            return
        end

        local v1 = os.clock()

        if v1 - u1 < 0.2 then
            return
        end

        u1 = v1

        if GamepadService.GamepadCursorEnabled then
            pcall(function() -- Line: 351; upvalues: GamepadService (upval)
                GamepadService:DisableGamepadCursor()
            end)
            return
        end

        if a1 and a1.Parent then
            pcall(function() -- Line: 362; upvalues: GamepadService (upval)
                GamepadService:EnableGamepadCursor(nil)
            end)
        end
    end

    if shared.buildCursorPadConn then
        shared.buildCursorPadConn:Disconnect()
    end

    local _shared = shared
    _shared.buildCursorPadConn = (game:GetService("UserInputService")).InputBegan:Connect(function(a1)
        -- Line: 371
        -- upvalues: GamepadService (upval)
        if a1.UserInputType.Name:match("^Gamepad")
            and a1.KeyCode == Enum.KeyCode.DPadUp
            and GamepadService.GamepadCursorEnabled
            and _G.buildcursor then
            _G.buildcursor()
        end
    end)

    table.insert(shared.turretConns, shared.buildCursorPadConn)
end

local function v9(a1) -- Line: 383; types: a1: string
    local v1 = rawget(_G, "getKeybind")

    if type(v1) == "function" then
        local success, err = pcall(v1, a1)

        if success and err ~= nil then
            return (tostring(err))
        end
    end

    return ""
end

local u147 = {}
__real_registers[3] = ReplicatedStorage:FindFirstChild("keycaps")
local gui = __real_registers[3]

if gui then
    gui = ReplicatedStorage:FindFirstChild("gui")

    if gui then
        gui = ReplicatedStorage.gui:FindFirstChild("keys")

        if gui then
            gui = require(__real_registers[3])
        end
    end
end

if gui then
    task.spawn(gui.start)
end

local function paintOutline(a1) -- Line: 401; upvalues: u92 (val)
    local UIStroke = a1:FindFirstChildOfClass("UIStroke")
    local keyoutline = a1:FindFirstChild("keyoutline")
    local UIStroke_2 = keyoutline and keyoutline:FindFirstChildOfClass("UIStroke")

    if UIStroke and UIStroke_2 then
        local v1 = false

        if a1:GetAttribute("barRound") == true then
            v1 = true

            if not (UIStroke.Thickness <= 0) then
                v1 = 1 <= UIStroke.Transparency
            end
        end

        UIStroke_2.Thickness = if not v1 then UIStroke.Thickness else 1
        UIStroke_2.Color = if not v1 then UIStroke.Color else u92
        UIStroke_2.Transparency = if not v1 then UIStroke.Transparency else 0
    end
end

local function keyOutline(a1) -- Line: 414; upvalues: paintOutline (val)
    local UIStroke = a1:FindFirstChildOfClass("UIStroke")

    if UIStroke and not a1:FindFirstChild("keyoutline") then
        local Frame = Instance.new("Frame")
        Frame.Name = "keyoutline"
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0
        Frame.Position = UDim2.new(0, 0, -0.38, 0)
        Frame.Size = UDim2.new(1, 0, 1.38, 0)
        Frame.ZIndex = 3

        Frame:AddTag("bar-outline")

        local UIStroke_2 = Instance.new("UIStroke")
        UIStroke_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke_2.Parent = Frame
        UIStroke.Enabled = false
        Frame.Parent = a1

        local function mirror() -- Line: 432; upvalues: paintOutline (upval), a1 (val)
            paintOutline(a1)
        end

        paintOutline(a1)

        for i, v in ipairs({"Thickness", "Color", "Transparency"}) do
            (UIStroke:GetPropertyChangedSignal(v)):Connect(mirror)
        end

        ;(a1:GetAttributeChangedSignal("barRound")):Connect(mirror)
    end
end

do
    local u176 = setmetatable(
        {},
        {__mode = "k"}
    )

    local function fillCut(a1) -- Line: 444
        if a1 <= 0.002 then
            return NumberSequence.new(1)
        end

        if a1 >= 0.998 then
            return NumberSequence.new(0)
        end

        local v1 = 1 - a1

        return NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(v1, 1),
            NumberSequenceKeypoint.new(v1 + 0.001, 0),
            (NumberSequenceKeypoint.new(1, 0)),
        })
    end

    local function roundFill(a1, a2, a3) -- Line: 459; upvalues: u87 (val), fillCut (val)
        local Frame = Instance.new("Frame")
        Frame.Name = "roundfill"
        Frame.BorderSizePixel = 0
        Frame.Size = UDim2.fromScale(1, 1)
        Frame.ZIndex = a2.ZIndex
        local v1 = u87
        local barcorner = Frame:FindFirstChild("barcorner")

        if v1 then
            if not barcorner then
                barcorner = Instance.new("UICorner")
                barcorner.Name = "barcorner"
                barcorner.Parent = Frame
            end

            barcorner.CornerRadius = v1
        elseif barcorner then
            barcorner:Destroy()
        end

        local UIGradient = Instance.new("UIGradient")
        UIGradient.Rotation = 90
        UIGradient.Parent = Frame
        Frame.BackgroundColor3 = a2.BackgroundColor3
        Frame.BackgroundTransparency = a2.BackgroundTransparency
        UIGradient.Transparency = fillCut((math.clamp(a2.Size.Y.Scale, 0, 1)))

        for i, v in ipairs({"Size", "BackgroundColor3", "BackgroundTransparency"}) do
            table.insert(
                a3.conns,
                ((a2:GetPropertyChangedSignal(v)):Connect(function()
                    -- Line: 469
                    -- upvalues: Frame (val), a2 (val), UIGradient (val), fillCut (upval)
                    Frame.BackgroundColor3 = a2.BackgroundColor3
                    Frame.BackgroundTransparency = a2.BackgroundTransparency
                    UIGradient.Transparency = fillCut((math.clamp(a2.Size.Y.Scale, 0, 1)))
                end))
            )
        end

        a3.loading = a2.Visible
        a2.Visible = false
        Frame.Parent = a1
    end

    local function countColumn(a1) -- Line: 483
        local UIListLayout

        for i, v in ipairs(a1:GetChildren()) do
            UIListLayout = v:IsA("Frame") and v:FindFirstChildOfClass("UIListLayout")

            if UIListLayout and UIListLayout.FillDirection == Enum.FillDirection.Vertical then
                return v, UIListLayout
            end
        end

        return nil, nil
    end

    function u0.roundTile(a1, a2)
        -- Line: 493
        -- upvalues: u176 (val), u87 (val), keyOutline (val), paintOutline (val), countColumn (val), roundFill (val)
        -- upvalues: fitKeyTab (val)
        local v1 = a2 == true

        if a1 then
            local v2 = a1:GetAttribute("barRound") == true

            if v2 ~= v1 then
                local v3

                if not v1 then
                    v2 = u176[a1] or {conns = {}, hidden = {}}
                    u176[a1] = nil

                    for i, v in ipairs(v2.conns) do
                        v:Disconnect()
                    end

                    local roundfill = a1:FindFirstChild("roundfill")

                    if roundfill then
                        roundfill:Destroy()
                    end

                    local LoadingBar_2 = a1:FindFirstChild("LoadingBar")

                    if LoadingBar_2 and v2.loading ~= nil then
                        LoadingBar_2.Visible = v2.loading
                    end

                    if v2.column then
                        v2.column[1].Position = v2.column[2]
                        v2.column[3].VerticalAlignment = v2.column[4]
                    end

                    if v2.qty then
                        v2.qty[1].TextXAlignment = v2.qty[2]
                    end

                    if v2.img then
                        v3 = v2.img[1]
                        v3.AnchorPoint = v2.img[2]
                        v3.Position = v2.img[3]
                        v3.Size = v2.img[4]
                    end

                    for i2, j in v2.hidden do
                        i2.Visible = j
                    end

                    local keyoutline_2 = a1:FindFirstChild("keyoutline")

                    if keyoutline_2 then
                        local barcorner_3 = keyoutline_2:FindFirstChild("barcorner")

                        if barcorner_3 then
                            barcorner_3:Destroy()
                        end
                    end

                    local barcorner_4 = a1:FindFirstChild("barcorner")

                    if barcorner_4 then
                        barcorner_4:Destroy()
                    end

                    if v2.tagged then
                        a1:AddTag("bar-tile")
                    end

                    a1:SetAttribute("barRound", nil)
                    paintOutline(a1)
                    fitKeyTab(a1)

                    return
                end

                v2 = {conns = {}, tagged = a1:HasTag("bar-tile")}
                v2.hidden = {}
                u176[a1] = v2

                a1:SetAttribute("barRound", true)
                a1:RemoveTag("bar-tile")

                v3 = u87
                local barcorner = a1:FindFirstChild("barcorner")

                if v3 then
                    if not barcorner then
                        barcorner = Instance.new("UICorner")
                        barcorner.Name = "barcorner"
                        barcorner.Parent = a1
                    end

                    barcorner.CornerRadius = v3
                elseif barcorner then
                    barcorner:Destroy()
                end

                keyOutline(a1)

                local keyoutline = a1:FindFirstChild("keyoutline")

                if keyoutline then
                    keyoutline.Position = UDim2.new()
                    keyoutline.Size = UDim2.fromScale(1, 1)
                    local v4 = u87
                    local barcorner_2 = keyoutline:FindFirstChild("barcorner")

                    if v4 then
                        if not barcorner_2 then
                            barcorner_2 = Instance.new("UICorner")
                            barcorner_2.Name = "barcorner"
                            barcorner_2.Parent = keyoutline
                        end

                        barcorner_2.CornerRadius = v4
                    elseif barcorner_2 then
                        barcorner_2:Destroy()
                    end
                end

                paintOutline(a1)

                for i3, k in ipairs({"key", "textshell", "tabshade"}) do
                    v3 = a1:FindFirstChild(k)

                    if v3 and v3:IsA("GuiObject") then
                        v2.hidden[v3] = v3.Visible
                        v3.Visible = false
                    end
                end

                local img = a1:FindFirstChild("img")

                if img and img:IsA("GuiObject") then
                    v2.img = {img, img.AnchorPoint, img.Position, img.Size}
                    img.AnchorPoint = Vector2.new(0.5, 0.5)
                    img.Position = UDim2.fromScale(0.5, 0.5)
                    img.Size = UDim2.fromScale(0.64, 0.64)
                end

                local Qty = a1:FindFirstChild("Qty")

                if Qty and Qty:IsA("TextLabel") then
                    v2.qty = {Qty, Qty.TextXAlignment}
                    Qty.TextXAlignment = Enum.TextXAlignment.Center
                end

                local v5, v6 = countColumn(a1)

                if v5 then
                    v2.column = {v5, v5.Position, v6, v6.VerticalAlignment}
                    v5.Position = UDim2.new(0.1, 0, 0.5, 0)
                    v6.VerticalAlignment = Enum.VerticalAlignment.Center
                end

                local LoadingBar = a1:FindFirstChild("LoadingBar")

                if LoadingBar and LoadingBar:IsA("GuiObject") then
                    roundFill(a1, LoadingBar, v2)
                end
            end
        end
    end
end

local function v11() -- Line: 585; upvalues: UserInputService (val)
    local UserInputService_2 = game:GetService("UserInputService")
    local TouchEnabled = UserInputService_2.TouchEnabled
        and (not UserInputService_2.MouseEnabled or game:GetService("RunService"):IsStudio())

    if not TouchEnabled and not shared.isMobile then
        local v1 = rawget(_G, "keybindSystem")

        if v1 and v1.getCurrentPlatform then
            local success, err = pcall(v1.getCurrentPlatform, v1)

            if success and err then
                return err == "pc"
            end
        end

        return UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
    end

    return false
end

local function pcKeysHidden() -- Line: 599; upvalues: UserInputService (val)
    if shared.BarKeyLabels ~= false then
        return false
    end

    local UserInputService_2 = game:GetService("UserInputService")
    local TouchEnabled = UserInputService_2.TouchEnabled
        and (not UserInputService_2.MouseEnabled or game:GetService("RunService"):IsStudio())

    if not TouchEnabled and not shared.isMobile then
        local v1 = rawget(_G, "keybindSystem")

        if v1 and v1.getCurrentPlatform then
            local success, err = pcall(v1.getCurrentPlatform, v1)

            if success and err then
                return err == "pc"
            end
        end

        return UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
    end

    return false
end

function keysHidden() -- Line: 603; upvalues: UserInputService (val)
    local v1 = true

    if shared.isMobile ~= true then
        v1 = false

        if shared.BarKeyLabels == false then
            local UserInputService_2 = game:GetService("UserInputService")
            local TouchEnabled = UserInputService_2.TouchEnabled
                and (not UserInputService_2.MouseEnabled or game:GetService("RunService"):IsStudio())

            if not TouchEnabled and not shared.isMobile then
                local v2 = rawget(_G, "keybindSystem")

                if v2 and v2.getCurrentPlatform then
                    local success, err = pcall(v2.getCurrentPlatform, v2)

                    if success and err then
                        return err == "pc"
                    end
                end

                return UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
            end

            return false
        end
    end

    return v1
end

local function hideKey(a1, a2) -- Line: 607
    if not a2 then
        if a1:GetAttribute("keysHidden") then
            a1:SetAttribute("keysHidden", nil)

            a1.Visible = true
        end

        return
    end

    if not a1.Visible then
        return
    end

    a1:SetAttribute("keysHidden", true)

    a1.Visible = false
end

local function keyTab(a1) -- Line: 619; upvalues: keyOutline (val), fitKeyTab (val), gui (val), UserInputService (val)
    if a1.Name == "key" and a1.Parent and not a1:HasTag("bar-tab") then
        local v1
        local Parent = a1.Parent

        a1:AddTag("bar-tab")
        Parent:AddTag("bar-keyed")

        a1.Size = UDim2.new(1, 0, 0.38, 0)
        a1.TextXAlignment = Enum.TextXAlignment.Center

        keyOutline(Parent)

        ;(a1:GetPropertyChangedSignal("Visible")):Connect(function()
            -- Line: 629
            -- upvalues: fitKeyTab (upval), Parent (val)
            fitKeyTab(Parent)
        end)

        fitKeyTab(Parent)

        if gui then
            a1.Text = ""
            v1 = gui.slot(a1:GetAttribute("kbAction"))
            local Attribute = a1:GetAttribute("kbKeys")

            if Attribute then
                v1:SetAttribute("keys", Attribute)
            end

            v1:AddTag("bar-keys")

            v1.AnchorPoint = Vector2.new(0.5, 0.5)
            v1.Position = UDim2.fromScale(0.5, 0.5)
            local UIScale = Instance.new("UIScale")
            UIScale.Parent = v1

            local function size() -- Line: 645; upvalues: a1 (val), UIScale (val)
                local UIScale_2
                local v1 = 1
                local Parent = a1

                while Parent do
                    if not Parent:IsA("GuiBase2d") then
                        break
                    end

                    UIScale_2 = Parent:FindFirstChildOfClass("UIScale")

                    if UIScale_2 then
                        v1 = v1 * UIScale_2.Scale
                    end

                    if Parent:IsA("LayerCollector") then
                        break
                    end

                    Parent = Parent.Parent
                end

                UIScale.Scale = math.max(a1.AbsoluteSize.Y / v1, 1) * 0.8 / 16
            end

            size()
            ;(a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(size)

            v1.Parent = a1
        end

        v1 = false

        if shared.BarKeyLabels == false then
            local UserInputService_2 = game:GetService("UserInputService")
            local TouchEnabled = UserInputService_2.TouchEnabled
                and (not UserInputService_2.MouseEnabled or game:GetService("RunService"):IsStudio())

            if TouchEnabled then
                v1 = false
            elseif not shared.isMobile then
                local v2 = rawget(_G, "keybindSystem")

                if not v2 or not v2.getCurrentPlatform then
                    v1 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                else
                    local success, err = pcall(v2.getCurrentPlatform, v2)
                    v1 = if not success then
                        UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                    else
                        if not err then
                            UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                        else
                            err == "pc"
                end
            else
                v1 = false
            end
        end

        if v1 and a1.Visible then
            a1:SetAttribute("keysHidden", true)

            a1.Visible = false
        end
    end
end

local function syncKeys()
    -- Line: 669
    -- upvalues: UserInputService (val), CollectionService (val), LocalPlayer (val), u104 (val)
    local PlayerGui
    local v1 = false

    if shared.BarKeyLabels == false then
        local UserInputService_2 = game:GetService("UserInputService")
        local TouchEnabled = UserInputService_2.TouchEnabled
            and (not UserInputService_2.MouseEnabled or game:GetService("RunService"):IsStudio())

        if TouchEnabled then
            v1 = false
        elseif not shared.isMobile then
            local v2 = rawget(_G, "keybindSystem")

            if not v2 or not v2.getCurrentPlatform then
                v1 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
            else
                local success, err = pcall(v2.getCurrentPlatform, v2)
                v1 = if not success then
                    UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                else
                    if not err then
                        UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                    else
                        err == "pc"
            end
        else
            v1 = false
        end
    end

    for i, v in ipairs(CollectionService:GetTagged("bar-tab")) do
        if v:IsA("GuiObject") then
            PlayerGui = LocalPlayer.PlayerGui

            if v:IsDescendantOf(PlayerGui) then
                if not v1 then
                    if v:GetAttribute("keysHidden") then
                        v:SetAttribute("keysHidden", nil)

                        v.Visible = true
                    end
                elseif v.Visible then
                    v:SetAttribute("keysHidden", true)

                    v.Visible = false
                end
            end
        end
    end

    for k, i2 in pairs(u104) do
        if k.Parent then
            i2()
        end
    end
end

local function commonHidden() -- Line: 679; upvalues: LocalPlayer (val), UserInputService (val)
    local Attribute = LocalPlayer:GetAttribute("HideCommonFunctions")

    if Attribute == nil then
        Attribute = shared.HideCommonFunctions
    end

    if Attribute ~= true then
        return false
    end

    local UserInputService_2 = game:GetService("UserInputService")
    local TouchEnabled = UserInputService_2.TouchEnabled
        and (not UserInputService_2.MouseEnabled or game:GetService("RunService"):IsStudio())

    if not TouchEnabled and not shared.isMobile then
        local v1 = rawget(_G, "keybindSystem")

        if v1 and v1.getCurrentPlatform then
            local success, err = pcall(v1.getCurrentPlatform, v1)

            if success and err then
                return err == "pc"
            end
        end

        return UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
    end

    return false
end

local function syncCommon(a1) -- Line: 687; upvalues: LocalPlayer (val), UserInputService (val), u83 (val)
    if a1 and a1.Parent then
        local Attribute = LocalPlayer:GetAttribute("HideCommonFunctions")

        if Attribute == nil then
            Attribute = shared.HideCommonFunctions
        end

        local v1 = false

        if Attribute == true then
            local UserInputService_2 = game:GetService("UserInputService")
            local TouchEnabled = UserInputService_2.TouchEnabled
                and (not UserInputService_2.MouseEnabled or game:GetService("RunService"):IsStudio())

            if TouchEnabled then
                v1 = false
            elseif not shared.isMobile then
                local v2 = rawget(_G, "keybindSystem")

                if not v2 or not v2.getCurrentPlatform then
                    v1 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                else
                    local success, err = pcall(v2.getCurrentPlatform, v2)
                    v1 = if not success then
                        UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                    else
                        if not err then
                            UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                        else
                            err == "pc"
                end
            else
                v1 = false
            end
        end

        for i, v in ipairs(a1:GetChildren()) do
            if u83[v.Name] and v:IsA("GuiObject") then
                if not v1 then
                    if v:GetAttribute("commonHidden") then
                        v:SetAttribute("commonHidden", nil)

                        if not _G.structuresshowing and not _G.controllingdrone then
                            v.Visible = true
                        end
                    end
                elseif v.Visible then
                    v:SetAttribute("commonHidden", true)

                    v.Visible = false
                end
            end
        end
    end
end

local BindableEvent = Instance.new("BindableEvent")

local function onCommonChange(a1)
    -- Line: 711
    -- upvalues: LocalPlayer (val), BindableEvent (val), gui (val), UserInputService (val)
    table.insert(shared.connTblShell, ((LocalPlayer:GetAttributeChangedSignal("HideCommonFunctions")):Connect(a1)))
    table.insert(shared.connTblShell, (BindableEvent.Event:Connect(a1)))

    if gui then
        table.insert(shared.connTblShell, (gui.changed:Connect(a1)))
        return
    end

    table.insert(
        shared.connTblShell,
        (UserInputService.LastInputTypeChanged:Connect(function() -- Line: 717; upvalues: a1 (val)
            task.defer(a1)
        end))
    )
end

local function watchCommon(a1)
    -- Line: 723
    -- upvalues: u83 (val), LocalPlayer (val), UserInputService (val), syncCommon (val), onCommonChange (val)
    local u4 = setmetatable(
        {},
        {__mode = "k"}
    )

    for i, v in ipairs(a1:GetChildren()) do
        task.defer(function()
            -- Line: 726
            -- upvalues: u83 (upval), v (val), u4 (val), LocalPlayer (upval), UserInputService (upval)
            -- upvalues: syncCommon (upval), a1 (val)
            if u83[v.Name] and v:IsA("GuiObject") then
                if not u4[v] then
                    u4[v] = true
                    table.insert(
                        shared.connTblShell,
                        ((v:GetPropertyChangedSignal("Visible")):Connect(function()
                            -- Line: 732
                            -- upvalues: v (upval), LocalPlayer (upval), UserInputService (upval)
                            if v.Visible then
                                local Attribute = LocalPlayer:GetAttribute("HideCommonFunctions")

                                if Attribute == nil then
                                    Attribute = shared.HideCommonFunctions
                                end

                                local v1 = false

                                if Attribute == true then
                                    local UserInputService_2 = game:GetService("UserInputService")
                                    local TouchEnabled = UserInputService_2.TouchEnabled
                                        and (not UserInputService_2.MouseEnabled
                                            or game:GetService("RunService"):IsStudio())

                                    if TouchEnabled then
                                        v1 = false
                                    elseif not shared.isMobile then
                                        local v2 = rawget(_G, "keybindSystem")

                                        if not v2 or not v2.getCurrentPlatform then
                                            v1 = UserInputService.PreferredInput
                                                == Enum.PreferredInput.KeyboardAndMouse
                                        else
                                            local success, err = pcall(v2.getCurrentPlatform, v2)
                                            v1 = if not success then
                                                UserInputService.PreferredInput
                                                    == Enum.PreferredInput.KeyboardAndMouse
                                            else
                                                if not err then
                                                    UserInputService.PreferredInput
                                                        == Enum.PreferredInput.KeyboardAndMouse
                                                else
                                                    err == "pc"
                                        end
                                    else
                                        v1 = false
                                    end
                                end

                                if v1 then
                                    v:SetAttribute("commonHidden", true)

                                    v.Visible = false
                                end
                            end
                        end))
                    )
                end

                syncCommon(a1)
            end
        end)
    end

    table.insert(
        shared.connTblShell,
        (a1.ChildAdded:Connect(function(a1_2)
            -- Line: 725
            -- upvalues: u83 (upval), u4 (val), LocalPlayer (upval), UserInputService (upval), syncCommon (upval)
            -- upvalues: a1 (val)
            task.defer(function()
                -- Line: 726
                -- upvalues: u83 (upval), a1_2 (val), u4 (upval), LocalPlayer (upval), UserInputService (upval)
                -- upvalues: syncCommon (upval), a1 (upval)
                if u83[a1_2.Name] and a1_2:IsA("GuiObject") then
                    if not u4[a1_2] then
                        u4[a1_2] = true
                        table.insert(
                            shared.connTblShell,
                            ((a1_2:GetPropertyChangedSignal("Visible")):Connect(function()
                                -- Line: 732
                                -- upvalues: a1_2 (upval), LocalPlayer (upval), UserInputService (upval)
                                if a1_2.Visible then
                                    local Attribute = LocalPlayer:GetAttribute("HideCommonFunctions")

                                    if Attribute == nil then
                                        Attribute = shared.HideCommonFunctions
                                    end

                                    local v1 = false

                                    if Attribute == true then
                                        local UserInputService_2 = game:GetService("UserInputService")
                                        local TouchEnabled = UserInputService_2.TouchEnabled
                                            and (not UserInputService_2.MouseEnabled
                                                or game:GetService("RunService"):IsStudio())

                                        if TouchEnabled then
                                            v1 = false
                                        elseif not shared.isMobile then
                                            local v2 = rawget(_G, "keybindSystem")

                                            if not v2 or not v2.getCurrentPlatform then
                                                v1 = UserInputService.PreferredInput
                                                    == Enum.PreferredInput.KeyboardAndMouse
                                            else
                                                local success, err = pcall(v2.getCurrentPlatform, v2)
                                                v1 = if not success then
                                                    UserInputService.PreferredInput
                                                        == Enum.PreferredInput.KeyboardAndMouse
                                                else
                                                    if not err then
                                                        UserInputService.PreferredInput
                                                            == Enum.PreferredInput.KeyboardAndMouse
                                                    else
                                                        err == "pc"
                                            end
                                        else
                                            v1 = false
                                        end
                                    end

                                    if v1 then
                                        a1_2:SetAttribute("commonHidden", true)

                                        a1_2.Visible = false
                                    end
                                end
                            end))
                        )
                    end

                    syncCommon(a1)
                end
            end)
        end))
    )

    onCommonChange(function() -- Line: 746; upvalues: syncCommon (upval), a1 (val)
        syncCommon(a1)
    end)
end

local function refreshKeybindLabels() -- Line: 751; upvalues: u147 (val), gui (val)
    local action, err, label, success, v1, v2, v3

    for i = #u147, 1, -1 do
        v1 = u147[i]

        if not v1.label or not v1.label.Parent then
            table.remove(u147, i)
        elseif not gui or not v1.label:HasTag("bar-tab") then
            label = v1.label
            action = v1.action
            v3 = rawget(_G, "getKeybind")

            if type(v3) ~= "function" then
                v2 = ""
            else
                success, err = pcall(v3, action)
                v2 = if not success then "" else if err == nil then "" else tostring(err)
            end

            label.Text = v2
        end
    end
end

local function bindKeyLabel(a1, a2) -- Line: 762; upvalues: u147 (val), keyTab (val)
    local v1
    local v2 = rawget(_G, "getKeybind")

    if type(v2) ~= "function" then
        v1 = ""
    else
        local success, err = pcall(v2, a2)
        v1 = if not success then "" else if err == nil then "" else tostring(err)
    end

    a1.Text = v1
    a1:SetAttribute("kbAction", a2)

    table.insert(
        u147,
        {label = a1, action = a2}
    )

    task.defer(keyTab, a1)

    return a1
end

task.spawn(function() -- Line: 770; upvalues: refreshKeybindLabels (val)
    local v1 = rawget(_G, "KeybindChanged")
    local v2 = 0

    while true do
        if not v1 then
            if not (v2 < 30) then
                break
            end
        elseif v1.Event or not (v2 < 30) then
            break
        end

        task.wait(1)

        v2 = v2 + 1
        v1 = rawget(_G, "KeybindChanged")
    end

    if v1 and v1.Event then
        v1.Event:Connect(refreshKeybindLabels)
    end
end)

function u0.createDriveGui() -- Line: 783
    debug.profilebegin("createDriveGui")

    shared.ui = Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
    shared.ui.ScreenInsets = Enum.ScreenInsets.None
    shared.ui.IgnoreGuiInset = true
    local v1 = Instance.new("TextLabel", shared.ui2)
    v1.ZIndex = 5
    v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
    v1.TextScaled = true
    v1.TextXAlignment = Enum.TextXAlignment.Center
    v1.Font = Enum.Font.Gotham
    v1.BackgroundTransparency = 1
    v1.TextStrokeTransparency = 0.8
    v1.TextColor3 = Color3.fromRGB(200, 200, 200)
    v1.BorderColor3 = Color3.new(0, 0, 0)
    v1.Size = UDim2.new(1, 0, 0.05, 0)
    v1.Position = UDim2.new(0.5, 0, 0.88, 0)
    v1.AutomaticSize = Enum.AutomaticSize.X
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    shared.spdlbl = v1
    local u59 = v1:Clone()
    u59.Parent = shared.ui3
    u59.Position = UDim2.new(0.5, 0, 0.83, 0)
    u59.Text = "Gear: 1"
    u59.Name = "gear_ind"
    u59.Visible = true
    shared.gearlbl = u59

    if not shared.ui3 then
        task.spawn(function() -- Line: 814; upvalues: u59 (val)
            repeat
                task.wait(1)
            until shared.ui3

            if u59 then
                u59.Parent = shared.ui3
            end
        end)
    end

    local v2 = Instance.new("ImageLabel", v1)
    v2.BackgroundTransparency = 1
    v2.Image = "rbxassetid://15557303830"
    v2.Size = UDim2.new(1, 0, 0, 0)
    v2.AnchorPoint = Vector2.new(0.5, 0)
    v2.Position = UDim2.new(0.5, 0, 1, 0)
    v2.ImageColor3 = Color3.fromRGB(200, 200, 200)
    v2.SizeConstraint = Enum.SizeConstraint.RelativeYY

    debug.profileend()

    return v1, u59
end

do
    local RunService = game:GetService("RunService")
    local placeables = ReplicatedStorage:WaitForChild("placeables")
    local u233 = {"Crates", "DestructibleObjects", "breakables"}
    local u240 = setmetatable(
        {},
        {__mode = "k"}
    )

    local function refundprompt(a1, a2) -- Line: 845; upvalues: u240 (val), LocalPlayer (val), ReplicatedStorage (val)
        if a1:IsA("Model") and not u240[a1] then
            local creator = a1:FindFirstChild("creator")

            if creator and creator.Value == LocalPlayer and a1.PrimaryPart then
                u240[a1] = true

                if a2 and a1:FindFirstChild("place") then
                    a1.place:Play()
                end

                local ProximityPrompt = Instance.new("ProximityPrompt")
                ProximityPrompt.HoldDuration = 0.35
                ProximityPrompt.RequiresLineOfSight = false
                ProximityPrompt.MaxActivationDistance = 45
                ProximityPrompt.ClickablePrompt = false
                ProximityPrompt.ActionText = ("Refund for %*"):format((math.floor((a1:GetAttribute("resources") or a1:GetAttribute("cost") or 0) * 0.7 * 10 + 0.5)) / 10)
                ProximityPrompt.Parent = a1.PrimaryPart

                ProximityPrompt.Triggered:Connect(function()
                    -- Line: 873
                    -- upvalues: ReplicatedStorage (upval), a1 (val)
                    ReplicatedStorage.refund:InvokeServer(a1)
                end)
            end
        end
    end

    local function installrefundprompts() -- Line: 878; upvalues: u233 (val), refundprompt (val)
        local refundpromptconns_2, v1
        local __G = _G
        local refundpromptconns = _G.refundpromptconns or {}
        __G.refundpromptconns = refundpromptconns
        local __G_2 = _G
        local refundpromptfolders = _G.refundpromptfolders or {}
        __G_2.refundpromptfolders = refundpromptfolders

        for i, v in ipairs(u233) do
            v1 = workspace:FindFirstChild(v)

            if v1 and _G.refundpromptfolders[v] ~= v1 then
                if _G.refundpromptconns[v] then
                    _G.refundpromptconns[v]:Disconnect()
                end

                _G.refundpromptfolders[v] = v1
                refundpromptconns_2 = _G.refundpromptconns
                refundpromptconns_2[v] = (v1.ChildAdded:Connect(function(a1)
                    -- Line: 894
                    -- upvalues: refundprompt (upval)
                    task.spawn(refundprompt, a1, true)
                end))

                for i2, i3 in ipairs(v1:GetChildren()) do
                    task.spawn(refundprompt, i3, false)
                end
            end
        end
    end

    function u0.crate(a1, a2)
        -- Line: 904
        -- upvalues: bindBuildCursor (val), installrefundprompts (val), squareButton (val), playSelectSound (val)
        -- upvalues: UserInputService (val), bindKeyLabel (val), u38 (val), u113 (val), RunService (val)
        -- upvalues: GamepadService (val), placeables (val), LocalPlayer (val), placementAim (val)
        -- upvalues: ReplicatedStorage (val), Notification (val), Notifications (val)
        debug.profilebegin("createDroneGui")

        local frameBox = a2.frameBox
        local UserInputService_2 = game:GetService("UserInputService")

        bindBuildCursor(frameBox)
        installrefundprompts()

        local v1 = Instance.new("ImageButton", frameBox)
        v1.MouseButton1Down:Connect(playSelectSound)

        local u26 = squareButton(v1)

        if _G.cratebtns then
            table.insert(_G.cratebtns, u26)
        end

        u26.SizeConstraint = Enum.SizeConstraint.RelativeYY
        u26.Size = UDim2.new(0.9, 0, 0.9, 0)
        u26.Name = "Crate"

        u26:AddTag("cratebtn")

        u26.BackgroundTransparency = 0.7
        u26.BorderSizePixel = 0
        u26.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        u26.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        u26.Image = "rbxassetid://129273548810748"
        local v2 = Instance.new("ImageLabel", u26)
        v2.ImageColor3 = Color3.new(1, 1, 1)
        v2.Image = u26.Image
        v2.Size = UDim2.new(0.8, 0, 0.8, 0)
        v2.AnchorPoint = Vector2.one * 0.5
        v2.Position = UDim2.new(0.5, 0, 0.45, 0)
        v2.BackgroundTransparency = 1
        v2.Name = "img"
        u26.ImageTransparency = 1
        u26.ClipsDescendants = false
        v1 = Instance.new("UIStroke", u26)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("TextLabel", u26)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            u26.Selectable = false
        end

        bindKeyLabel(v1, (("place%*"):format(a1.Name)))

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v1)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v3 = v1:Clone()
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.Parent = u26
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = a1.Name:gsub("Crate", "")
        v3.BackgroundTransparency = 1
        v3.Name = "textshell"
        v1 = u26:Clone()

        v1:ClearAllChildren()
        v1:RemoveTag("bar-tile")

        v1.ImageTransparency = 0
        v1.Active = false
        v1.Selectable = false
        v1.BackgroundTransparency = 1
        v1.Parent = v2
        v1.Name = "img"
        v1.Size = UDim2.new(0.65, 0, 0.65, 0)
        v1.AnchorPoint = Vector2.new(0.5, 0.5)
        v1.Position = UDim2.new(0.5, 0, 0.5, 0)
        v1.Visible = true
        v1.Image = if a1.Name ~= "AmmoCrate" then "rbxassetid://3605017115" else "rbxassetid://3944675151"
        local v4 = not (a1.Name ~= "AmmoCrate") and Color3.fromRGB(255, 200, 106)
            or Color3.fromRGB(255, 0, 0)
        v1.ImageColor3 = v4
        local u255 = v3:Clone()
        u255.Parent = u26
        u255.Name = "Timer"
        u255.Size = UDim2.new(1, 0, 0.8, 0)
        u255.AnchorPoint = Vector2.new(0.5, 0.5)
        u255.Position = UDim2.new(0.5, 0, 0.5, 0)
        u255.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        u255.TextStrokeTransparency = 0.4
        u255.TextTransparency = 0.15
        u255.Visible = false
        u255.TextXAlignment = Enum.TextXAlignment.Center
        u255.TextYAlignment = Enum.TextYAlignment.Center
        u255.Text = ""
        local __G_2 = _G
        __G_2[(("placing%*"):format(a1.Name))] = false
        local u297 = RaycastParams.new()
        u297.IgnoreWater = true
        u297.CollisionGroup = "2MAP"
        u297.RespectCanCollide = true
        u297.ExcludeInstances = {
            workspace.Vehicles,
            a2.chassis,
            workspace.Projectiles,
            workspace._temp,
        }
        local u316 = OverlapParams.new()
        local u320 = Instance.new("NumberValue", u26)
        u320.Name = "timer"
        local u322 = nil
        local u323 = false

        local function getOverlapFilter() -- Line: 1038
            local v1 = {}

            for k, v in pairs(workspace.Vehicles:GetChildren()) do
                table.insert(v1, v)
            end

            for k2, i in pairs(workspace:GetChildren()) do
                if i:GetAttribute("radius") or i.Name == "crate" then
                    table.insert(v1, i)
                end
            end

            return v1
        end

        local UserInputService_3 = game:GetService("UserInputService")

        if not UserInputService_3.TouchEnabled then
            if not UserInputService_3.GamepadEnabled
                or (UserInputService_3:GetLastInputType()) ~= Enum.UserInputType.Gamepad1 then
                _G.LAST_INPUT = Enum.UserInputType.MouseMovement
            else
                _G.LAST_INPUT = Enum.UserInputType.Gamepad1
            end
        elseif not UserInputService_3.MouseEnabled then
            _G.LAST_INPUT = Enum.UserInputType.Touch
        elseif not UserInputService_3.GamepadEnabled
            or (UserInputService_3:GetLastInputType()) ~= Enum.UserInputType.Gamepad1 then
            _G.LAST_INPUT = Enum.UserInputType.MouseMovement
        else
            _G.LAST_INPUT = Enum.UserInputType.Gamepad1
        end

        local u344 = 0
        local u345 = 0

        local function stop(a1_2, a2) -- Line: 1068; upvalues: a1 (val), u113 (upval), RunService (upval), u322 (ref)
            if a1_2 then
                local __G = _G
                __G[(("placing%*"):format(a1.Name))] = false
            end

            if a2 then
                local __G_2

                for k, v in pairs(u113) do
                    if _G[("placing%*"):format(v)] ~= nil then
                        __G_2 = _G
                        __G_2[(("placing%*"):format(v))] = false
                    end
                end
            end

            RunService:UnbindFromRenderStep("placement")

            for k2, i in pairs(workspace._temp:GetChildren()) do
                if i:GetAttribute("filter") then
                    i:Destroy()
                end
            end

            if u322 then
                u322:Destroy()

                u322 = nil
            end

            shared.placingArmed = false
            _G.canscroll = true
        end

        local __G_3 = _G
        local v5 = ("place%*"):format(a1.Name)

        __G_3[v5] = function()
            -- Line: 1099
            -- upvalues: u26 (val), stop (val), a2 (val), a1 (val), u113 (upval), GamepadService (upval), u322 (ref)
            -- upvalues: placeables (upval), RunService (upval), LocalPlayer (upval), placementAim (upval), u297 (val)
            -- upvalues: u323 (ref), u344 (ref), u345 (ref), u320 (val), u316 (val), getOverlapFilter (val)
            if u26
                and u26.Parent
                and not u26.Visible
                and u26:GetAttribute("category")
                and shared.openStructureCategory
                and _G.structuresshowing then
                shared.openStructureCategory(u26:GetAttribute("category"))
            end

            if u26 and u26.Visible then
                if a2 and a2.chassis and not a2.chassis:GetAttribute("Dead") then
                    local __G_4
                    stop()

                    local __G = _G
                    local v1 = ("placing%*"):format(a1.Name)
                    __G[v1] = not _G[("placing%*"):format(a1.Name)]

                    for k, v in pairs(u113) do
                        if _G[("placing%*"):format(v)] ~= nil and v ~= a1.Name then
                            __G_4 = _G
                            __G_4[(("placing%*"):format(v))] = false
                        end
                    end

                    if _G[("placing%*"):format(a1.Name)] then
                        _G.canscroll = false
                        shared.placingArmed = true
                        shared.freeplaceAimPoint = workspace.CurrentCamera.ViewportSize / 2

                        if GamepadService.GamepadCursorEnabled then
                            pcall(function() -- Line: 1133; upvalues: GamepadService (upval)
                                GamepadService:DisableGamepadCursor()
                            end)
                        end

                        local GuiService = game:GetService("GuiService")
                        GuiService.SelectedObject = nil
                        u322 = placeables:WaitForChild("crate"):Clone()
                        u322.Parent = workspace._temp
                        local u185 = (u322:GetExtentsSize()) + Vector3.new(1, 1, 1)

                        for k2, i in pairs(u322:GetDescendants()) do
                            if i:IsA("BasePart") then
                                i.Color = Color3.fromRGB(255, 44, 44)
                                i.Transparency = 0.8
                                i.CanCollide = false
                                i.CollisionGroup = "1IGNORED"
                                i.CanQuery = false
                            end

                            if i.Name == "hitbox" then
                                i.Transparency = 1
                            end

                            if i:FindFirstChild("a") and i.a:FindFirstChild("b") then
                                if a1.Name ~= "HealthCrate" then
                                    if a1.Name == "AmmoCrate" and i.a.b:FindFirstChild("ammo") then
                                        i.a.b.ammo.Visible = true
                                    end
                                elseif i.a.b:FindFirstChild("health") then
                                    i.a.b.health.Visible = true
                                elseif a1.Name == "AmmoCrate" and i.a.b:FindFirstChild("ammo") then
                                    i.a.b.ammo.Visible = true
                                end
                            end
                        end

                        RunService:BindToRenderStep(
                            "placement",
                            Enum.RenderPriority.Camera.Value,
                            function(a1)
                                -- Line: 1167
                                -- upvalues: LocalPlayer (upval), a2 (upval), stop (upval), placementAim (upval)
                                -- upvalues: u297 (upval), u323 (upval), u344 (upval), u345 (upval), u322 (upval)
                                -- upvalues: u320 (upval), u316 (upval), getOverlapFilter (upval), u185 (val)
                                local Vehicles = workspace.Vehicles
                                local Attribute = LocalPlayer:GetAttribute("CrewChassis")
                                    or ("Chassis%*"):format(LocalPlayer.Name)

                                if Vehicles:FindFirstChild(Attribute)
                                    and a2
                                    and a2.chassis
                                    and not a2.chassis:GetAttribute("Dead") then
                                    local v1

                                    if shared.zoomed.Value then
                                        stop(false, true)
                                        return
                                    end

                                    local v2, v3 = placementAim()
                                    local v4 = workspace:Raycast(v3, v2.LookVector * 112.5, u297)
                                    u323 = false

                                    if not v4 then
                                        for k, v in pairs(u322:GetDescendants()) do
                                            if v:IsA("BasePart") then
                                                v.Color = Color3.fromRGB(255, 44, 44)
                                                v.Transparency = 0.8
                                                v.CollisionGroup = "1IGNORED"
                                                v.CanQuery = false
                                            end

                                            if v.Name == "hitbox" then
                                                v.Transparency = 1
                                            end
                                        end

                                        return
                                    end

                                    if _G.LAST_INPUT == Enum.UserInputType.Touch then
                                        u344 = u344 + (1 - math.exp(-25 * a1))
                                    elseif 0 < (math.abs(u345)) then
                                        u344 = u344 + u345
                                        u345 = 0
                                    end

                                    u322:PivotTo((CFrame.new(v4.Position)) * (CFrame.Angles(0, math.rad(u344), 0)))

                                    u323 = not not ((u322.PrimaryPart.Position - a2.chassis.PrimaryPart.Position).Magnitude
                                        <= 41.10000000000001)
                                    local _workspace_2 = workspace
                                    local v5 = v4.Position + Vector3.new(0, 3, 0)
                                    local v6 = u297

                                    if not _workspace_2:Raycast(v5, Vector3.new(-0, -7, -0), v6) then
                                        u323 = false
                                    end

                                    if u320 and 0 < u320.Value then
                                        u323 = false
                                    end

                                    if u323 then
                                        u316.IncludeInstances = getOverlapFilter()

                                        if #workspace:GetPartBoundsInBox(u322:GetPivot(), u185, u316) > 0 then
                                            u323 = false
                                        end

                                        if workspace:FindFirstChild("Spawns")
                                            and not workspace:GetAttribute("challenge") then
                                            local Position, Position_2, Size

                                            for k2, i in pairs(workspace.Spawns:GetChildren()) do
                                                Size = i.Size
                                                Position = i.Position
                                                Position_2 = (u322:GetPivot()).Position
                                                v1 = (Size + u185) / 2
                                                    + Vector3.new(35.70000076293945, 35.70000076293945, 35.70000076293945)
                                                v4 = Position_2 - Position

                                                if (math.abs(v4.X)) < v1.X
                                                    and (math.abs(v4.Y)) < v1.Y
                                                    and (math.abs(v4.Z)) < v1.Z then
                                                    u323 = false
                                                    break
                                                end
                                            end
                                        end
                                    end

                                    for k3, j in pairs(u322:GetDescendants()) do
                                        if j:IsA("BasePart") then
                                            v1 = u323 and Color3.fromRGB(44, 255, 51)
                                                or Color3.fromRGB(255, 44, 44)
                                            j.Color = v1
                                            j.Transparency = if not u323 then 0.8 else 0.5
                                        end

                                        if j.Name == "hitbox" then
                                            j.Transparency = 1
                                        end
                                    end

                                    return
                                end

                                stop(true, true)
                            end
                        )
                    end

                    return
                end

                stop(true)

                return
            end

            stop(true)
        end

        local v6 = u26.MouseButton1Click:Connect(function() -- Line: 1267; upvalues: a1 (val)
            _G[("place%*"):format(a1.Name)]()
        end)

        table.insert(shared.turretConns, v6)

        if not _G.clickconn then
            _G.clickconn = {}
        end

        local function placeConnsDead() -- Line: 1278; upvalues: a2 (val), a1 (val)
            if a2 and a2.chassis and not a2.chassis:GetAttribute("Dead") then
                return false
            end

            if _G.clickconn then
                for i, v in ipairs({
                    ("%*"):format(a1.Name),
                    ("%*tap"):format(a1.Name),
                    (("%*pad"):format(a1.Name)),
                }) do
                    if _G.clickconn[v] then
                        pcall(function() -- Line: 1286; upvalues: v (val)
                            _G.clickconn[v]:Disconnect()
                        end)

                        _G.clickconn[v] = nil
                    end
                end
            end

            return true
        end

        local u398 = 0

        local function confirmPlace()
            -- Line: 1300
            -- upvalues: u398 (ref), u322 (ref), a1 (val), ReplicatedStorage (upval), stop (val), Notification (upval)
            -- upvalues: Notifications (upval), RunService (upval), a2 (val)
            if os.clock() - u398 < 0.25 then
                return
            end

            u398 = os.clock()

            if u322 and _G[("placing%*"):format(a1.Name)] then
                local v1 = (ReplicatedStorage:WaitForChild("crateplace")):InvokeServer(a1.Name, (u322:GetPivot()))

                if v1 == 1 then
                    stop(true)

                    Notification.New(
                        Notifications,
                        ("Cannot place more than %* crates at once!"):format((workspace:GetAttribute("crate_limit")) or 3),
                        false,
                        {TextColor3 = Color3.fromRGB(255, 176, 97)}
                    )

                    return
                end

                if v1 == 2 then
                    stop(true)

                    Notification.New(
                        Notifications,
                        "You don't have enough resources to use this!",
                        false,
                        {TextColor3 = Color3.fromRGB(255, 176, 97)}
                    )

                    return
                end

                if v1 then
                    for k, v in pairs(_G.cratebtns) do
                        if not RunService:IsStudio() and v:FindFirstChild("timer") then
                            task.spawn(function() -- Line: 1333; upvalues: RunService (upval), v (val), a2 (upval)
                                local timer

                                if not RunService:IsStudio() then
                                    v.timer.Value = 10
                                end

                                while a2 do
                                    if not a2.chassis or a2.chassis:GetAttribute("Dead") or not v then
                                        break
                                    end

                                    task.wait(1)

                                    timer = v.timer
                                    timer.Value = timer.Value - 1

                                    if v.timer.Value <= 0 then
                                        break
                                    end
                                end
                            end)
                        end
                    end
                end
            end
        end

        local clickconn = _G.clickconn
        local v7 = ("%*"):format(a1.Name)
        clickconn[v7] = (a2.mouse.Button1Down:Connect(function()
            -- Line: 1355
            -- upvalues: placeConnsDead (val), a2 (val), GamepadService (upval), LocalPlayer (upval), confirmPlace (val)
            if placeConnsDead() then
                return
            end

            local TouchEnabled = false

            if _G.freeplaceenabled == true then
                local UserInputService = game:GetService("UserInputService")
                TouchEnabled = UserInputService.TouchEnabled
                    and (not UserInputService.MouseEnabled or game:GetService("RunService"):IsStudio())
                    and shared.placingArmed == true
            end

            if TouchEnabled then
                return
            end

            local X = a2.mouse.X
            local Y = a2.mouse.Y

            if shared.lAltPressed then
                for i, v in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                    if v.Active then
                        if true then
                            return
                        end

                        confirmPlace()

                        return
                    end
                end
            elseif GamepadService.GamepadCursorEnabled then
                for i2, i3 in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                    if i3.Active then
                        if true then
                            return
                        end

                        confirmPlace()

                        return
                    end
                end
            end

            if false then
                return
            end

            confirmPlace()
        end))
        local clickconn_2 = _G.clickconn
        v7 = ("%*tap"):format(a1.Name)
        clickconn_2[v7] = (UserInputService_2.TouchTapInWorld:Connect(function(a1, a2)
            -- Line: 1371
            -- upvalues: placeConnsDead (val), confirmPlace (val)
            if placeConnsDead() then
                return
            end

            if not a2 then
                local TouchEnabled = false

                if _G.freeplaceenabled == true then
                    local UserInputService = game:GetService("UserInputService")
                    TouchEnabled = UserInputService.TouchEnabled
                        and (not UserInputService.MouseEnabled
                            or game:GetService("RunService"):IsStudio())
                        and shared.placingArmed == true
                end

                if TouchEnabled then
                    if shared.isInDynamicThumbstickArea and shared.isInDynamicThumbstickArea(a1) then
                        return
                    end

                    confirmPlace()
                end
            end
        end))
        local clickconn_3 = _G.clickconn
        v7 = ("%*pad"):format(a1.Name)
        clickconn_3[v7] = (UserInputService_2.InputBegan:Connect(function(a1, a2)
            -- Line: 1387
            -- upvalues: placeConnsDead (val), u345 (ref), GamepadService (upval), UserInputService_2 (val)
            -- upvalues: LocalPlayer (upval), confirmPlace (val)
            local GamepadEnabled_2, UserInputService_3, X, Y, v1

            if placeConnsDead() or not a1.UserInputType.Name:match("^Gamepad") then
                return
            end

            if shared.placingArmed then
                if a1.KeyCode == Enum.KeyCode.DPadLeft then
                    u345 = u345 + 15
                elseif a1.KeyCode == Enum.KeyCode.DPadRight then
                    u345 = u345 - 15
                end
            end

            local GamepadEnabled = false

            if a1.KeyCode == Enum.KeyCode.ButtonR2 then
                local UserInputService = game:GetService("UserInputService")
                GamepadEnabled = UserInputService.GamepadEnabled
                    and (not UserInputService.MouseEnabled and not UserInputService.TouchEnabled
                        or game:GetService("RunService"):IsStudio())

                if GamepadEnabled then
                    GamepadEnabled = true

                    if shared.placingArmed ~= true then
                        GamepadEnabled = shared.structureToolActive == true
                    end
                end
            end

            if GamepadEnabled then
                if GamepadService.GamepadCursorEnabled then
                    v1 = (UserInputService_2:GetMouseLocation()) - game:GetService("GuiService"):GetGuiInset()
                    X = v1.X
                    Y = v1.Y

                    if shared.lAltPressed then
                        for i4, j in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                            if j.Active then
                                if true then
                                    return
                                end

                                confirmPlace()

                                return
                            end
                        end
                    elseif GamepadService.GamepadCursorEnabled then
                        for i5, k in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                            if k.Active then
                                if true then
                                    return
                                end

                                confirmPlace()

                                return
                            end
                        end
                    end

                    if false then
                        return
                    end

                    confirmPlace()

                    return
                end

                UserInputService_3 = game:GetService("UserInputService")
                GamepadEnabled_2 = UserInputService_3.GamepadEnabled
                    and (not UserInputService_3.MouseEnabled and not UserInputService_3.TouchEnabled
                        or game:GetService("RunService"):IsStudio())

                if not GamepadEnabled_2 then
                    return
                end

                confirmPlace()

                return
            end

            if not a2 and a1.KeyCode == Enum.KeyCode.ButtonA then
                if not GamepadService.GamepadCursorEnabled then
                    UserInputService_3 = game:GetService("UserInputService")
                    GamepadEnabled_2 = UserInputService_3.GamepadEnabled
                        and (not UserInputService_3.MouseEnabled
                            and not UserInputService_3.TouchEnabled
                            or game:GetService("RunService"):IsStudio())

                    if not GamepadEnabled_2 then
                        return
                    end

                    confirmPlace()

                    return
                end

                v1 = (UserInputService_2:GetMouseLocation()) - game:GetService("GuiService"):GetGuiInset()
                X = v1.X
                Y = v1.Y

                if shared.lAltPressed then
                    for i, v in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                        if v.Active then
                            if true then
                                return
                            end

                            confirmPlace()

                            return
                        end
                    end
                elseif GamepadService.GamepadCursorEnabled then
                    for i2, i3 in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                        if i3.Active then
                            if true then
                                return
                            end

                            confirmPlace()

                            return
                        end
                    end
                end

                if false then
                    return
                end

                confirmPlace()
            end
        end))
        local v8 = (u320:GetPropertyChangedSignal("Value")):Connect(function()
            -- Line: 1426
            -- upvalues: u320 (val), u255 (val)
            if not (0 < u320.Value) then
                u255.Visible = false
                return
            end

            u255.Visible = true
            u255.Text = math.floor(u320.Value)
        end)

        table.insert(shared.turretConns, v8)

        v8 = a2.mouse.WheelForward:Connect(function() -- Line: 1437; upvalues: u345 (ref)
            u345 = u345 + 15
        end)
        table.insert(shared.turretConns, v8)

        v8 = a2.mouse.WheelBackward:Connect(function() -- Line: 1443; upvalues: u345 (ref)
            u345 = u345 - 15
        end)
        table.insert(shared.turretConns, v8)

        if shared.adoptCrateButton then
            shared.adoptCrateButton(u26)
        end

        debug.profileend()
    end

    function u0.structurebar(a1, a2)
        -- Line: 1456
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: LocalPlayer (val), u0 (val), u113 (val), RunService (val), u134 (ref), GamepadService (val)
        debug.profilebegin("createEngineButton")

        _G.structuresshowing = false
        local v1 = Instance.new("ImageButton", a1)

        v1.MouseButton1Down:Connect(playSelectSound)

        local u17 = squareButton(v1)
        u17.SizeConstraint = Enum.SizeConstraint.RelativeYY
        u17.Size = UDim2.new(0.9, 0, 0.9, 0)
        u17.Name = "Structures"
        u17.BackgroundTransparency = 0.7
        u17.BorderSizePixel = 0
        u17.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        u17.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        u17.Image = "rbxassetid://89172466871396"
        u17.ImageTransparency = 1
        u17.ClipsDescendants = false
        v1 = Instance.new("UIStroke", u17)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("ImageLabel", u17)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://89172466871396"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("TextLabel", u17)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            u17.Selectable = false
        end

        bindKeyLabel(v1, "structurebartoggle")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 2
        v2.Color = u38
        v2.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v2 = Instance.new("TextLabel", u17)
        v2.Size = UDim2.new(1, 0, 0.2, 0)
        v2.AnchorPoint = Vector2.new(1, 1)
        v2.Position = UDim2.new(1, 0, 1, 0)
        v2.TextXAlignment = Enum.TextXAlignment.Center
        v2.TextYAlignment = Enum.TextYAlignment.Center
        v2.Text = "Structures"
        v2.BackgroundTransparency = 1
        v2.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v2.TextColor3 = Color3.new(1, 1, 1)
        v2.BorderSizePixel = 0
        v2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v2.TextScaled = true
        v2.Name = "textshell"
        v2.Parent = u17
        local __G = _G

        function __G.structurebartoggle()
            -- Line: 1539
            -- upvalues: a1 (val), a2 (val), LocalPlayer (upval), u0 (upval), u17 (val), u113 (upval)
            -- upvalues: RunService (upval), u134 (upval), GamepadService (upval)
            if a1 and a2 and a1:FindFirstChild("UIListLayout") then
                local Vehicles = workspace.Vehicles
                local Attribute = LocalPlayer:GetAttribute("CrewChassis")
                    or ("Chassis%*"):format(LocalPlayer.Name)

                if Vehicles:FindFirstChild(Attribute) then
                    local __G, v1
                    _G.structuresshowing = not _G.structuresshowing

                    for k, v in pairs(u0.barTiles(a1)) do
                        if v:IsA("GuiObject") and v ~= u17 then
                            if v:GetAttribute("hide") then
                                v.Visible = false
                            elseif v:HasTag("structure") then
                                v.Visible = _G.structuresshowing
                            elseif v.Name ~= "MG" then
                                v.Visible = not _G.structuresshowing
                            else
                                v1 = not _G.structuresshowing
                                    and game:GetService("GuiService"):IsTenFootInterface()
                                v.Visible = v1
                            end
                        end
                    end

                    for k2, i in pairs(u113) do
                        if _G[("placing%*"):format(i)] ~= nil then
                            __G = _G
                            __G[(("placing%*"):format(i))] = false
                        end
                    end

                    RunService:UnbindFromRenderStep("placement")

                    for k3, j in pairs(workspace._temp:GetChildren()) do
                        if j:GetAttribute("filter") then
                            j:Destroy()
                        end
                    end

                    u134()

                    if shared.structureRowSet then
                        shared.structureRowSet(_G.structuresshowing)
                    end

                    if not _G.structuresshowing and _G.structuremodeexit then
                        _G.structuremodeexit()
                    end

                    _G.canscroll = true
                    shared.placingArmed = false

                    if not _G.structuresshowing and GamepadService.GamepadCursorEnabled then
                        pcall(function() -- Line: 1596; upvalues: GamepadService (upval)
                            GamepadService:DisableGamepadCursor()
                        end)
                    end
                end
            end
        end

        v2 = u17.MouseButton1Click:Connect(function() -- Line: 1602
            _G.structurebartoggle()
        end)

        table.insert(shared.turretConns, v2)
        debug.profileend()
    end

    local u268 = {"DestructibleObjects", "breakables"}
    local u271 = {}
    u271[1] = (Vector3.new(1, 0, 0))
    u271[2] = (Vector3.new(-1, 0, 0))
    u271[3] = (Vector3.new(0, 1, 0))
    u271[4] = (Vector3.new(0, -1, 0))
    u271[5] = (Vector3.new(0, 0, 1))
    u271[6] = (Vector3.new(0, 0, -1))
    local u278 = {
        largerampedge = {half = "A", diag = 2.5},
        largerrampedge = {half = "A", diag = 5},
        floorcorner = {half = "B", diag = 2.5},
        largerampedge2 = {half = "B", diag = 0},
        largerrampedge2 = {half = "B", diag = 0},
    }
    local u288 = Color3.fromRGB(255, 84, 84)
    local u293 = Color3.fromRGB(88, 232, 104)
    local u298 = Color3.fromRGB(84, 144, 255)
    local u303 = Color3.fromRGB(184, 96, 255)
    local u308 = Color3.fromRGB(255, 232, 72)

    local function distanceToBox(a1, a2, a3) -- Line: 1641
        local v1 = a2:PointToObjectSpace(a1)
        local v2 = a3 / 2

        return Vector3.new(math.max((math.abs(v1.X)) - v2.X, 0), math.max((math.abs(v1.Y)) - v2.Y, 0), (math.max((math.abs(v1.Z)) - v2.Z, 0))).Magnitude
    end

    local u310 = {}

    local function v12(a1) -- Line: 1654; upvalues: u310 (val)
        local Name = a1.Name
        local v1 = u310[Name]

        if v1 ~= nil then
            return v1 or nil
        end

        if not Name:lower():find("ramp") then
            u310[Name] = false
            return nil
        end

        local PrimaryPart = a1.PrimaryPart

        if not PrimaryPart then
            return nil
        end

        local u18 = RaycastParams.new()
        u18.FilterType = Enum.RaycastFilterType.Include
        u18.FilterDescendantsInstances = {PrimaryPart}
        local CFrame_2 = PrimaryPart.CFrame
        local Size = PrimaryPart.Size

        local function top(a1, a2) -- Line: 1679; upvalues: CFrame_2 (val), Size (val), u18 (val)
            local v1 = CFrame_2
                * Vector3.new(a1 * Size.X, Size.Y + 5, a2 * Size.Z)
            local v2 = workspace:Raycast(v1, CFrame_2.UpVector * -(Size.Y + 20), u18)

            return v2 and CFrame_2:PointToObjectSpace(v2.Position).Y or nil
        end

        local v2 = top(-0.4, 0)
        local v3 = top(0.4, 0)
        local v4 = top(0, -0.4)
        local v5 = top(0, 0.4)

        if v2 and v3 and v4 and v5 then
            local v6
            local v7 = math.abs(v2 - v3)
            local v8 = math.abs(v4 - v5)
            u310[Name] = if not (v7 + 0.05 < v8) then
                Vector3.new(if not (v2 <= v3) then -1 else 1, 0, 0)
            else
                Vector3.new(0, 0, if not (v4 < v5) then -1 else 1)

            return v6
        end

        return nil
    end

    local u312 = {}

    local function rampEdgesOf(a1) -- Line: 1709; upvalues: u312 (val), u271 (val)
        local X_4, Z_2, Z_3, Z_4, v1, v2, v3, v4, v5, v6, v7, v8, v9
        local Name = a1.Name
        local v10 = u312[Name]

        if v10 ~= nil then
            return v10 or nil
        end

        if not Name:lower():find("ramp") then
            u312[Name] = false
            return nil
        end

        local PrimaryPart = a1.PrimaryPart

        if not PrimaryPart then
            return nil
        end

        local u235 = RaycastParams.new()
        u235.FilterType = Enum.RaycastFilterType.Include
        u235.FilterDescendantsInstances = {PrimaryPart}
        local CFrame_2 = PrimaryPart.CFrame
        local Size = PrimaryPart.Size
        local Y = CFrame_2:PointToObjectSpace((a1:GetPivot()).Position).Y

        local function top(a1, a2) -- Line: 1735; upvalues: CFrame_2 (val), Size (val), u235 (val), Y (val)
            local v1 = CFrame_2 * Vector3.new(a1, Size.Y + 5, a2)
            local v2 = workspace:Raycast(v1, CFrame_2.UpVector * -(Size.Y + 20), u235)

            return v2 and CFrame_2:PointToObjectSpace(v2.Position).Y - Y or nil
        end

        local v11 = {}
        local v12 = (-1 / 0)

        for i, v in ipairs(u271) do
            if v.Y == 0 then
                v1 = Vector3.new(math.abs(v.Z), 0, (math.abs(v.X)))
                v5 = Size.X * math.abs(v.X)
                Z_2 = Size.Z
                Z_3 = v.Z
                v2 = v * (v5 + Z_2 * math.abs(Z_3)) / 2
                v3 = (Size.X * v1.X + Size.Z * v1.Z) / 2
                v4 = {}

                for i2, i3 in ipairs({-0.7, 0, 0.7}) do
                    v6 = v2 - v * 0.4 + v1 * (i3 * (v3 - 0.4))
                    X_4 = v6.X
                    Z_4 = v6.Z
                    v8 = CFrame_2 * Vector3.new(X_4, Size.Y + 5, Z_4)
                    v9 = workspace:Raycast(v8, CFrame_2.UpVector * -(Size.Y + 20), u235)
                    v7 = v9 and CFrame_2:PointToObjectSpace(v9.Position).Y - Y or nil

                    if v7 == nil then
                        v4 = nil
                        break
                    end

                    table.insert(v4, v7)

                    v12 = math.max(v12, v7)
                end

                v11[i] = v4
            end
        end

        if v12 == (-1 / 0) then
            return nil
        end

        local v13 = {}
        local v14 = 0

        for k, j in pairs(v11) do
            v2 = math.min(j[1], j[2], j[3])
            v3 = math.max(j[1], j[2], j[3])

            if v3 - v2 <= 0.2 then
                if v12 - 0.3 <= v2 then
                    v13[k] = "high"
                    v14 = v14 + 1
                elseif v3 <= 0.3 then
                    v13[k] = "low"
                end
            end
        end

        if v14 ~= 0 and v14 ~= 4 then
            u312[Name] = v13
            return v13
        end

        u312[Name] = false

        return nil
    end

    local u315 = OverlapParams.new()
    u315.FilterType = Enum.RaycastFilterType.Include

    local function slotOverlap(a1, a2, a3) -- Line: 1805; upvalues: u268 (val), u315 (val)
        local v1
        local v2 = {}

        for i, v in ipairs(u268) do
            v1 = workspace:FindFirstChild(v)

            if v1 then
                table.insert(v2, v1)
            end
        end

        local Crates = workspace:FindFirstChild("Crates")

        if Crates then
            table.insert(v2, Crates)
        end

        if #v2 == 0 then
            return nil
        end

        u315.FilterDescendantsInstances = v2
        local v3 = Vector3.new(math.max(a2.X / 2, 1), math.max(a2.Y / 2, 1), (math.max(a2.Z / 2, 1)))

        local function count(a1_2) -- Line: 1830; upvalues: a1 (val), u315 (upval), a3 (val)
            local PartBoundsInBox = workspace:GetPartBoundsInBox(a1, a1_2, u315)

            if not a3 then
                return #PartBoundsInBox
            end

            local v1 = 0

            for i, v in ipairs(PartBoundsInBox) do
                if not v:IsDescendantOf(a3) then
                    v1 = v1 + 1
                end
            end

            return v1
        end

        if count(v3) == 0 then
            return nil
        end

        if 0
            < (count((Vector3.new(math.max(a2.X * 0.35, 0.5), math.max(a2.Y * 0.35, 0.5), (math.max(a2.Z * 0.35, 0.5)))))) then
            return "fill"
        end

        return "clip"
    end

    local u319 = OverlapParams.new()
    u319.FilterType = Enum.RaycastFilterType.Exclude
    u319.RespectCanCollide = true

    local function slotBlocked(a1, a2) -- Line: 1862; upvalues: u268 (val), u319 (val)
        local v1 = {
            workspace:FindFirstChild("Vehicles"),
            workspace:FindFirstChild("_temp"),
            workspace:FindFirstChild("Projectiles"),
            (workspace:FindFirstChild("Crates")),
        }

        for i, v in ipairs(u268) do
            table.insert(v1, (workspace:FindFirstChild(v)))
        end

        u319.FilterDescendantsInstances = v1
        v1 = Vector3.new(math.max(a2.X - 1, 0.5), math.max(a2.Y - 1, 0.5), (math.max(a2.Z - 1, 0.5)))

        return #workspace:GetPartBoundsInBox(a1, v1, u319) > 0
    end

    local u326 = setmetatable(
        {},
        {__mode = "k"}
    )
    local u327 = 0

    local function v13(a1) -- Line: 1879; upvalues: u326 (val), u327 (ref)
        local v1 = u326[a1]

        if not v1 then
            u327 = u327 + 1
            u326[a1] = u327
        end

        return v1
    end

    local function yawOf(a1) -- Line: 1891
        local LookVector = a1.LookVector
        return (math.deg((math.atan2(-LookVector.X, -LookVector.Z))))
    end

    local function deckBox(a1) -- Line: 1897
        local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()

        if BoundingBox_2.Magnitude == 0 then
            return BoundingBox, BoundingBox_2
        end

        local Y = BoundingBox:PointToObjectSpace((a1:GetPivot()).Position).Y

        if (math.abs(Y - -BoundingBox_2.Y / 2)) <= 0.01 then
            return BoundingBox, BoundingBox_2
        end

        local v1 = BoundingBox_2.Y / 2 - Y

        if v1 <= 0.01 then
            return BoundingBox, BoundingBox_2
        end

        return BoundingBox * CFrame.new(0, Y + v1 / 2, 0),
            (Vector3.new(BoundingBox_2.X, v1, BoundingBox_2.Z))
    end

    local function gatherSlots(a1, a2, a3, a4)
        -- Line: 1920
        -- upvalues: deckBox (val), u268 (val), rampEdgesOf (val), u326 (val), u327 (ref), u271 (val), u288 (val)
        -- upvalues: u293 (val), u298 (val), u303 (val), u278 (val)
        local LookVector, LookVector_2, Unit, Unit_2, Unit_3, UpVector, Y_4, Y_5, _ipairs, lookAt, v1, v2, v3, v4, v5,
            v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23
        local PrimaryPart = a2 and a2.PrimaryPart
        local v24 = a1.Name:lower():find("ramp") ~= nil

        if not PrimaryPart then
            return {}, 0
        end

        local v25, v26 = deckBox(a1)

        if v26.Magnitude == 0 then
            return {}, 0
        end

        local v27 = a1:GetPivot():ToObjectSpace(v25)
        v25 = {}
        local v28, v29, v30 = a3, a4, a1

        for i, v in ipairs(u268) do
            v1 = workspace:FindFirstChild(v)
            _ipairs = ipairs

            for i2, i3 in _ipairs(
                v1 and v1:GetChildren() or {}
            ) do
                if i3:IsA("Model")
                    and i3:FindFirstChild("creator")
                    and (i3:GetPivot().Position - PrimaryPart.Position).Magnitude <= v29 * 2 then
                    v2, v3 = deckBox(i3)

                    if 0 < v3.Magnitude then
                        v4 = rampEdgesOf(i3)
                        v5 = u326[i3]

                        if not v5 then
                            u327 = u327 + 1
                            u326[i3] = u327
                        end

                        LookVector = v2.LookVector
                        v6 = math.deg((math.atan2(-LookVector.X, -LookVector.Z)))
                        v7 = math.round((v28 - v6) / 90) % 4
                        v8 = v7 % 2 == 1 and Vector3.new(v26.Z, v26.Y, v26.X)
                            or v26
                        v9 = CFrame.Angles(0, math.rad(v7 * 90), 0)
                        v10 = v6 + v7 * 90

                        for i4, j in ipairs(u271) do
                            v7 = Vector3.new(math.abs(j.X), math.abs(j.Y), (math.abs(j.Z)))
                            v16 = v2:VectorToWorldSpace(j)
                            v17 = v2.Position + v16 * (v3:Dot(v7) / 2)
                            v18 = 0
                            Unit_3 = v16
                            v19 = not (j.X == 0) and u288
                                or not (j.Y == 0) and u293 or u298
                            v20 = v4 and not (j.Y ~= 0) and v4[i4] or nil

                            if v20 then
                                v21 = v20 == "high"
                                Y_4 = v3.Y
                                Y_5 = v8.Y
                                v19 = u303

                                if not v24 then
                                    v18 = v21 and (Y_4 - Y_5) / 2 or (Y_5 - Y_4) / 2
                                else
                                    v18 = v21 and (Y_4 + Y_5) / 2 or -(Y_4 + Y_5) / 2
                                    v23 = v16 * v3:Dot(v7)
                                    UpVector = v2.UpVector
                                    Unit_3 = (v23 + UpVector * (v21 and Y_4 or -Y_4)).Unit
                                end
                            end

                            v20 = v2.UpVector * v18
                            v7 = (CFrame.new(v2.Position + v16 * (((v3:Dot(v7)) + v8:Dot(v7)) / 2) + v20))
                                * v2.Rotation
                                * v9
                            v21 = v17 + v20
                            v22 = {
                                key = ("%*|%*|%*"):format(v5, i4, 1),
                                pivot = v7 * v27:Inverse(),
                                centre = v7,
                                size = v26,
                            }
                            lookAt = CFrame.lookAt
                            LookVector_2 = 0.9 < (math.abs((Unit_3:Dot((Vector3.new(0, 1, 0))))))
                                and v2.LookVector
                                or Vector3.new(0, 1, 0)
                            v22.faceCF = lookAt(v21, v21 + Unit_3, LookVector_2)
                            v22.target = i3
                            v22.colour = v19
                            v22.yaw = v10

                            table.insert(v25, v22)
                        end

                        v11 = u278[i3.Name]
                        v12 = u278[v30.Name]

                        if v11 and v12 then
                            v10 = if v11.half ~= v12.half then 0 else 180
                            v9 = v11.diag - v12.diag
                            v8 = (CFrame.new(i3:GetPivot().Position + v2.UpVector * v9))
                                * v2.Rotation
                                * CFrame.Angles(0, math.rad(v10), 0)
                            v9 = v8 * v27
                            Unit = not (v11.half ~= "A") and Vector3.new(1, 0, -1).Unit
                                or Vector3.new(-1, 0, 1).Unit
                            v13 = v2.Position + v2.UpVector * (v3.Y / 2)
                            v14 = v2:VectorToWorldSpace(Unit)
                            Unit_2 = not (v12.half ~= "B") and Vector3.new(1, 0, -1).Unit
                                or Vector3.new(-1, 0, 1).Unit
                            v15 = v9 * (CFrame.new(Unit_2 * (v26.X / 6) * 1.4142135623730951))

                            table.insert(
                                v25,
                                {
                                    key = ("%*|diag|%*"):format(v5, v10),
                                    pivot = v8,
                                    centre = v9,
                                    size = v26,
                                    probeCentre = v15,
                                    probeSize = Vector3.new(3, v26.Y, 3),
                                    ignore = i3,
                                    faceCF = CFrame.lookAt(v13, v13 + v14, (Vector3.new(0, 1, 0))),
                                    target = i3,
                                    colour = u303,
                                    yaw = v6 + v10,
                                }
                            )
                        end
                    end
                end
            end
        end

        return v25, (math.max(v26.X, v26.Z))
    end

    local u332 = {}
    local u333 = nil
    local u334 = nil
    local u335 = 0
    local u336 = nil

    local function pointerFree() -- Line: 2055; upvalues: GamepadService (val)
        local GamepadCursorEnabled = true

        if shared.lAltPressed ~= true then
            GamepadCursorEnabled = GamepadService.GamepadCursorEnabled

            if not GamepadCursorEnabled then
                local UserInputService = game:GetService("UserInputService")
                GamepadCursorEnabled = UserInputService.TouchEnabled
                    and (not UserInputService.MouseEnabled or game:GetService("RunService"):IsStudio())
            end
        end

        return GamepadCursorEnabled
    end

    local function coneContainer() -- Line: 2059; upvalues: u333 (ref), u332 (ref)
        if u333 and u333.Parent then
            return u333
        end

        u333 = Instance.new("Folder")
        u333.Name = "SnapCones"
        u333.Parent = workspace
        u332 = {}

        return u333
    end

    local function snapLock(a1) -- Line: 2072; upvalues: u334 (ref), u335 (ref)
        u334 = if u334 ~= a1 then a1 else nil
        u335 = os.clock()
    end

    local function getCone(a1)
        -- Line: 2082
        -- upvalues: u332 (ref), u333 (ref), GamepadService (val), u336 (ref), u334 (ref), u335 (ref)
        local v1 = u332[a1]

        if v1 and v1.Parent then
            return v1
        end

        local u7 = Instance.new("ConeHandleAdornment")
        u7.Adornee = workspace.Terrain
        u7.Height = 1.5
        u7.Radius = 0.55
        u7.AlwaysOnTop = true
        u7.ZIndex = 1
        u7.Visible = false

        if not u333 or not u333.Parent then
            u333 = Instance.new("Folder")
            u333.Name = "SnapCones"
            u333.Parent = workspace
            u332 = {}
        end

        u7.Parent = u333
        u7.MouseButton1Down:Connect(function()
            -- Line: 2098
            -- upvalues: GamepadService (upval), u7 (ref), u336 (upval), u334 (upval), u335 (upval)
            local GamepadCursorEnabled = true

            if shared.lAltPressed ~= true then
                GamepadCursorEnabled = GamepadService.GamepadCursorEnabled

                if not GamepadCursorEnabled then
                    local UserInputService = game:GetService("UserInputService")
                    GamepadCursorEnabled = UserInputService.TouchEnabled
                        and (not UserInputService.MouseEnabled
                            or game:GetService("RunService"):IsStudio())
                end
            end

            if not GamepadCursorEnabled then
                return
            end

            local Attribute = u7:GetAttribute("slotkey")

            if Attribute and Attribute ~= u336 then
                u334 = if u334 ~= Attribute then Attribute else nil
                u335 = os.clock()
            end
        end)

        u7.MouseEnter:Connect(function() -- Line: 2110; upvalues: u7 (ref)
            u7:SetAttribute("hover", true)
        end)

        u7.MouseLeave:Connect(function() -- Line: 2114; upvalues: u7 (ref)
            u7:SetAttribute("hover", nil)
        end)

        u332[a1] = u7

        return u7
    end

    local function hideCones(a1) -- Line: 2123; upvalues: u332 (ref)
        local v1
        local v2 = #u332

        for i = a1 or 1, v2 do
            v1 = u332[i]

            if v1 then
                v1.Visible = false
                v1:SetAttribute("slotkey", nil)
            end
        end
    end

    function u134() -- Line: 2134; upvalues: u334 (ref), u336 (ref), hideCones (val)
        u334 = nil
        u336 = nil

        hideCones(1)
    end

    local function renderCones(a1, a2)
        -- Line: 2140
        -- upvalues: getCone (val), u334 (ref), u308 (val), u298 (val), hideCones (val)
        local TouchEnabled, UserInputService, v1, v2, v3, v4, v5
        local v6, v7 = a1, a2

        for i, v in ipairs(a1) do
            v3 = getCone(i)
            v3.CFrame = v.faceCF

            v3:SetAttribute("slotkey", v.key)

            v4 = v.key == v7
            v5 = v.key == u334
            UserInputService = game:GetService("UserInputService")
            TouchEnabled = UserInputService.TouchEnabled
                and (not UserInputService.MouseEnabled or game:GetService("RunService"):IsStudio())
            v1 = if not TouchEnabled then 1.5 else 2.4
            v2 = if not TouchEnabled then 0.55 else 1
            v3.Color3 = v5 and u308 or v.colour or u298
            v3.Transparency = if v4 then
                0.05
            else
                if not v3:GetAttribute("hover") then if not v.faint then 0.65 else 0.85 else 0.05
            v3.Height = v4 and v1 * 1.3 or v1
            v3.Radius = v4 and v2 * 1.15 or v2
            v3.Visible = true
        end

        hideCones(#v6 + 1)
    end

    local function coneAtScreenPoint(a1, a2, a3) -- Line: 2165; upvalues: u332 (ref)
        local Magnitude, v1, v2
        local CurrentCamera = workspace.CurrentCamera
        local v3 = nil
        local v4 = nil
        local v5, v6, v7 = a1, a2, a3

        for i, v in ipairs(u332) do
            if v.Visible then
                v1, v2 = CurrentCamera:WorldToScreenPoint(v.CFrame.Position)

                if v2 then
                    Magnitude = ((Vector2.new(v1.X, v1.Y)) - Vector2.new(v5, v6)).Magnitude

                    if Magnitude <= (v7 or 44) then
                        if not v4 or Magnitude < v4 then
                            v3 = v:GetAttribute("slotkey")
                            v4 = Magnitude
                        end
                    end
                end
            end
        end

        return v3
    end

    local function coneClickedJustNow() -- Line: 2186; upvalues: u335 (ref)
        return os.clock() - u335 < 0.25
    end

    local function probeSlot(a1) -- Line: 2197; upvalues: slotOverlap (val), slotBlocked (val)
        if not a1.probed then
            a1.probed = true
            a1.overlap = slotOverlap(a1.probeCentre or a1.centre, a1.probeSize or a1.size, a1.ignore)
            a1.blocked = slotBlocked(a1.centre, a1.size)
            local v1 = (if not a1.blocked then 0 else 0.75)
                + (if a1.overlap ~= "fill" then if a1.overlap ~= "clip" then 0 else 0.5 else 1.75)
            a1.faint = v1 > 0
            a1.rank = a1.score + v1
        end
    end

    local function chooseSnap(a1, a2, a3, a4, a5, a6)
        -- Line: 2211
        -- upvalues: gatherSlots (val), u134 (ref), distanceToBox (val), u334 (ref), u336 (ref), probeSlot (val)
        -- upvalues: renderCones (val)
        local Magnitude, v1, v2, v3, v4, v5, v6, v7
        local v8, v9 = gatherSlots(a1, a3, a4, a5)

        if #v8 == 0 then
            u134()
            return nil
        end

        local Position = a2.Position
        local LookVector = a2.LookVector
        local v10 = nil
        local rank = nil
        local v11 = nil
        local v12 = nil
        local v13 = nil

        for i, v in ipairs(v8) do
            v1 = (v.centre.Position - Position):Dot(LookVector)

            if v1 > 0 then
                v2 = Position + LookVector * v1
                v3 = v.centre:PointToObjectSpace(v2)
                v4 = v.size / 2
                v.depth = v1
                v.reach = distanceToBox(v2, v.centre, v.size)
                v5 = v3.X / v4.X
                v6 = v3.Y / v4.Y
                v7 = v3.Z / v4.Z
                v.score = Vector3.new(v5, v6, v7).Magnitude

                if v.key == u334 then
                    v12 = v
                end

                if v.key == u336 then
                    v13 = v
                end

                if v.reach <= 4.4624999999999995 then
                    probeSlot(v)

                    v4 = false

                    if not v10
                        or v.rank < rank - 0.01
                        or v.rank <= rank + 0.01 and v1 < v11 then
                        v4 = true
                    end

                    if v4 then
                        v10 = v
                        rank = v.rank
                        v11 = v1
                    end
                end
            end
        end

        if v13
            and v10
            and v13 ~= v10
            and v13.reach <= 4.4624999999999995
            and v13.rank <= rank + 0.35 then
            v10 = v13
        end

        if not v12 then
            u334 = nil
        else
            probeSlot(v12)

            if not (v12.reach <= 8.924999999999999) then
                u334 = nil
            else
                v10 = v12
            end
        end

        local Position_2 = v10 and v10.centre.Position or a6
        v12 = math.max(7, 1.2 * v9)
        v11 = {}

        for i2, i3 in ipairs(v8) do
            if i3.depth then
                Magnitude = (i3.faceCF.Position - Position_2).Magnitude

                if Magnitude <= v12 then
                    i3.dist = Magnitude
                    table.insert(v11, i3)
                end
            end
        end

        table.sort(
            v11,
            function(a1, a2) -- Line: 2298
                return a1.dist < a2.dist
            end
        )

        v13 = {}

        for i4, j in ipairs(v11) do
            if #v13 >= 12 then
                break
            end

            probeSlot(j)
            table.insert(v13, j)
        end

        u336 = v10 and v10.key or nil
        renderCones(v13, u336)

        if v10 then
            return v10.pivot, v10.yaw
        end

        return nil
    end

    function u0.snappingbutton(a1)
        -- Line: 2324
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        debug.profilebegin("createSnappingButton")

        if _G.snappingenabled == nil then
            _G.snappingenabled = false
        end

        local u12 = Color3.fromRGB(164, 255, 175)
        local u17 = Color3.fromRGB(255, 121, 121)
        local v1 = Instance.new("ImageButton", a1)

        v1.MouseButton1Down:Connect(playSelectSound)

        local u29 = squareButton(v1)
        u29:AddTag("structure")

        u29.Visible = false
        u29.LayoutOrder = 1
        u29.SizeConstraint = Enum.SizeConstraint.RelativeYY
        u29.Size = UDim2.new(0.9, 0, 0.9, 0)
        u29.Name = "Snapping"
        u29.BackgroundTransparency = 0.7
        u29.BorderSizePixel = 0
        u29.BackgroundColor3 = Color3.new(0, 0, 0)
        u29.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        u29.Image = "rbxassetid://89172466871396"
        u29.ImageTransparency = 1
        u29.ClipsDescendants = false
        v1 = Instance.new("UIStroke", u29)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        local u76 = Instance.new("ImageLabel", u29)
        u76.BackgroundTransparency = 1
        u76.Position = UDim2.new(0.5, 0, 0.45, 0)
        u76.AnchorPoint = Vector2.new(0.5, 0.5)
        u76.Image = "rbxassetid://89172466871396"
        u76.Size = UDim2.new(0.8, 0, 0.8, 0)
        u76.Name = "img"
        local v2 = Instance.new("TextLabel", u29)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            u29.Selectable = false
        end

        bindKeyLabel(v2, "snappingtoggle")

        v2.AnchorPoint = Vector2.new(0, 1)
        v2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v2.RichText = true
        v2.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v2)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v2.TextColor3 = Color3.new(1, 1, 1)
        v2.BorderSizePixel = 0
        v2.BackgroundTransparency = 0.4
        v2.TextXAlignment = Enum.TextXAlignment.Left
        v2.TextYAlignment = Enum.TextYAlignment.Center
        v2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v2.TextScaled = true
        v2.Size = UDim2.new(1, 0, 0.28, 0)
        v2.Name = "key"
        v2.ZIndex = 3
        v3 = Instance.new("TextLabel", u29)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "Snapping"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v2 = Instance.new("UIStroke", v3)
        v2.Thickness = 2
        v2.Color = u38
        v2.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = u29

        local function paint() -- Line: 2417; upvalues: u76 (val), u12 (val), u17 (val)
            u76.ImageColor3 = _G.snappingenabled and u12 or u17
        end

        local v4 = _G.snappingenabled and u12 or u17
        u76.ImageColor3 = v4
        local __G = _G

        function __G.snappingtoggle() -- Line: 2423; upvalues: u29 (val), u76 (val), u12 (val), u17 (val)
            if u29 and u29.Parent then
                _G.snappingenabled = not _G.snappingenabled
                u76.ImageColor3 = _G.snappingenabled and u12 or u17
            end
        end

        v4 = u29.MouseButton1Click:Connect(function() -- Line: 2434
            _G.snappingtoggle()
        end)

        table.insert(shared.turretConns, v4)
        debug.profileend()
    end

    function u0.freeplacebutton(a1)
        -- Line: 2443
        -- upvalues: u0 (val), squareButton (val), playSelectSound (val), u38 (val)
        local UserInputService = game:GetService("UserInputService")
        local TouchEnabled = UserInputService.TouchEnabled
            and (not UserInputService.MouseEnabled or game:GetService("RunService"):IsStudio())

        if not TouchEnabled or u0.barTile(a1, "FreePlace") then
            return
        end

        debug.profilebegin("createFreePlaceButton")

        if _G.freeplaceenabled == nil then
            _G.freeplaceenabled = false
        end

        local u36 = Color3.fromRGB(164, 255, 175)
        local u41 = Color3.fromRGB(255, 121, 121)
        local v1 = Instance.new("ImageButton", a1)

        v1.MouseButton1Down:Connect(playSelectSound)

        local u53 = squareButton(v1)
        u53:AddTag("structure")

        u53.Visible = false
        u53.LayoutOrder = 2
        u53.SizeConstraint = Enum.SizeConstraint.RelativeYY
        u53.Size = UDim2.new(0.9, 0, 0.9, 0)
        u53.Name = "FreePlace"
        u53.BackgroundTransparency = 0.7
        u53.BorderSizePixel = 0
        u53.BackgroundColor3 = Color3.new(0, 0, 0)
        u53.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        u53.Image = "rbxassetid://89172466871396"
        u53.ImageTransparency = 1
        u53.ClipsDescendants = false
        v1 = Instance.new("UIStroke", u53)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        local u100 = Instance.new("ImageLabel", u53)
        u100.BackgroundTransparency = 1
        u100.Position = UDim2.new(0.5, 0, 0.45, 0)
        u100.AnchorPoint = Vector2.new(0.5, 0.5)
        u100.Image = "rbxassetid://89172466871396"
        u100.Size = UDim2.new(0.8, 0, 0.8, 0)
        u100.Name = "img"
        local v2 = Instance.new("TextLabel", u53)
        v2.Size = UDim2.new(1, 0, 0.2, 0)
        v2.AnchorPoint = Vector2.new(1, 1)
        v2.Position = UDim2.new(1, 0, 1, 0)
        v2.TextXAlignment = Enum.TextXAlignment.Center
        v2.TextYAlignment = Enum.TextYAlignment.Center
        v2.Text = "Free Aim"
        v2.BackgroundTransparency = 1
        v2.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v2)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v2.TextColor3 = Color3.new(1, 1, 1)
        v2.BorderSizePixel = 0
        v2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v2.TextScaled = true
        v2.Name = "textshell"
        v2.Parent = u53

        local function paint() -- Line: 2515; upvalues: u100 (val), u36 (val), u41 (val)
            u100.ImageColor3 = _G.freeplaceenabled and u36 or u41
        end

        local v4 = _G.freeplaceenabled and u36 or u41
        u100.ImageColor3 = v4
        local __G = _G

        function __G.freeplacetoggle() -- Line: 2521; upvalues: u53 (val), u100 (val), u36 (val), u41 (val)
            if u53 and u53.Parent then
                _G.freeplaceenabled = not _G.freeplaceenabled

                if _G.freeplaceenabled then
                    shared.freeplaceAimPoint = workspace.CurrentCamera.ViewportSize / 2
                end

                u100.ImageColor3 = _G.freeplaceenabled and u36 or u41
            end
        end

        v4 = u53.MouseButton1Click:Connect(function() -- Line: 2536
            _G.freeplacetoggle()
        end)

        table.insert(shared.turretConns, v4)
        debug.profileend()
    end

    local function styledBarButton(a1, a2)
        -- Line: 2545
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val)
        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = a2
        v2.BackgroundTransparency = 0.7
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = Color3.new(0, 0, 0)
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = "rbxassetid://89172466871396"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value

        return v2
    end

    local function styledLabel(a1, a2, a3) -- Line: 2569; upvalues: u38 (val)
        local v1 = Instance.new("TextLabel", a1)
        v1.Size = UDim2.new(1, 0, a3, 0)
        v1.AnchorPoint = Vector2.new(1, 1)
        v1.Position = UDim2.new(1, 0, 1, 0)
        v1.TextXAlignment = Enum.TextXAlignment.Center
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.Text = a2
        v1.BackgroundTransparency = 1
        v1.TextStrokeTransparency = 1
        local v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 2
        v2.Color = u38
        v2.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Name = "textshell"
        v1.ZIndex = 3

        return v1
    end

    local function styledKeyLabel(a1, a2) -- Line: 2597; upvalues: bindKeyLabel (val), u38 (val)
        local v1 = Instance.new("TextLabel", a1)
        bindKeyLabel(v1, a2)

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 2
        v2.Color = u38
        v2.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3

        return v1
    end

    local u353 = {}
    __real_registers[4] = {
        id = "delete",
        action = "structuredeletemode",
        label = "REMOVE MODE",
        hint = "click one of your structures to remove it",
        colour = Color3.fromRGB(255, 66, 66),
    }
    __real_registers[5] = {
        id = "rotate",
        action = "structurerotatemode",
        label = "ROTATE MODE",
        hint = "click one of your structures, scroll to turn, click to set",
        colour = Color3.fromRGB(96, 236, 122),
    }
    __real_registers[6] = {
        id = "move",
        action = "structuremovemode",
        label = "MOVE MODE",
        hint = "click one of your structures, aim, click to set",
        colour = Color3.fromRGB(197, 122, 255),
    }
    u353[1] = __real_registers[4]
    u353[2] = __real_registers[5]
    u353[3] = __real_registers[6]

    function u0.structuretools(a1)
        -- Line: 2650
        -- upvalues: LocalPlayer (val), placementAim (val), Notification (val), RunService (val), Notifications (val)
        -- upvalues: u353 (val), u0 (val), styledBarButton (val), styledKeyLabel (val), styledLabel (val)
        -- upvalues: GamepadService (val), ReplicatedStorage (val)
        local __G_2
        local UserInputService = game:GetService("UserInputService")
        local chassis = a1.chassis
        local u8 = RaycastParams.new()
        u8.FilterType = Enum.RaycastFilterType.Include
        u8.IgnoreWater = true
        local u12 = RaycastParams.new()
        u12.IgnoreWater = true
        u12.CollisionGroup = "2MAP"
        u12.RespectCanCollide = true
        u12.ExcludeInstances = {workspace.Vehicles, chassis, workspace.Projectiles, workspace._temp}
        local u25 = OverlapParams.new()
        local u26 = nil
        local u27 = nil
        local u28 = nil
        local u29 = nil
        local u30 = nil
        local u31 = nil
        local u32 = nil
        local u33 = nil
        local u34 = nil
        local u35 = 0

        local function buildfolders() -- Line: 2673
            local v1
            local v2 = {}

            for i, v in ipairs({"breakables", "DestructibleObjects"}) do
                v1 = workspace:FindFirstChild(v)

                if v1 then
                    table.insert(v2, v1)
                end
            end

            return v2
        end

        local function ownstructure(a1) -- Line: 2687; upvalues: buildfolders (val), LocalPlayer (upval)
            local creator
            local v1 = buildfolders()
            local Parent = a1

            while Parent do
                if not Parent.Parent then
                    break
                end

                if table.find(v1, Parent.Parent) then
                    creator = Parent:IsA("Model") and Parent:FindFirstChild("creator")
                    return creator and not (creator.Value ~= LocalPlayer) and Parent or nil
                end

                Parent = Parent.Parent
            end

            return nil
        end

        local function aimtarget()
            -- Line: 2703
            -- upvalues: buildfolders (val), placementAim (upval), u8 (val), ownstructure (val)
            local v1 = buildfolders()

            if #v1 == 0 then
                return nil
            end

            local v2, v3 = placementAim()
            u8.FilterDescendantsInstances = v1
            v1 = workspace:Raycast(v3, v2.LookVector * 112.5, u8)

            return v1 and ownstructure(v1.Instance) or nil
        end

        local function sethighlight(a1, a2) -- Line: 2719; upvalues: u28 (ref), LocalPlayer (upval)
            if not a1 then
                if u28 then
                    u28.Adornee = nil
                end

                return
            end

            if not u28 then
                u28 = Instance.new("Highlight")
                u28.FillTransparency = 0.6
                u28.OutlineTransparency = 0
                u28.DepthMode = Enum.HighlightDepthMode.Occluded
                u28.Parent = LocalPlayer.PlayerGui
            end

            u28.FillColor = a2
            u28.OutlineColor = a2
            u28.Adornee = a1
        end

        local function overlapfilter() -- Line: 2741
            local v1 = {}

            for k, v in pairs(workspace.Vehicles:GetChildren()) do
                table.insert(v1, v)
            end

            for k2, i in pairs(workspace:GetChildren()) do
                if i:GetAttribute("radius") or i.Name == "crate" then
                    table.insert(v1, i)
                end
            end

            return v1
        end

        local function validcf(a1) -- Line: 2757; upvalues: chassis (val), u34 (ref), u25 (val), overlapfilter (val)
            if chassis.PrimaryPart and u34 then
                if 41.10000000000001 < (a1.Position - chassis.PrimaryPart.Position).Magnitude then
                    return false
                end

                u25.IncludeInstances = overlapfilter()

                return #workspace:GetPartBoundsInBox(a1, u34, u25) == 0
            end

            return false
        end

        local function paintghost(a1) -- Line: 2771; upvalues: u31 (ref), u26 (ref)
            local colour

            if not u31 then
                return
            end

            local v1 = a1

            for k, v in pairs(u31:GetDescendants()) do
                if v:IsA("BasePart") then
                    colour = v1 and u26.colour or Color3.fromRGB(255, 44, 44)
                    v.Color = colour
                    v.Transparency = if not v1 then 0.75 else 0.5
                end

                if v.Name == "hitbox" then
                    v.Transparency = 1
                end
            end
        end

        local function drop()
            -- Line: 2788
            -- upvalues: u31 (ref), u30 (ref), u32 (ref), u33 (ref), u34 (ref), u35 (ref)
            if u31 then
                u31:Destroy()

                u31 = nil
            end

            u30 = nil
            u32 = nil
            u33 = nil
            u34 = nil
            u35 = 0
        end

        local function pick(a1)
            -- Line: 2801
            -- upvalues: u31 (ref), u30 (ref), u32 (ref), u33 (ref), u34 (ref), u35 (ref), paintghost (val)
            if u31 then
                u31:Destroy()

                u31 = nil
            end

            u30 = nil
            u32 = nil
            u33 = nil
            u34 = nil
            u35 = 0
            u30 = a1
            u33 = a1:GetPivot()
            u34 = (a1:GetExtentsSize()) + Vector3.new(1, 1, 1)
            u32 = u33
            local v1 = a1:Clone()

            for k, v in pairs(v1:GetDescendants()) do
                if v:IsA("BasePart") then
                    v.Anchored = true
                    v.CanCollide = false
                    v.CanQuery = false
                    v.CanTouch = false
                    v.CollisionGroup = "1IGNORED"
                    v.Transparency = 0.5
                elseif v:IsA("ProximityPrompt")
                    or v:IsA("Sound")
                    or v:IsA("BaseScript")
                    or v:IsA("ParticleEmitter") then
                    v:Destroy()
                end
            end

            v1.Parent = workspace._temp
            u31 = v1

            paintghost(true)
        end

        local setmode = nil
        local u46 = nil

        local function step()
            -- Line: 2833
            -- upvalues: u26 (ref), chassis (val), LocalPlayer (upval), setmode (ref), u30 (ref), u31 (ref), u32 (ref)
            -- upvalues: u33 (ref), u34 (ref), u35 (ref), placementAim (upval), u12 (val), paintghost (val), u25 (val)
            -- upvalues: overlapfilter (val), u28 (ref), u29 (ref), buildfolders (val), u8 (val), ownstructure (val)
            if not u26 then
                return
            end

            if chassis and chassis.Parent and not chassis:GetAttribute("Dead") then
                local Vehicles = workspace.Vehicles
                local Attribute = LocalPlayer:GetAttribute("CrewChassis")
                    or ("Chassis%*"):format(LocalPlayer.Name)

                if Vehicles:FindFirstChild(Attribute) then
                    local v1, v2, v3

                    if not u30 then
                        v2 = buildfolders()

                        if #v2 ~= 0 then
                            local v4
                            v3, v4 = placementAim()
                            u8.FilterDescendantsInstances = v2
                            v2 = workspace:Raycast(v4, v3.LookVector * 112.5, u8)
                            v1 = v2 and ownstructure(v2.Instance) or nil
                        else
                            v1 = nil
                        end

                        v1 = v1
                        local colour_2 = u26.colour

                        if not v1 then
                            if not u28 then
                                return
                            end

                            u28.Adornee = nil

                            return
                        end

                        if not u28 then
                            u28 = Instance.new("Highlight")
                            u28.FillTransparency = 0.6
                            u28.OutlineTransparency = 0
                            u28.DepthMode = Enum.HighlightDepthMode.Occluded
                            u28.Parent = LocalPlayer.PlayerGui
                        end

                        u28.FillColor = colour_2
                        u28.OutlineColor = colour_2
                        u28.Adornee = v1

                        return
                    end

                    if not u30.Parent then
                        if u31 then
                            u31:Destroy()

                            u31 = nil
                        end

                        u30 = nil
                        u32 = nil
                        u33 = nil
                        u34 = nil
                        u35 = 0

                        return
                    end

                    if u26.id ~= "move" then
                        u32 = (CFrame.new(u33.Position))
                            * CFrame.Angles(0, math.rad(u35 * 15), 0)
                            * u33.Rotation
                    else
                        v1, v2 = placementAim()
                        v3 = workspace:Raycast(v2, v1.LookVector * 112.5, u12)

                        if v3 then
                            u32 = (CFrame.new(v3.Position)) * u33.Rotation
                        end
                    end

                    u31:PivotTo(u32)

                    v3 = u32

                    if not chassis.PrimaryPart or not u34 then
                        v2 = false
                    elseif not (41.10000000000001
                        < (v3.Position - chassis.PrimaryPart.Position).Magnitude) then
                        u25.IncludeInstances = overlapfilter()
                        v2 = #workspace:GetPartBoundsInBox(v3, u34, u25) == 0
                    else
                        v2 = false
                    end

                    paintghost(v2)

                    v1 = u30
                    local colour = u26.colour

                    if not v1 then
                        if not u28 then
                            return
                        end

                        u28.Adornee = nil

                        return
                    end

                    if not u28 then
                        u28 = Instance.new("Highlight")
                        u28.FillTransparency = 0.6
                        u28.OutlineTransparency = 0
                        u28.DepthMode = Enum.HighlightDepthMode.Occluded
                        u28.Parent = LocalPlayer.PlayerGui
                    end

                    u28.FillColor = colour
                    u28.OutlineColor = colour
                    u28.Adornee = v1

                    return
                end
            end

            setmode(nil)
        end

        local function disarmplacements() -- Line: 2872
            local _ipairs = ipairs
            local placementStops = shared.placementStops or {}

            for i, v in _ipairs(placementStops) do
                pcall(v, true, true)
            end
        end

        function setmode(a1)
            -- Line: 2878
            -- upvalues: u26 (ref), u31 (ref), u30 (ref), u32 (ref), u33 (ref), u34 (ref), u35 (ref), u28 (ref)
            -- upvalues: u29 (ref), u27 (ref), Notification (upval), disarmplacements (val), RunService (upval)
            -- upvalues: step (val), Notifications (upval), u46 (ref)
            if u26 == a1 then
                return
            end

            if u31 then
                u31:Destroy()

                u31 = nil
            end

            u30 = nil
            u32 = nil
            u33 = nil
            u34 = nil
            u35 = 0

            if u28 then
                u28.Adornee = nil
            end

            u29 = nil

            if u27 then
                Notification.Dismiss(u27)

                u27 = nil
            end

            u26 = a1

            if not a1 then
                _G.canscroll = true
                shared.structureToolActive = false

                RunService:UnbindFromRenderStep("structuretools")
            else
                disarmplacements()

                _G.canscroll = false
                shared.structureToolActive = true

                RunService:BindToRenderStep("structuretools", Enum.RenderPriority.Camera.Value, step)

                u27 = Notification.NewPersistent(
                    Notifications,
                    ("%* - %*"):format(a1.label, a1.hint),
                    true,
                    {TextColor3 = a1.colour}
                )
            end

            if u46 then
                u46()
            end
        end

        local __G = _G

        function __G.structuremodeexit() -- Line: 2915; upvalues: setmode (ref)
            setmode(nil)
        end

        for i, v in ipairs(u353) do
            __G_2 = _G

            __G_2[v.action] = function() -- Line: 2920; upvalues: chassis (val), u26 (ref), v (val), setmode (ref)
                if chassis and chassis.Parent then
                    if u26 == v then
                        setmode(nil)
                        return
                    end

                    setmode(v)
                end
            end
        end

        ;(function()
            -- Line: 2933
            -- upvalues: a1 (val), u353 (upval), u0 (upval), styledBarButton (upval), styledKeyLabel (upval)
            -- upvalues: styledLabel (upval), u46 (ref), u26 (ref), setmode (ref)
            local frameBox = a1.frameBox
            local u3 = u353[1]

            if frameBox and frameBox.Parent and not u0.barTile(frameBox, "Remove") then
                local u13 = styledBarButton(frameBox, "Remove")
                u13:AddTag("structure")

                u13.Visible = false
                u13.LayoutOrder = 3
                local u24 = Instance.new("ImageLabel", u13)
                u24.BackgroundTransparency = 1
                u24.Position = UDim2.new(0.5, 0, 0.45, 0)
                u24.AnchorPoint = Vector2.new(0.5, 0.5)
                u24.Image = "rbxassetid://3944676352"
                u24.Size = UDim2.new(0.8, 0, 0.8, 0)
                u24.Name = "img"

                styledKeyLabel(u13, u3.action)
                styledLabel(u13, "Remove", 0.2)

                local u57 = Color3.fromRGB(164, 255, 175)
                local u62 = Color3.fromRGB(255, 121, 121)

                function u46()
                    -- Line: 2962
                    -- upvalues: u13 (val), u26 (upval), u3 (val), u24 (val), u57 (val), u62 (val)
                    if not u13.Parent then
                        return
                    end

                    local v1 = u26 == u3
                    local UIStroke = u13:FindFirstChildOfClass("UIStroke")

                    if UIStroke then
                        UIStroke.Thickness = if not v1 then 0 else 2
                    end

                    u13.BackgroundTransparency = if not v1 then 0.7 else 0.35
                    u24.ImageColor3 = v1 and u57 or u62
                end

                u46()

                table.insert(
                    shared.turretConns,
                    (u13.MouseButton1Click:Connect(function()
                        -- Line: 2980
                        -- upvalues: u26 (upval), u3 (val), setmode (upval)
                        if u26 == u3 then
                            setmode(nil)
                            return
                        end

                        setmode(u3)
                    end))
                )
            end
        end)()

        local function confirm(a1_2)
            -- Line: 2991
            -- upvalues: u26 (ref), a1 (val), GamepadService (upval), LocalPlayer (upval), u29 (ref), u28 (ref)
            -- upvalues: ReplicatedStorage (upval), u30 (ref), u32 (ref), chassis (val), u34 (ref), u25 (val)
            -- upvalues: overlapfilter (val), Notification (upval), Notifications (upval), u31 (ref), u33 (ref)
            -- upvalues: u35 (ref), pick (val)
            local structuremove, v1, v2

            if not u26 then
                return
            end

            if not a1_2 then
                local X = a1.mouse.X
                local Y = a1.mouse.Y

                if shared.lAltPressed then
                    for i, v in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                        if v.Active then
                            if true then
                                return
                            end

                            if u26.id == "delete" then
                                v1 = u29

                                if v1 and v1.Parent then
                                    if u28 then
                                        u28.Adornee = nil
                                    end

                                    u29 = nil
                                    ;(ReplicatedStorage:WaitForChild("refund")):InvokeServer(v1)
                                end

                                return
                            end

                            if not u30 then
                                if u29 then
                                    pick(u29)
                                end

                                return
                            end

                            v2 = u32

                            if not chassis.PrimaryPart or not u34 then
                                v1 = false
                            elseif not (41.10000000000001
                                < (v2.Position - chassis.PrimaryPart.Position).Magnitude) then
                                u25.IncludeInstances = overlapfilter()
                                v1 = #workspace:GetPartBoundsInBox(v2, u34, u25) == 0
                            else
                                v1 = false
                            end

                            if not v1 then
                                Notification.New(
                                    Notifications,
                                    "That structure can't go there!",
                                    false,
                                    {TextColor3 = Color3.fromRGB(255, 176, 97)}
                                )
                                return
                            end

                            structuremove = ReplicatedStorage:WaitForChild("structuremove", 3)

                            if not (structuremove and structuremove:InvokeServer(u30, u32)) then
                                Notification.New(
                                    Notifications,
                                    "That structure can't go there!",
                                    false,
                                    {TextColor3 = Color3.fromRGB(255, 176, 97)}
                                )
                                return
                            end

                            if u31 then
                                u31:Destroy()

                                u31 = nil
                            end

                            u30 = nil
                            u32 = nil
                            u33 = nil
                            u34 = nil
                            u35 = 0

                            return
                        end
                    end
                elseif GamepadService.GamepadCursorEnabled then
                    for i2, i3 in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                        if i3.Active then
                            if true then
                                return
                            end

                            if u26.id == "delete" then
                                v1 = u29

                                if v1 and v1.Parent then
                                    if u28 then
                                        u28.Adornee = nil
                                    end

                                    u29 = nil
                                    ;(ReplicatedStorage:WaitForChild("refund")):InvokeServer(v1)
                                end

                                return
                            end

                            if not u30 then
                                if u29 then
                                    pick(u29)
                                end

                                return
                            end

                            v2 = u32

                            if not chassis.PrimaryPart or not u34 then
                                v1 = false
                            elseif not (41.10000000000001
                                < (v2.Position - chassis.PrimaryPart.Position).Magnitude) then
                                u25.IncludeInstances = overlapfilter()
                                v1 = #workspace:GetPartBoundsInBox(v2, u34, u25) == 0
                            else
                                v1 = false
                            end

                            if not v1 then
                                Notification.New(
                                    Notifications,
                                    "That structure can't go there!",
                                    false,
                                    {TextColor3 = Color3.fromRGB(255, 176, 97)}
                                )
                                return
                            end

                            structuremove = ReplicatedStorage:WaitForChild("structuremove", 3)

                            if not (structuremove and structuremove:InvokeServer(u30, u32)) then
                                Notification.New(
                                    Notifications,
                                    "That structure can't go there!",
                                    false,
                                    {TextColor3 = Color3.fromRGB(255, 176, 97)}
                                )
                                return
                            end

                            if u31 then
                                u31:Destroy()

                                u31 = nil
                            end

                            u30 = nil
                            u32 = nil
                            u33 = nil
                            u34 = nil
                            u35 = 0

                            return
                        end
                    end
                end

                if false then
                    return
                end
            end

            if u26.id == "delete" then
                v1 = u29

                if v1 and v1.Parent then
                    if u28 then
                        u28.Adornee = nil
                    end

                    u29 = nil
                    ;(ReplicatedStorage:WaitForChild("refund")):InvokeServer(v1)
                end

                return
            end

            if not u30 then
                if u29 then
                    pick(u29)
                end

                return
            end

            v2 = u32

            if not chassis.PrimaryPart or not u34 then
                v1 = false
            elseif not (41.10000000000001 < (v2.Position - chassis.PrimaryPart.Position).Magnitude) then
                u25.IncludeInstances = overlapfilter()
                v1 = #workspace:GetPartBoundsInBox(v2, u34, u25) == 0
            else
                v1 = false
            end

            if not v1 then
                Notification.New(
                    Notifications,
                    "That structure can't go there!",
                    false,
                    {TextColor3 = Color3.fromRGB(255, 176, 97)}
                )
                return
            end

            structuremove = ReplicatedStorage:WaitForChild("structuremove", 3)

            if not (structuremove and structuremove:InvokeServer(u30, u32)) then
                Notification.New(
                    Notifications,
                    "That structure can't go there!",
                    false,
                    {TextColor3 = Color3.fromRGB(255, 176, 97)}
                )
                return
            end

            if u31 then
                u31:Destroy()

                u31 = nil
            end

            u30 = nil
            u32 = nil
            u33 = nil
            u34 = nil
            u35 = 0
        end

        table.insert(
            shared.turretConns,
            (a1.mouse.Button1Down:Connect(function() -- Line: 3034; upvalues: u26 (ref), confirm (val)
                if u26 then
                    confirm()
                end
            end))
        )

        table.insert(
            shared.turretConns,
            (a1.mouse.Button2Down:Connect(function()
                -- Line: 3040
                -- upvalues: u26 (ref), u30 (ref), u31 (ref), u32 (ref), u33 (ref), u34 (ref), u35 (ref)
                if u26 and u30 then
                    if u31 then
                        u31:Destroy()

                        u31 = nil
                    end

                    u30 = nil
                    u32 = nil
                    u33 = nil
                    u34 = nil
                    u35 = 0
                end
            end))
        )

        table.insert(
            shared.turretConns,
            (a1.mouse.WheelForward:Connect(function() -- Line: 3046; upvalues: u26 (ref), u30 (ref), u35 (ref)
                if u26 and u26.id == "rotate" and u30 then
                    u35 = u35 + 1
                end
            end))
        )

        table.insert(
            shared.turretConns,
            (a1.mouse.WheelBackward:Connect(function() -- Line: 3052; upvalues: u26 (ref), u30 (ref), u35 (ref)
                if u26 and u26.id == "rotate" and u30 then
                    u35 = u35 - 1
                end
            end))
        )

        table.insert(
            shared.turretConns,
            (UserInputService.InputBegan:Connect(function(a1, a2)
                -- Line: 3058
                -- upvalues: u26 (ref), GamepadService (upval), UserInputService (val), LocalPlayer (upval)
                -- upvalues: confirm (val)
                local GamepadEnabled_2, UserInputService_3, X, Y, v1
                local GamepadEnabled = false

                if a1.KeyCode == Enum.KeyCode.ButtonR2 then
                    local UserInputService_2 = game:GetService("UserInputService")
                    GamepadEnabled = UserInputService_2.GamepadEnabled
                        and (not UserInputService_2.MouseEnabled
                            and not UserInputService_2.TouchEnabled
                            or game:GetService("RunService"):IsStudio())

                    if GamepadEnabled then
                        GamepadEnabled = true

                        if shared.placingArmed ~= true then
                            GamepadEnabled = shared.structureToolActive == true
                        end
                    end
                end

                if not u26 then
                    return
                end

                if GamepadEnabled then
                    if not a1.UserInputType.Name:match("^Gamepad") then
                        return
                    end

                    if GamepadService.GamepadCursorEnabled then
                        v1 = (UserInputService:GetMouseLocation())
                            - game:GetService("GuiService"):GetGuiInset()
                        X = v1.X
                        Y = v1.Y

                        if shared.lAltPressed then
                            for i4, j in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                                if j.Active then
                                    if true then
                                        return
                                    end

                                    confirm(true)

                                    return
                                end
                            end
                        elseif GamepadService.GamepadCursorEnabled then
                            for i5, k in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                                if k.Active then
                                    if true then
                                        return
                                    end

                                    confirm(true)

                                    return
                                end
                            end
                        end

                        if false then
                            return
                        end

                        confirm(true)

                        return
                    end

                    UserInputService_3 = game:GetService("UserInputService")
                    GamepadEnabled_2 = UserInputService_3.GamepadEnabled
                        and (not UserInputService_3.MouseEnabled
                            and not UserInputService_3.TouchEnabled
                            or game:GetService("RunService"):IsStudio())

                    if not GamepadEnabled_2 then
                        return
                    end

                    confirm(true)

                    return
                end

                if not a2 and a1.KeyCode == Enum.KeyCode.ButtonA then
                    if not a1.UserInputType.Name:match("^Gamepad") then
                        return
                    end

                    if not GamepadService.GamepadCursorEnabled then
                        UserInputService_3 = game:GetService("UserInputService")
                        GamepadEnabled_2 = UserInputService_3.GamepadEnabled
                            and (not UserInputService_3.MouseEnabled
                                and not UserInputService_3.TouchEnabled
                                or game:GetService("RunService"):IsStudio())

                        if not GamepadEnabled_2 then
                            return
                        end

                        confirm(true)

                        return
                    end

                    v1 = (UserInputService:GetMouseLocation()) - game:GetService("GuiService"):GetGuiInset()
                    X = v1.X
                    Y = v1.Y

                    if shared.lAltPressed then
                        for i, v in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                            if v.Active then
                                if true then
                                    return
                                end

                                confirm(true)

                                return
                            end
                        end
                    elseif GamepadService.GamepadCursorEnabled then
                        for i2, i3 in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                            if i3.Active then
                                if true then
                                    return
                                end

                                confirm(true)

                                return
                            end
                        end
                    end

                    if false then
                        return
                    end

                    confirm(true)
                end
            end))
        )

        table.insert(
            shared.turretConns,
            (chassis.Destroying:Connect(function() -- Line: 3084; upvalues: setmode (ref), u28 (ref)
                setmode(nil)

                if u28 then
                    u28:Destroy()

                    u28 = nil
                end
            end))
        )
    end

    __real_registers[4] = function() -- Line: 3097
        local v1 = tonumber(shared.BottomBarScale)

        if not v1 then
            return 1
        end

        return (math.clamp(v1, 0.5, 2))
    end

    local u374 = nil

    __real_registers[6] = function() -- Line: 3107; upvalues: u374 (ref)
        local v1
        local v2 = tonumber(shared.BottomBarScale)
        v2 = 0.025 * (if v2 then math.clamp(v2, 0.5, 2) else 1)
        local v3 = 40 * v1

        if u374 then
            local CurrentCamera = workspace.CurrentCamera
            local v4 = v2 * (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) + v3

            if u374 < v4 then
                return 0, u374
            end
        end

        return v2, v3
    end

    local u376 = 0
    local u377 = 0
    local u378 = nil
    local u379 = nil
    local u380 = false
    local u381 = nil

    local function barSafeArea() -- Line: 3129; upvalues: LocalPlayer (val)
        local PlayerGui = LocalPlayer.PlayerGui
        local SafeAreaProbe = PlayerGui:FindFirstChild("SafeAreaProbe")

        if not SafeAreaProbe then
            SafeAreaProbe = Instance.new("ScreenGui")
            SafeAreaProbe.Name = "SafeAreaProbe"
            SafeAreaProbe.ResetOnSpawn = false
            SafeAreaProbe.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
            SafeAreaProbe.Parent = PlayerGui
        end

        return SafeAreaProbe
    end

    local function barMinimap(a1) -- Line: 3142; upvalues: LocalPlayer (val)
        local GameGui = LocalPlayer.PlayerGui:FindFirstChild("GameGui")
        local Enabled = GameGui
            and GameGui:IsA("LayerCollector") and GameGui.Enabled and GameGui:FindFirstChild("MapBG")

        if Enabled
            and Enabled:IsA("GuiObject")
            and Enabled.Visible
            and 0 < Enabled.AbsoluteSize.X then
            local AbsolutePosition = a1.AbsolutePosition
            local AbsoluteSize_2 = a1.AbsoluteSize
            local AbsolutePosition_2 = Enabled.AbsolutePosition
            local AbsoluteSize = Enabled.AbsoluteSize

            if not (AbsolutePosition_2.X < AbsolutePosition.X + AbsoluteSize_2.X / 2)
                and not (AbsolutePosition_2.Y + AbsoluteSize.Y
                    < AbsolutePosition.Y + AbsoluteSize_2.Y * 0.65) then
                return Enabled
            end

            return nil
        end

        return nil
    end

    local function barSpan(a1) -- Line: 3156; upvalues: u379 (ref), LocalPlayer (val), barMinimap (val)
        local v1
        local X = a1.AbsolutePosition.X
        local X_2 = a1.AbsoluteSize.X
        local CurrentCamera = workspace.CurrentCamera
        local Y = CurrentCamera and CurrentCamera.ViewportSize.Y or 1080
        local v2 = X + X_2 / 2
        local v3 = X + math.round(0.35 * Y)
        local v4 = u379

        if v4 and v4.Parent and v4.Visible then
            v1 = v4:FindFirstAncestorWhichIsA("LayerCollector")

            if v1 and v1.Enabled then
                v3 = v4.AbsolutePosition.X + v4.AbsoluteSize.X + 6
            end
        end

        local PlayerGui = LocalPlayer.PlayerGui
        v4 = PlayerGui:FindFirstChild("SafeAreaProbe")

        if not v4 then
            v4 = Instance.new("ScreenGui")
            v4.Name = "SafeAreaProbe"
            v4.ResetOnSpawn = false
            v4.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
            v4.Parent = PlayerGui
        end

        local X_3 = X
        local v5 = X + X_2

        if 0 < v4.AbsoluteSize.X then
            X_3 = v4.AbsolutePosition.X
            v5 = v4.AbsolutePosition.X + v4.AbsoluteSize.X
        end

        v3 = math.max(v3, X_3 + 10)
        v1 = math.min(2 * v2 - v3, v5 - 10)
        v5 = barMinimap(a1)

        if v5 then
            v1 = math.min(v1, v5.AbsolutePosition.X - 6)
        end

        v5 = game:GetService("UserInputService")
        local TouchEnabled = v5.TouchEnabled
            and (not v5.MouseEnabled or game:GetService("RunService"):IsStudio())

        if not TouchEnabled then
            v4 = math.min(v2 - v3, v1 - v2)
            v3 = v2 - v4
            v1 = v2 + v4
        end

        return (math.round((v3 + v1) / 2 - v2)), (math.round((math.max(v1 - v3, 0.3 * X_2))))
    end

    local function barRowWidth(a1) -- Line: 3187; upvalues: u378 (ref)
        if u378 then
            return u378
        end

        local CurrentCamera = workspace.CurrentCamera

        return a1.AbsoluteSize.X
            - math.round(0.7 * (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080))
    end

    local function queueBarSpan() -- Line: 3196; upvalues: u380 (ref), u381 (ref)
        if u380 then
            return
        end

        u380 = true
        task.defer(function() -- Line: 3201; upvalues: u380 (upval), u381 (upval)
            u380 = false

            if u381 then
                u381()
            end
        end)
    end

    local function watchBarSpan(a1, a2) -- Line: 3209; upvalues: queueBarSpan (val)
        local _shared = shared
        local connTblShell = shared.connTblShell or {}
        _shared.connTblShell = connTblShell

        for i, v in ipairs(a2) do
            table.insert(shared.connTblShell, ((a1:GetPropertyChangedSignal(v)):Connect(queueBarSpan)))
        end
    end

    function u0.setBarAnchor(a1) -- Line: 3216; upvalues: u379 (ref), watchBarSpan (val), u380 (ref), u381 (ref)
        u379 = a1

        if typeof(a1) ~= "Instance" then
            return
        end

        watchBarSpan(
            a1,
            {"AbsolutePosition", "AbsoluteSize", "Visible"}
        )

        local v1 = a1:FindFirstAncestorWhichIsA("LayerCollector")

        if v1 then
            watchBarSpan(
                v1,
                {"Enabled"}
            )
        end

        if u380 then
            return
        end

        u380 = true
        task.defer(function() -- Line: 3201; upvalues: u380 (upval), u381 (upval)
            u380 = false

            if u381 then
                u381()
            end
        end)
    end

    local function v17(a1) -- Line: 3229
        return 0.018 * a1 + 11
    end

    local function mgBarPosition(a1, a2) -- Line: 3235; upvalues: u374 (ref), keysHidden (ref), u376 (ref), u377 (ref)
        local v1, v2, v3
        local v4 = tonumber(shared.BottomBarScale)
        v4 = 0.025 * (if v4 then math.clamp(v4, 0.5, 2) else 1)
        local v5 = 40 * v3

        if not u374 then
            v1 = v4
            v2 = v5
        else
            local CurrentCamera = workspace.CurrentCamera
            local v6 = v4 * (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) + v5

            if not (u374 < v6) then
                v1 = v4
                v2 = v5
            else
                v1 = 0
                v2 = u374
            end
        end

        v3 = v1 * a1.AbsoluteSize.Y + v2
        v2 = 0.9 * v3

        return UDim2.new(0.5, u376, 1, u377 - ((math.round((v3 + v2) / 2)) + math.round(v2 * (if not keysHidden() then 0.38 else 0))) - 6 - math.round(a2 or 0))
    end

    local function batteryBarPosition(a1)
        -- Line: 3243
        -- upvalues: u374 (ref), keysHidden (ref), u376 (ref), u377 (ref)
        local v1, v2, v3
        local v4 = tonumber(shared.BottomBarScale)
        v4 = 0.025 * (if v4 then math.clamp(v4, 0.5, 2) else 1)
        local v5 = 40 * v3

        if not u374 then
            v1 = v4
            v2 = v5
        else
            local CurrentCamera = workspace.CurrentCamera
            local v6 = v4 * (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) + v5

            if not (u374 < v6) then
                v1 = v4
                v2 = v5
            else
                v1 = 0
                v2 = u374
            end
        end

        v3 = 1 + ((if not keysHidden() then 0.38 else 0) - 0.28) * 0.9

        return UDim2.new(0.5, u376, 0.99 - v1 * v3, -(v2 * v3 + 35) - (a1 or 0) + u377)
    end

    local function mgRow(a1)
        -- Line: 3249
        -- upvalues: mgBarPosition (val), u378 (ref), applyAutoFlex (ref), rowShade (val)
        local v1
        local Parent = a1

        if Parent then
            Parent = a1.Parent
        end

        if not Parent then
            return nil
        end

        local MGBar = Parent:FindFirstChild("MGBar")

        if MGBar then
            return MGBar
        end

        local Frame = Instance.new("Frame")
        Frame.AnchorPoint = Vector2.new(0.5, 1)
        Frame.Position = mgBarPosition(Parent, shared.structureRowShift)
        Frame.Name = "MGBar"
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0

        local function sizeMGBar() -- Line: 3266; upvalues: Frame (val), Parent (val), u378 (upval)
            local v1
            local CurrentCamera = workspace.CurrentCamera
            local Y = CurrentCamera and CurrentCamera.ViewportSize.Y or 1080
            local new = UDim2.new

            if not u378 then
                local CurrentCamera_2 = workspace.CurrentCamera
                v1 = Parent.AbsoluteSize.X
                    - math.round(0.7 * (CurrentCamera_2 and CurrentCamera_2.ViewportSize.Y or 1080))
            else
                v1 = u378
            end

            Frame.Size = new(0, v1, 0, (math.round(0.018 * Y + 11)))
        end

        local CurrentCamera = workspace.CurrentCamera
        local Y = CurrentCamera and CurrentCamera.ViewportSize.Y or 1080
        local new = UDim2.new

        if not u378 then
            local CurrentCamera_2 = workspace.CurrentCamera
            v1 = Parent.AbsoluteSize.X
                - math.round(0.7 * (CurrentCamera_2 and CurrentCamera_2.ViewportSize.Y or 1080))
        else
            v1 = u378
        end

        Frame.Size = new(0, v1, 0, (math.round(0.018 * Y + 11)))
        local CurrentCamera_3 = workspace.CurrentCamera

        if CurrentCamera_3 then
            table.insert(shared.connTblShell, ((CurrentCamera_3:GetPropertyChangedSignal("ViewportSize")):Connect(sizeMGBar)))
        end

        Frame:AddTag("dronehide")

        local v2 = Instance.new("UIListLayout", Frame)
        v2.Padding = UDim.new(0.005, 0)
        v2.FillDirection = Enum.FillDirection.Horizontal
        v2.HorizontalAlignment = Enum.HorizontalAlignment.Center
        v2.VerticalAlignment = Enum.VerticalAlignment.Center
        v2.SortOrder = Enum.SortOrder.LayoutOrder
        Frame.Parent = Parent

        applyAutoFlex(Frame, v2, false)
        rowShade(Frame, v2, 0)

        return Frame
    end

    local u397 = {"structures", "gravitygun"}
    local u400 = {}

    local function v18() -- Line: 3295; upvalues: keysHidden (ref)
        return 0.95 + (if not keysHidden() then 0.38 else 0) * 0.9
    end

    local function barRowStack(a1) -- Line: 3299; upvalues: u397 (val), u400 (val), keysHidden (ref)
        local height, v1
        local v2 = 0

        for i, v in ipairs(u397) do
            if v == a1 then
                break
            end

            v1 = u400[v]

            if v1 and v1.height then
                height = v1.height
                v2 = v2 + (height * (0.95 + (if not keysHidden() then 0.38 else 0) * 0.9) + 6)
            end
        end

        return v2
    end

    local function barRowPosition(a1, a2)
        -- Line: 3317
        -- upvalues: u376 (ref), keysHidden (ref), barRowStack (val), u377 (ref)
        return UDim2.new(0.5, u376, 1, -(a1.AbsoluteSize.Y * (0.95 + (if not keysHidden() then 0.38 else 0) * 0.9) + 6 + barRowStack(a2)) + u377)
    end

    local function refreshBarRows(a1)
        -- Line: 3321
        -- upvalues: barRowStack (val), mgBarPosition (val), u378 (ref), u374 (ref), keysHidden (ref), u376 (ref)
        -- upvalues: u377 (ref), u397 (val), u400 (val)
        local v1, v2
        local v3 = barRowStack(nil)
        shared.structureRowShift = v3
        local MGBar = a1 and a1:FindFirstChild("MGBar")

        if MGBar then
            MGBar.Position = mgBarPosition(a1, v3)
            local new = UDim2.new

            if not u378 then
                local CurrentCamera = workspace.CurrentCamera
                v2 = a1.AbsoluteSize.X
                    - math.round(0.7 * (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080))
            else
                v2 = u378
            end

            MGBar.Size = new(0, v2, MGBar.Size.Y.Scale, MGBar.Size.Y.Offset)
        end

        local BatteryBar = a1 and a1:FindFirstChild("BatteryBar")

        if BatteryBar then
            local v4, v5
            local v6 = tonumber(shared.BottomBarScale)
            v6 = 0.025 * (if v6 then math.clamp(v6, 0.5, 2) else 1)
            local v7 = 40 * v5

            if not u374 then
                v4 = v6
                v2 = v7
            else
                local CurrentCamera_2 = workspace.CurrentCamera
                local v8 = v6 * (CurrentCamera_2 and CurrentCamera_2.ViewportSize.Y or 1080)
                    + v7

                if not (u374 < v8) then
                    v4 = v6
                    v2 = v7
                else
                    v4 = 0
                    v2 = u374
                end
            end

            v5 = 1 + ((if not keysHidden() then 0.38 else 0) - 0.28) * 0.9
            BatteryBar.Position = UDim2.new(0.5, u376, 0.99 - v4 * v5, -(v2 * v5 + 35) - (v3 or 0) + u377)
        end

        for i, v in ipairs(u397) do
            v1 = u400[v]

            if v1 and v1.place then
                v1.place()
            end
        end
    end

    local function setBarRow(a1, a2, a3, a4) -- Line: 3347; upvalues: u400 (val), refreshBarRows (val)
        local v1 = u400[a2]

        if not v1 then
            u400[a2] = {}
        end

        v1.height = a3
        v1.place = a4 or v1.place

        refreshBarRows(a1)
    end

    local function clearBarRow(a1, a2) -- Line: 3361; upvalues: u400 (val), refreshBarRows (val)
        if u400[a2] then
            u400[a2] = nil
            refreshBarRows(a1)
        end
    end

    function u0.gravitygunbar(a1, a2, a3)
        -- Line: 3368
        -- upvalues: LocalPlayer (val), u378 (ref), u376 (ref), keysHidden (ref), barRowStack (val), u377 (ref)
        -- upvalues: applyAutoFlex (ref), rowShade (val), styledBarButton (val), u38 (val), styledKeyLabel (val)
        -- upvalues: styledLabel (val), u400 (val), refreshBarRows (val)
        local UIStroke, v1, v2, v3
        local SSG = LocalPlayer.PlayerGui:FindFirstChild("SSG")
        local FrameBox = SSG

        if FrameBox then
            FrameBox = SSG:FindFirstChild("FrameBox")
        end

        if not FrameBox then
            return nil
        end

        local GravityGunRow = SSG:FindFirstChild("GravityGunRow")

        if GravityGunRow then
            GravityGunRow:Destroy()
        end

        local u316 = {}
        local Frame = Instance.new("Frame")
        Frame.Name = "GravityGunRow"
        Frame.AnchorPoint = Vector2.new(0.5, 1)
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0

        Frame:AddTag("dronehide")

        Frame.Parent = SSG

        local function sizeRow()
            -- Line: 3392
            -- upvalues: Frame (val), SSG (val), u378 (upval), FrameBox (val), u376 (upval), keysHidden (upval)
            -- upvalues: barRowStack (upval), u377 (upval)
            local v1

            if not Frame.Parent then
                return
            end

            local new = UDim2.new

            if not u378 then
                local CurrentCamera = workspace.CurrentCamera
                v1 = SSG.AbsoluteSize.X
                    - math.round(0.7 * (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080))
            else
                v1 = u378
            end

            Frame.Size = new(0, v1, 0.04, 40)
            local new_2 = UDim2.new
            local Y_2 = FrameBox.AbsoluteSize.Y
            local v2 = -(Y_2 * (0.95 + (if not keysHidden() then 0.38 else 0) * 0.9) + 6
                + barRowStack("gravitygun"))
            Frame.Position = new_2(0.5, u376, 1, v2 + u377)
        end

        if Frame.Parent then
            local v4
            local new = UDim2.new

            if not u378 then
                local CurrentCamera = workspace.CurrentCamera
                v4 = SSG.AbsoluteSize.X
                    - math.round(0.7 * (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080))
            else
                v4 = u378
            end

            Frame.Size = new(0, v4, 0.04, 40)
            local new_2 = UDim2.new
            local Y_2 = FrameBox.AbsoluteSize.Y
            local v5 = -(Y_2 * (0.95 + (if not keysHidden() then 0.38 else 0) * 0.9) + 6
                + barRowStack("gravitygun"))
            Frame.Position = new_2(0.5, u376, 1, v5 + u377)
        end

        local v6 = Instance.new("UIListLayout", Frame)
        v6.Padding = UDim.new(0.005, 0)
        v6.FillDirection = Enum.FillDirection.Horizontal
        v6.HorizontalAlignment = Enum.HorizontalAlignment.Center
        v6.SortOrder = Enum.SortOrder.LayoutOrder
        v6.VerticalAlignment = Enum.VerticalAlignment.Center

        applyAutoFlex(Frame, v6, true)
        rowShade(Frame, v6)

        local CurrentCamera_2 = workspace.CurrentCamera

        if CurrentCamera_2 then
            table.insert(u316, ((CurrentCamera_2:GetPropertyChangedSignal("ViewportSize")):Connect(sizeRow)))
        end

        table.insert(u316, ((FrameBox:GetPropertyChangedSignal("AbsoluteSize")):Connect(sizeRow)))

        local u170 = {}

        local function paint(a1) -- Line: 3422; upvalues: u170 (val)
            local UIStroke, v1

            for k, v in pairs(u170) do
                v1 = k == a1
                UIStroke = v:FindFirstChildOfClass("UIStroke")

                if UIStroke then
                    UIStroke.Thickness = if not v1 then 0 else 2
                end

                v.BackgroundTransparency = if not v1 then 0.7 else 0.35
            end
        end

        for i, v in ipairs(a1) do
            v1 = styledBarButton(Frame, v.id)
            v1.LayoutOrder = i
            UIStroke = v1:FindFirstChildOfClass("UIStroke")

            if UIStroke then
                UIStroke.Color = v.colour
            end

            v2 = Instance.new("TextLabel", v1)
            v2.Name = "symbol"
            v2.BackgroundTransparency = 1
            v2.AnchorPoint = Vector2.new(0.5, 0.5)
            v2.Position = UDim2.new(0.5, 0, 0.45, 0)
            v2.Size = UDim2.new(0.8, 0, 0.62, 0)
            v2.Text = v.symbol
            v2.TextScaled = true
            v2.TextColor3 = v.colour
            v2.TextStrokeTransparency = 1
            v2.BorderSizePixel = 0
            v2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
            v2.ZIndex = 2
            v3 = Instance.new("UIStroke", v2)
            v3.Thickness = 2
            v3.Color = u38
            v3.Transparency = 0.7

            if v.action then
                styledKeyLabel(v1, v.action)
            end

            styledLabel(v1, v.label, 0.2)

            table.insert(
                u316,
                (v1.MouseButton1Click:Connect(function() -- Line: 3474; upvalues: a3 (val), v (val)
                    a3(v)
                end))
            )

            u170[v] = v1
        end

        paint(a2)

        table.insert(
            u316,
            ((Frame:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 3483
                -- upvalues: SSG (val), Frame (val), sizeRow (val), u400 (upval), refreshBarRows (upval)
                local Y = Frame.Parent and Frame.AbsoluteSize.Y or nil
                local gravitygun = u400.gravitygun

                if not gravitygun then
                    u400.gravitygun = {}
                end

                gravitygun.height = Y
                gravitygun.place = sizeRow or gravitygun.place

                refreshBarRows(SSG)
            end))
        )

        local Y_3 = Frame.Parent and Frame.AbsoluteSize.Y or nil
        local gravitygun = u400.gravitygun

        if not gravitygun then
            u400.gravitygun = {}
        end

        gravitygun.height = Y_3
        local place = sizeRow or gravitygun.place
        gravitygun.place = place

        refreshBarRows(SSG)

        return {
            setactive = paint,
            destroy = function()
                -- Line: 3493
                -- upvalues: u316 (val), Frame (val), SSG (val), u400 (upval), refreshBarRows (upval)
                for i, v in ipairs(u316) do
                    v:Disconnect()
                end

                table.clear(u316)
                Frame:Destroy()

                if u400.gravitygun then
                    u400.gravitygun = nil
                    refreshBarRows(SSG)
                end
            end,
        }
    end

    local function buildPreview(a1, a2) -- Line: 3505
        local ViewportFrame = Instance.new("ViewportFrame")
        ViewportFrame.Name = "preview"
        ViewportFrame.Size = UDim2.new(0.86, 0, 0.86, 0)
        ViewportFrame.AnchorPoint = Vector2.new(0.5, 0.5)
        ViewportFrame.Position = UDim2.new(0.5, 0, 0.44, 0)
        ViewportFrame.BackgroundTransparency = 1
        ViewportFrame.Ambient = Color3.fromRGB(170, 170, 170)
        ViewportFrame.LightColor = Color3.new(1, 1, 1)
        ViewportFrame.LightDirection = Vector3.new(-1, -2, -1)
        ViewportFrame.ZIndex = 2
        ViewportFrame.Parent = a1
        local v1 = a2:Clone()

        for i, v in ipairs(v1:GetDescendants()) do
            if v:IsA("LuaSourceContainer")
                or v:IsA("BillboardGui")
                or v:IsA("Sound")
                or v:IsA("ValueBase")
                or v:IsA("ParticleEmitter")
                or v:IsA("Light")
                or v:IsA("Sparkles") then
                v:Destroy()
            elseif v:IsA("BasePart") then
                v.Anchored = true
                v.CanCollide = false

                if v.Name == "hitbox" then
                    v.Transparency = 1
                end
            end
        end

        v1.Parent = ViewportFrame
        local BoundingBox, BoundingBox_2 = v1:GetBoundingBox()
        v1 = Instance.new("Camera")
        v1.FieldOfView = 40
        local v2 = BoundingBox_2.Magnitude * 1.4 + 0.5
        v1.CFrame = CFrame.lookAt(BoundingBox.Position - (CFrame.fromEulerAnglesYXZ(-0.4363323129985824, 0.6981317007977318, 0)).LookVector * v2, BoundingBox.Position)
        v1.Parent = ViewportFrame
        ViewportFrame.CurrentCamera = v1

        return ViewportFrame
    end

    function u0.structures(a1, a2)
        -- Line: 3551
        -- upvalues: u0 (val), bindBuildCursor (val), installrefundprompts (val), u378 (ref), u376 (ref)
        -- upvalues: keysHidden (ref), barRowStack (val), u377 (ref), applyAutoFlex (ref), rowShade (val), u400 (val)
        -- upvalues: refreshBarRows (val), styledBarButton (val), styledLabel (val), LocalPlayer (val), placeables (val)
        -- upvalues: buildPreview (val), styledKeyLabel (val), u113 (val), RunService (val), u134 (ref)
        -- upvalues: GamepadService (val), placementAim (val), chooseSnap (val), u335 (ref), ReplicatedStorage (val)
        -- upvalues: Notification (val), Notifications (val), coneAtScreenPoint (val), u336 (ref), u334 (ref)
        debug.profilebegin("createStructuresGui")

        local frameBox = a2.frameBox
        local Parent = frameBox.Parent
        local UserInputService = game:GetService("UserInputService")

        u0.structurebar(frameBox, a2.chassis)
        u0.snappingbutton(frameBox)
        u0.freeplacebutton(frameBox)
        bindBuildCursor(frameBox)
        installrefundprompts()

        shared.placementStops = {}
        u0.structuretools(a2)

        local u36 = {
            Wall = "wall",
            ["Small Barricade"] = "barricade",
            ["Tank Trap"] = "tanktrap",
            ["67 Wall"] = "67wall",
            Platform = "platform",
            Ramp = "ramp",
            ["Large Platform"] = "largeplatform",
            ["Large Ramp"] = "largeramp",
            ["Tall Ramp"] = "largerramp",
            ["Large Ramp Corner"] = "largerampcorner2",
            ["Tall Ramp Corner"] = "largerrampcorner",
            ["Tall Ramp Inner Corner"] = "largerampcorner",
            ["Large Ramp Edge"] = "largerampedge",
            ["Large Ramp Edge 2"] = "largerampedge2",
            ["Tall Ramp Edge"] = "largerrampedge",
            ["Tall Ramp Edge 2"] = "largerrampedge2",
            ["Floor Corner"] = "floorcorner",
            Turret = "turret",
        }
        local u55 = {
            {
                name = "Walls",
                label = "Walls",
                icon = "rbxassetid://72515533134327",
                items = {"Wall", "67 Wall", "Small Barricade"},
            },
            {
                name = "Traps",
                label = "Traps",
                icon = "rbxassetid://116240722531349",
                items = {"Tank Trap"},
            },
            {
                name = "Platforms",
                label = "Platforms",
                icon = "rbxassetid://116240722531349",
                items = {"Platform", "Large Platform", "Floor Corner"},
            },
            {
                name = "Ramps",
                label = "Ramps",
                icon = "rbxassetid://116240722531349",
                items = {
                    "Ramp",
                    "Large Ramp",
                    "Tall Ramp",
                    "Large Ramp Corner",
                    "Tall Ramp Corner",
                    "Tall Ramp Inner Corner",
                    "Large Ramp Edge",
                    "Large Ramp Edge 2",
                    "Tall Ramp Edge",
                    "Tall Ramp Edge 2",
                },
            },
            {
                name = "Crates",
                label = "Crates",
                icon = "rbxassetid://129273548810748",
                crates = true,
                items = {},
            },
            {
                name = "Dev",
                label = "Dev",
                icon = "rbxassetid://116240722531349",
                dev = true,
                items = {"Turret"},
            },
        }

        if not _G.clickconn then
            _G.clickconn = {}
        end

        local StructureRow = Parent:FindFirstChild("StructureRow")

        if StructureRow then
            StructureRow:Destroy()
        end

        local Frame = Instance.new("Frame")
        Frame.Name = "StructureRow"
        Frame.AnchorPoint = Vector2.new(0.5, 1)
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0
        Frame.Visible = false

        Frame:AddTag("dronehide")

        Frame.Parent = Parent

        local function sizeRow()
            -- Line: 3622
            -- upvalues: Frame (val), Parent (val), u378 (upval), frameBox (val), u376 (upval), keysHidden (upval)
            -- upvalues: barRowStack (upval), u377 (upval)
            local v1

            if not Frame.Parent then
                return
            end

            local new = UDim2.new

            if not u378 then
                local CurrentCamera = workspace.CurrentCamera
                v1 = Parent.AbsoluteSize.X
                    - math.round(0.7 * (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080))
            else
                v1 = u378
            end

            Frame.Size = new(0, v1, 0.04, 40)
            local new_2 = UDim2.new
            local Y_2 = frameBox.AbsoluteSize.Y
            local v2 = -(Y_2 * (0.95 + (if not keysHidden() then 0.38 else 0) * 0.9) + 6
                + barRowStack("structures"))
            Frame.Position = new_2(0.5, u376, 1, v2 + u377)
        end

        if Frame.Parent then
            local v1
            local new = UDim2.new

            if not u378 then
                local CurrentCamera = workspace.CurrentCamera
                v1 = Parent.AbsoluteSize.X
                    - math.round(0.7 * (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080))
            else
                v1 = u378
            end

            Frame.Size = new(0, v1, 0.04, 40)
            local new_2 = UDim2.new
            local Y_2 = frameBox.AbsoluteSize.Y
            local v2 = -(Y_2 * (0.95 + (if not keysHidden() then 0.38 else 0) * 0.9) + 6
                + barRowStack("structures"))
            Frame.Position = new_2(0.5, u376, 1, v2 + u377)
        end

        local CurrentCamera_2 = workspace.CurrentCamera

        if CurrentCamera_2 then
            table.insert(shared.turretConns, ((CurrentCamera_2:GetPropertyChangedSignal("ViewportSize")):Connect(sizeRow)))
        end

        table.insert(shared.turretConns, ((frameBox:GetPropertyChangedSignal("AbsoluteSize")):Connect(sizeRow)))

        local v3 = Instance.new("UIListLayout", Frame)
        v3.Padding = UDim.new(0.005, 0)
        v3.FillDirection = Enum.FillDirection.Horizontal
        v3.HorizontalAlignment = Enum.HorizontalAlignment.Center
        v3.SortOrder = Enum.SortOrder.LayoutOrder
        v3.VerticalAlignment = Enum.VerticalAlignment.Center

        applyAutoFlex(Frame, v3, true)
        rowShade(Frame, v3)

        local function applyRowShift()
            -- Line: 3650
            -- upvalues: Parent (val), Frame (val), sizeRow (val), u400 (upval), refreshBarRows (upval)
            local Y = Frame.Visible and Frame.Parent and Frame.AbsoluteSize.Y or nil
            local structures = u400.structures

            if not structures then
                u400.structures = {}
            end

            structures.height = Y
            structures.place = sizeRow or structures.place

            refreshBarRows(Parent)
        end

        local structures = u400.structures

        if not structures then
            u400.structures = {}
        end

        structures.height = nil
        local place = sizeRow or structures.place
        structures.place = place

        refreshBarRows(Parent)
        table.insert(shared.turretConns, ((Frame:GetPropertyChangedSignal("Visible")):Connect(applyRowShift)))
        table.insert(shared.turretConns, ((Frame:GetPropertyChangedSignal("AbsoluteSize")):Connect(applyRowShift)))

        table.insert(
            shared.turretConns,
            (a2.chassis.Destroying:Connect(function()
                -- Line: 3658
                -- upvalues: Parent (val), u400 (upval), refreshBarRows (upval)
                if u400.structures then
                    u400.structures = nil
                    refreshBarRows(Parent)
                end
            end))
        )

        local u311 = {}
        local u312 = {}
        local u313 = nil

        local function stopAllPlacement() -- Line: 3666; upvalues: u312 (val)
            for k, v in pairs(u312) do
                v(true)
            end

            for i, i2 in ipairs({"AmmoCrate", "HealthCrate"}) do
                if _G[("placing%*"):format(i2)] and _G[("place%*"):format(i2)] then
                    _G[("place%*"):format(i2)]()
                end
            end
        end

        local function refreshRow()
            -- Line: 3678
            -- upvalues: Frame (val), u313 (ref), u311 (val), Parent (val), sizeRow (val), u400 (upval)
            -- upvalues: refreshBarRows (upval)
            local UIStroke, v1, v2

            for i, v in ipairs(Frame:GetChildren()) do
                if v:IsA("GuiObject") then
                    v1 = false

                    if (v:GetAttribute("category")) == u313 then
                        v1 = not v:GetAttribute("hide")
                    end

                    v.Visible = v1
                end
            end

            local v3 = false

            if _G.structuresshowing == true then
                v3 = u313 ~= nil
            end

            Frame.Visible = v3

            for k, i2 in pairs(u311) do
                UIStroke = i2:FindFirstChildOfClass("UIStroke")

                if UIStroke then
                    UIStroke.Thickness = if k ~= u313 then 0 else 2
                end

                v2 = if k ~= u313 then 0.7 else 0.35
                i2.BackgroundTransparency = v2
            end

            local Y = Frame.Visible and Frame.Parent and Frame.AbsoluteSize.Y or nil
            local structures = u400.structures

            if not structures then
                u400.structures = {}
            end

            structures.height = Y
            structures.place = sizeRow or structures.place

            refreshBarRows(Parent)
        end

        local function setCategory(a1)
            -- Line: 3700
            -- upvalues: u311 (val), u313 (ref), stopAllPlacement (val), refreshRow (val)
            if a1 and not u311[a1] then
                a1 = nil
            end

            if a1 ~= u313 then
                stopAllPlacement()
            end

            u313 = a1

            if a1 then
                _G.structurecategory = a1
            end

            refreshRow()
        end

        local function categoryOf(a1) -- Line: 3718
            return a1:GetAttribute("category")
        end

        local _shared = shared

        function _shared.openStructureCategory(a1)
            -- Line: 3722
            -- upvalues: Frame (val), u311 (val), u313 (ref), stopAllPlacement (val), refreshRow (val)
            if not Frame.Parent then
                return
            end

            if _G.structuresshowing and u311[a1] and u313 ~= a1 then
                local v1 = a1

                if v1 and not u311[v1] then
                    v1 = nil
                end

                if v1 ~= u313 then
                    stopAllPlacement()
                end

                u313 = v1

                if v1 then
                    _G.structurecategory = v1
                end

                refreshRow()
            end
        end

        local _shared_2 = shared

        function _shared_2.structureRowSet(a1)
            -- Line: 3732
            -- upvalues: Frame (val), u313 (ref), u311 (val), stopAllPlacement (val), refreshRow (val)
            if not Frame.Parent then
                return
            end

            if not a1 then
                u313 = nil
                refreshRow()

                return
            end

            local structurecategory = _G.structurecategory
            u313 = nil
            local v1 = structurecategory and u311[structurecategory] and structurecategory or nil

            if v1 and not u311[v1] then
                v1 = nil
            end

            if v1 ~= u313 then
                stopAllPlacement()
            end

            u313 = v1

            if v1 then
                _G.structurecategory = v1
            end

            refreshRow()
        end

        local function ensureCategory(a1)
            -- Line: 3748
            -- upvalues: u311 (val), styledBarButton (upval), frameBox (val), styledLabel (upval), LocalPlayer (upval)
            -- upvalues: u313 (ref), stopAllPlacement (val), refreshRow (val)
            local v1

            if u311[a1.name] then
                return u311[a1.name]
            end

            local u14 = styledBarButton(frameBox, (("Cat%*"):format(a1.name)))
            u14:AddTag("structure")
            u14:SetAttribute("category", a1.name)

            u14.Visible = false
            u14.LayoutOrder = 0
            local v2 = Instance.new("ImageLabel", u14)
            v2.BackgroundTransparency = 1
            v2.Position = UDim2.new(0.5, 0, 0.45, 0)
            v2.AnchorPoint = Vector2.new(0.5, 0.5)
            v2.Image = a1.icon
            v2.Size = UDim2.new(0.8, 0, 0.8, 0)
            v2.ImageColor3 = Color3.fromRGB(121, 192, 255)
            v2.Name = "img"

            styledLabel(u14, a1.label, 0.2)

            if a1.dev then
                local function paintDev()
                    -- Line: 3771
                    -- upvalues: LocalPlayer (upval), u14 (val), u313 (upval), a1 (val), u311 (upval)
                    -- upvalues: stopAllPlacement (upval), refreshRow (upval)
                    local v1
                    u14:SetAttribute("hide", not (LocalPlayer:GetAttribute("zonky") == true) or nil)

                    u14.Visible = v1 and _G.structuresshowing == true

                    if not v1 and u313 == a1.name then
                        local v2 = nil

                        if v2 and not u311[v2] then
                            v2 = nil
                        end

                        if v2 ~= u313 then
                            stopAllPlacement()
                        end

                        u313 = v2

                        if v2 then
                            _G.structurecategory = v2
                        end

                        refreshRow()
                    end
                end

                u14:SetAttribute("hide", not (LocalPlayer:GetAttribute("zonky") == true) or nil)

                local v3 = v1 and _G.structuresshowing == true
                u14.Visible = v3

                if not v1 and u313 == a1.name then
                    v3 = nil

                    if v3 and not u311[v3] then
                        v3 = nil
                    end

                    if v3 ~= u313 then
                        stopAllPlacement()
                    end

                    u313 = v3

                    if v3 then
                        _G.structurecategory = v3
                    end

                    refreshRow()
                end

                table.insert(shared.turretConns, ((LocalPlayer:GetAttributeChangedSignal("zonky")):Connect(paintDev)))
            end

            v1 = u14.MouseButton1Click:Connect(function()
                -- Line: 3785
                -- upvalues: u313 (upval), a1 (val), u311 (upval), stopAllPlacement (upval), refreshRow (upval)
                if not _G.structuresshowing then
                    return
                end

                if u313 == a1.name then
                    local v1 = nil

                    if v1 and not u311[v1] then
                        v1 = nil
                    end

                    if v1 ~= u313 then
                        stopAllPlacement()
                    end

                    u313 = v1

                    if v1 then
                        _G.structurecategory = v1
                    end

                    refreshRow()

                    return
                end

                local name = a1.name

                if name and not u311[name] then
                    name = nil
                end

                if name ~= u313 then
                    stopAllPlacement()
                end

                u313 = name

                if name then
                    _G.structurecategory = name
                end

                refreshRow()
            end)
            table.insert(shared.turretConns, v1)

            u311[a1.name] = u14

            return u14
        end

        local function adoptCrate(a1)
            -- Line: 3803
            -- upvalues: Frame (val), frameBox (val), u55 (val), ensureCategory (val), refreshRow (val)
            if Frame.Parent and a1.Parent == frameBox then
                local v1 = nil

                for i, v in ipairs(u55) do
                    if v.crates then
                        v1 = v
                    end
                end

                if not v1 then
                    return
                end

                ensureCategory(v1)
                a1:SetAttribute("category", v1.name)
                a1:AddTag("structure")

                a1.LayoutOrder = 0
                a1.Parent = Frame

                refreshRow()
            end
        end

        shared.adoptCrateButton = adoptCrate

        local function buildItem(a1, a2_2, a3)
            -- Line: 3832
            -- upvalues: placeables (upval), u36 (val), ensureCategory (val), styledBarButton (upval), Frame (val)
            -- upvalues: buildPreview (upval), styledKeyLabel (upval), styledLabel (upval), a2 (val), u113 (upval)
            -- upvalues: RunService (upval), u134 (upval), u312 (val), LocalPlayer (upval), u313 (ref), u311 (val)
            -- upvalues: stopAllPlacement (val), refreshRow (val), GamepadService (upval), placementAim (upval)
            -- upvalues: chooseSnap (upval), u335 (upval), ReplicatedStorage (upval), Notification (upval)
            -- upvalues: Notifications (upval), coneAtScreenPoint (upval), u336 (upval), u334 (upval)
            -- upvalues: UserInputService (val)
            local u9 = placeables:FindFirstChild(u36[a2_2] or "")

            if not u9 then
                return
            end

            ensureCategory(a1)

            local u16 = styledBarButton(Frame, a2_2)
            u16:AddTag("structure")
            u16:SetAttribute("category", a1.name)

            u16.Visible = false
            u16.LayoutOrder = a3

            if _G.placementbtns then
                table.insert(_G.placementbtns, u16)
            end

            buildPreview(u16, u9)

            if not a1.dev then
                styledKeyLabel(u16, (("place%*"):format((a2_2:gsub(" ", "")))))
            end

            styledLabel(u16, a2_2:gsub("Small", ""), 0.2)

            local u67 = OverlapParams.new()
            local u69 = RaycastParams.new()
            u69.IgnoreWater = true
            u69.CollisionGroup = "2MAP"
            u69.RespectCanCollide = true
            u69.ExcludeInstances = {
                workspace.Vehicles,
                a2.chassis,
                workspace.Projectiles,
                workspace._temp,
            }
            local u85 = Instance.new("TextLabel", u16)
            u85.Name = "Timer"
            u85.Size = UDim2.new(1, 0, 0.8, 0)
            u85.AnchorPoint = Vector2.new(0.5, 0.5)
            u85.Position = UDim2.new(0.5, 0, 0.5, 0)
            u85.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
            u85.TextStrokeTransparency = 0.4
            u85.TextTransparency = 0.15
            u85.Visible = false
            u85.TextXAlignment = Enum.TextXAlignment.Center
            u85.TextYAlignment = Enum.TextYAlignment.Center
            u85.Text = ""
            u85.BackgroundTransparency = 1
            u85.TextColor3 = Color3.new(1, 1, 1)
            u85.TextScaled = true
            u85.BorderSizePixel = 0
            u85.ZIndex = 4
            local u126 = Instance.new("NumberValue", u16)
            u126.Name = "timer"
            local u128 = nil
            local u129 = false

            local function getOverlapFilter() -- Line: 3898
                local v1 = {}

                for k, v in pairs(workspace.Vehicles:GetChildren()) do
                    table.insert(v1, v)
                end

                for k2, i in pairs(workspace:GetChildren()) do
                    if i:GetAttribute("radius") or i.Name == "crate" then
                        table.insert(v1, i)
                    end
                end

                return v1
            end

            local u131 = 0
            local u132 = 0
            local u133 = nil

            local function paintArmed() -- Line: 3918; upvalues: a2_2 (val), u16 (val)
                local v1 = _G[("placing%*"):format(a2_2)] == true
                local UIStroke = u16:FindFirstChildOfClass("UIStroke")

                if UIStroke then
                    UIStroke.Thickness = if not v1 then 0 else 2
                end

                u16.BackgroundTransparency = if not v1 then 0.7 else 0.35
            end

            local function stop(a1, a2)
                -- Line: 3929
                -- upvalues: a2_2 (val), u113 (upval), RunService (upval), u128 (ref), u134 (upval), u16 (val)
                if a1 then
                    local __G = _G
                    __G[(("placing%*"):format(a2_2))] = false
                end

                if a2 then
                    local __G_2

                    for k, v in pairs(u113) do
                        if _G[("placing%*"):format(v)] ~= nil then
                            __G_2 = _G
                            __G_2[(("placing%*"):format(v))] = false
                        end
                    end
                end

                RunService:UnbindFromRenderStep("placement")

                for k2, i in pairs(workspace._temp:GetChildren()) do
                    if i:GetAttribute("filter") then
                        i:Destroy()
                    end
                end

                if u128 then
                    u128:Destroy()

                    u128 = nil
                end

                u134()

                shared.placingArmed = false
                _G.canscroll = true
                local v1 = _G[("placing%*"):format(a2_2)] == true
                local UIStroke = u16:FindFirstChildOfClass("UIStroke")

                if UIStroke then
                    UIStroke.Thickness = if not v1 then 0 else 2
                end

                u16.BackgroundTransparency = if not v1 then 0.7 else 0.35
            end

            u312[a2_2] = stop

            table.insert(shared.placementStops, stop)

            local __G_2 = _G
            __G_2[(("placing%*"):format(a2_2))] = false
            local __G_3 = _G
            local v1 = ("place%*"):format((a2_2:gsub(" ", "")))

            __G_3[v1] = function()
                -- Line: 3969
                -- upvalues: u16 (val), stop (val), LocalPlayer (upval), a2 (upval), u313 (upval), a1 (val)
                -- upvalues: u311 (upval), stopAllPlacement (upval), refreshRow (upval), a2_2 (val), u312 (upval)
                -- upvalues: u113 (upval), RunService (upval), GamepadService (upval), u128 (ref), u9 (val)
                -- upvalues: placementAim (upval), u69 (val), u129 (ref), u132 (ref), u131 (ref), u133 (ref)
                -- upvalues: chooseSnap (upval), u134 (upval), u126 (val), u67 (val), getOverlapFilter (val)
                if _G.structuremodeexit then
                    _G.structuremodeexit()
                end

                if u16 and u16.Parent and _G.structuresshowing and not u16:GetAttribute("hide") then
                    local Vehicles = workspace.Vehicles
                    local Attribute = LocalPlayer:GetAttribute("CrewChassis")
                        or ("Chassis%*"):format(LocalPlayer.Name)

                    if Vehicles:FindFirstChild(Attribute)
                        and a2
                        and a2.chassis
                        and not a2.chassis:GetAttribute("Dead") then
                        local __G_2

                        if u313 ~= a1.name then
                            local name = a1.name

                            if name and not u311[name] then
                                name = nil
                            end

                            if name ~= u313 then
                                stopAllPlacement()
                            end

                            u313 = name

                            if name then
                                _G.structurecategory = name
                            end

                            refreshRow()
                        end

                        local v1 = _G[("placing%*"):format(a2_2)]
                        stop()

                        for k, v in pairs(u312) do
                            if v ~= stop then
                                v(true)
                            end
                        end

                        for i, i2 in ipairs({"AmmoCrate", "HealthCrate"}) do
                            if _G[("placing%*"):format(i2)] and _G[("place%*"):format(i2)] then
                                _G[("place%*"):format(i2)]()
                            end
                        end

                        local __G = _G
                        __G[(("placing%*"):format(a2_2))] = not v1

                        for k2, j in pairs(u113) do
                            if _G[("placing%*"):format(j)] ~= nil and j ~= a2_2 then
                                __G_2 = _G
                                __G_2[(("placing%*"):format(j))] = false
                            end
                        end

                        RunService:UnbindFromRenderStep("placement")

                        for k3, k4 in pairs(workspace._temp:GetChildren()) do
                            if k4:GetAttribute("filter") then
                                k4:Destroy()
                            end
                        end

                        v1 = _G[("placing%*"):format(a2_2)] == true
                        local UIStroke = u16:FindFirstChildOfClass("UIStroke")

                        if UIStroke then
                            UIStroke.Thickness = if not v1 then 0 else 2
                        end

                        u16.BackgroundTransparency = if not v1 then 0.7 else 0.35

                        if not _G[("placing%*"):format(a2_2)] then
                            _G.canscroll = true
                            return
                        end

                        _G.canscroll = false
                        shared.placingArmed = true
                        shared.freeplaceAimPoint = workspace.CurrentCamera.ViewportSize / 2

                        if GamepadService.GamepadCursorEnabled then
                            pcall(function() -- Line: 4030; upvalues: GamepadService (upval)
                                GamepadService:DisableGamepadCursor()
                            end)
                        end

                        local GuiService = game:GetService("GuiService")
                        GuiService.SelectedObject = nil
                        u128 = u9:Clone()
                        u128.Parent = workspace._temp
                        local u254 = (u128:GetExtentsSize()) + Vector3.new(1, 1, 1)

                        for k5, n in pairs(u128:GetDescendants()) do
                            if n:IsA("BasePart") then
                                n.Color = Color3.fromRGB(255, 44, 44)
                                n.Transparency = 0.8
                                n.CanCollide = false
                                n.CollisionGroup = "1IGNORED"
                                n.CanQuery = false
                            end

                            if n.Name == "hitbox" then
                                n.Transparency = 1
                            end

                            if n:IsA("LuaSourceContainer") then
                                n:Destroy()
                            elseif n:IsA("Sound") then
                                n.Playing = false
                            end
                        end

                        RunService:BindToRenderStep(
                            "placement",
                            Enum.RenderPriority.Camera.Value,
                            function(a1)
                                -- Line: 4062
                                -- upvalues: LocalPlayer (upval), a2 (upval), stop (upval), u128 (upval)
                                -- upvalues: placementAim (upval), u69 (upval), u129 (upval), u132 (upval), u131 (upval)
                                -- upvalues: u133 (upval), chooseSnap (upval), u134 (upval), u126 (upval), u67 (upval)
                                -- upvalues: getOverlapFilter (upval), u254 (val)
                                local Vehicles = workspace.Vehicles
                                local Attribute = LocalPlayer:GetAttribute("CrewChassis")
                                    or ("Chassis%*"):format(LocalPlayer.Name)

                                if Vehicles:FindFirstChild(Attribute)
                                    and a2
                                    and a2.chassis
                                    and not a2.chassis:GetAttribute("Dead") then
                                    local Position_2, Position_3, Size, _workspace_2, v1, v2, v3, v4

                                    if shared.zoomed.Value then
                                        stop(false, true)
                                        return
                                    end

                                    if not u128 then
                                        return
                                    end

                                    local v5, v6 = placementAim()
                                    local v7 = workspace:Raycast(v6, v5.LookVector * 112.5, u69)
                                    u129 = false

                                    if u132 ~= 0 then
                                        v2 = u131
                                        u131 = v2 + (u133 and u132 / 15 * 90 or u132)
                                        u132 = 0
                                    end

                                    v2 = nil
                                    local v8 = nil

                                    if not _G.snappingenabled then
                                        u134()
                                    else
                                        local v9
                                        local Position = v7 and v7.Position
                                            or v6 + v5.LookVector * 56.25
                                        v3, v9 = chooseSnap(u128, v5, a2.chassis, u131, 41.10000000000001, Position)
                                        v2 = v3
                                        v8 = v9
                                    end

                                    if v2 then
                                        u128:PivotTo(v2)

                                        u131 = v8
                                        u133 = v8
                                        u129 = not not ((u128.PrimaryPart.Position - a2.chassis.PrimaryPart.Position).Magnitude
                                            <= 41.10000000000001)

                                        if not v2 then
                                            _workspace_2 = workspace
                                            v3 = v7.Position + Vector3.new(0, 3, 0)
                                            v4 = u69

                                            if not _workspace_2:Raycast(v3, Vector3.new(-0, -7, -0), v4) then
                                                u129 = false
                                            end
                                        end

                                        if u126 and 0 < u126.Value then
                                            u129 = false
                                        end

                                        if u129 then
                                            u67.IncludeInstances = getOverlapFilter()

                                            if #workspace:GetPartBoundsInBox(u128:GetPivot(), u254, u67)
                                                > 0 then
                                                u129 = false
                                            end

                                            if workspace:FindFirstChild("Spawns")
                                                and not workspace:GetAttribute("challenge") then
                                                for k4, k5 in pairs(workspace.Spawns:GetChildren()) do
                                                    Size = k5.Size
                                                    Position_2 = k5.Position
                                                    Position_3 = (u128:GetPivot()).Position
                                                    v5 = (Size + u254) / 2
                                                        + Vector3.new(35.70000076293945, 35.70000076293945, 35.70000076293945)
                                                    v2 = Position_3 - Position_2

                                                    if (math.abs(v2.X)) < v5.X
                                                        and (math.abs(v2.Y)) < v5.Y
                                                        and (math.abs(v2.Z)) < v5.Z then
                                                        u129 = false
                                                        break
                                                    end
                                                end
                                            end
                                        end

                                        for k6, n in pairs(u128:GetDescendants()) do
                                            if n:IsA("BasePart") then
                                                v1 = u129 and Color3.fromRGB(142, 185, 255)
                                                    or Color3.fromRGB(255, 44, 44)
                                                n.Color = v1
                                                n.Transparency = if not u129 then 0.8 else 0.5
                                            end

                                            if n.Name == "hitbox" then
                                                n.Transparency = 1
                                            end
                                        end

                                        return
                                    end

                                    if not v7 then
                                        u133 = nil

                                        for k, v in pairs(u128:GetDescendants()) do
                                            if v:IsA("BasePart") then
                                                v.Color = Color3.fromRGB(255, 44, 44)
                                                v.Transparency = 0.8
                                            end

                                            if v.Name == "hitbox" then
                                                v.Transparency = 1
                                            end
                                        end

                                        return
                                    end

                                    u133 = nil

                                    if _G.LAST_INPUT == Enum.UserInputType.Touch then
                                        u131 = u131 + (1 - math.exp(-25 * a1))
                                    end

                                    u128:PivotTo((CFrame.new(v7.Position)) * (CFrame.Angles(0, math.rad(u131), 0)))

                                    u129 = not not ((u128.PrimaryPart.Position - a2.chassis.PrimaryPart.Position).Magnitude
                                        <= 41.10000000000001)

                                    if not v2 then
                                        _workspace_2 = workspace
                                        v3 = v7.Position + Vector3.new(0, 3, 0)
                                        v4 = u69

                                        if not _workspace_2:Raycast(v3, Vector3.new(-0, -7, -0), v4) then
                                            u129 = false
                                        end
                                    end

                                    if u126 and 0 < u126.Value then
                                        u129 = false
                                    end

                                    if u129 then
                                        u67.IncludeInstances = getOverlapFilter()

                                        if #workspace:GetPartBoundsInBox(u128:GetPivot(), u254, u67) > 0 then
                                            u129 = false
                                        end

                                        if workspace:FindFirstChild("Spawns")
                                            and not workspace:GetAttribute("challenge") then
                                            for k2, i in pairs(workspace.Spawns:GetChildren()) do
                                                Size = i.Size
                                                Position_2 = i.Position
                                                Position_3 = (u128:GetPivot()).Position
                                                v5 = (Size + u254) / 2
                                                    + Vector3.new(35.70000076293945, 35.70000076293945, 35.70000076293945)
                                                v2 = Position_3 - Position_2

                                                if (math.abs(v2.X)) < v5.X
                                                    and (math.abs(v2.Y)) < v5.Y
                                                    and (math.abs(v2.Z)) < v5.Z then
                                                    u129 = false
                                                    break
                                                end
                                            end
                                        end
                                    end

                                    for k3, j in pairs(u128:GetDescendants()) do
                                        if j:IsA("BasePart") then
                                            v1 = u129 and Color3.fromRGB(142, 185, 255)
                                                or Color3.fromRGB(255, 44, 44)
                                            j.Color = v1
                                            j.Transparency = if not u129 then 0.8 else 0.5
                                        end

                                        if j.Name == "hitbox" then
                                            j.Transparency = 1
                                        end
                                    end

                                    return
                                end

                                stop(true, true)
                            end
                        )

                        return
                    end

                    stop(true)

                    return
                end

                stop(true)
            end

            local function placeConnsDead() -- Line: 4187; upvalues: a2 (upval), a2_2 (val)
                if a2 and a2.chassis and not a2.chassis:GetAttribute("Dead") then
                    return false
                end

                if _G.clickconn then
                    for i, v in ipairs({("%*"):format(a2_2), ("%*tap"):format(a2_2), (("%*pad"):format(a2_2))}) do
                        if _G.clickconn[v] then
                            pcall(function() -- Line: 4195; upvalues: v (val)
                                _G.clickconn[v]:Disconnect()
                            end)

                            _G.clickconn[v] = nil
                        end
                    end
                end

                return true
            end

            local u163 = 0

            local function confirmPlace()
                -- Line: 4209
                -- upvalues: u163 (ref), u335 (upval), u128 (ref), a2_2 (val), ReplicatedStorage (upval), u36 (upval)
                -- upvalues: Notification (upval), Notifications (upval), u134 (upval), RunService (upval), a2 (upval)
                if os.clock() - u163 < 0.25 then
                    return
                end

                if os.clock() - u335 < 0.25 then
                    return
                end

                u163 = os.clock()

                if u128 and _G[("placing%*"):format(a2_2)] then
                    local v1 = (ReplicatedStorage:WaitForChild("structureplace")):InvokeServer(u36[a2_2], (u128:GetPivot()))

                    if v1 == 1 then
                        Notification.New(
                            Notifications,
                            ("Cannot place more than %* structures at once!"):format((workspace:GetAttribute("structure_limit")) or 5),
                            false,
                            {TextColor3 = Color3.fromRGB(255, 176, 97)}
                        )
                        return
                    end

                    if v1 == 2 then
                        Notification.New(
                            Notifications,
                            "You don't have enough resources to use this!",
                            false,
                            {TextColor3 = Color3.fromRGB(255, 176, 97)}
                        )
                        return
                    end

                    if v1 then
                        u134()

                        local u83 = math.max(1, (math.round((workspace:GetAttribute("sc")) or 15)))

                        for k, v in pairs(_G.placementbtns) do
                            if not RunService:IsStudio() and v:FindFirstChild("timer") then
                                task.spawn(function()
                                    -- Line: 4246
                                    -- upvalues: RunService (upval), v (val), u83 (val), a2 (upval)
                                    local timer

                                    if not RunService:IsStudio() then
                                        v.timer.Value = u83
                                    end

                                    while a2 do
                                        if not a2.chassis
                                            or a2.chassis:GetAttribute("Dead")
                                            or not v then
                                            break
                                        end

                                        task.wait(1)

                                        timer = v.timer
                                        timer.Value = timer.Value - 1

                                        if v.timer.Value <= 0 then
                                            break
                                        end
                                    end
                                end)
                            end
                        end
                    end
                end
            end

            local function pressOnCone(a1, a2)
                -- Line: 4267
                -- upvalues: GamepadService (upval), coneAtScreenPoint (upval), u336 (upval), u334 (upval), u335 (upval)
                if not shared.lAltPressed and not GamepadService.GamepadCursorEnabled then
                    local UserInputService = game:GetService("UserInputService")
                    local TouchEnabled = UserInputService.TouchEnabled
                        and (not UserInputService.MouseEnabled
                            or game:GetService("RunService"):IsStudio())

                    if not TouchEnabled then
                        return false
                    end
                end

                local v1 = coneAtScreenPoint(a1, a2, 44)

                if v1 and v1 ~= u336 then
                    u334 = if u334 ~= v1 then v1 else nil
                    u335 = os.clock()

                    return true
                end

                return false
            end

            local clickconn = _G.clickconn
            local v2 = ("%*"):format(a2_2)
            clickconn[v2] = (a2.mouse.Button1Down:Connect(function()
                -- Line: 4282
                -- upvalues: placeConnsDead (val), a2 (upval), GamepadService (upval), LocalPlayer (upval), a2_2 (val)
                -- upvalues: coneAtScreenPoint (upval), u336 (upval), u334 (upval), u335 (upval), confirmPlace (val)
                local TouchEnabled_2, UserInputService_2, X_2, Y_2, v1, v2

                if placeConnsDead() then
                    return
                end

                local TouchEnabled = false

                if _G.freeplaceenabled == true then
                    local UserInputService = game:GetService("UserInputService")
                    TouchEnabled = UserInputService.TouchEnabled
                        and (not UserInputService.MouseEnabled
                            or game:GetService("RunService"):IsStudio())
                        and shared.placingArmed == true
                end

                if TouchEnabled then
                    return
                end

                local X = a2.mouse.X
                local Y = a2.mouse.Y

                if shared.lAltPressed then
                    for i, v in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                        if v.Active then
                            if true then
                                return
                            end

                            if _G[("placing%*"):format(a2_2)] then
                                X_2 = a2.mouse.X
                                Y_2 = a2.mouse.Y

                                if shared.lAltPressed or GamepadService.GamepadCursorEnabled then
                                    v2 = coneAtScreenPoint(X_2, Y_2, 44)

                                    if not v2 or v2 == u336 then
                                        v1 = false
                                    else
                                        u334 = if u334 ~= v2 then v2 else nil
                                        u335 = os.clock()
                                        v1 = true
                                    end
                                else
                                    UserInputService_2 = game:GetService("UserInputService")
                                    TouchEnabled_2 = UserInputService_2.TouchEnabled
                                        and (not UserInputService_2.MouseEnabled
                                            or game:GetService("RunService"):IsStudio())

                                    if TouchEnabled_2 then
                                        v2 = coneAtScreenPoint(X_2, Y_2, 44)

                                        if not v2 or v2 == u336 then
                                            v1 = false
                                        else
                                            u334 = if u334 ~= v2 then v2 else nil
                                            u335 = os.clock()
                                            v1 = true
                                        end
                                    else
                                        v1 = false
                                    end
                                end

                                if v1 then
                                    return
                                end
                            end

                            confirmPlace()

                            return
                        end
                    end
                elseif GamepadService.GamepadCursorEnabled then
                    for i2, i3 in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                        if i3.Active then
                            if true then
                                return
                            end

                            if _G[("placing%*"):format(a2_2)] then
                                X_2 = a2.mouse.X
                                Y_2 = a2.mouse.Y

                                if shared.lAltPressed or GamepadService.GamepadCursorEnabled then
                                    v2 = coneAtScreenPoint(X_2, Y_2, 44)

                                    if not v2 or v2 == u336 then
                                        v1 = false
                                    else
                                        u334 = if u334 ~= v2 then v2 else nil
                                        u335 = os.clock()
                                        v1 = true
                                    end
                                else
                                    UserInputService_2 = game:GetService("UserInputService")
                                    TouchEnabled_2 = UserInputService_2.TouchEnabled
                                        and (not UserInputService_2.MouseEnabled
                                            or game:GetService("RunService"):IsStudio())

                                    if TouchEnabled_2 then
                                        v2 = coneAtScreenPoint(X_2, Y_2, 44)

                                        if not v2 or v2 == u336 then
                                            v1 = false
                                        else
                                            u334 = if u334 ~= v2 then v2 else nil
                                            u335 = os.clock()
                                            v1 = true
                                        end
                                    else
                                        v1 = false
                                    end
                                end

                                if v1 then
                                    return
                                end
                            end

                            confirmPlace()

                            return
                        end
                    end
                end

                if false then
                    return
                end

                if _G[("placing%*"):format(a2_2)] then
                    X_2 = a2.mouse.X
                    Y_2 = a2.mouse.Y

                    if shared.lAltPressed or GamepadService.GamepadCursorEnabled then
                        v2 = coneAtScreenPoint(X_2, Y_2, 44)

                        if not v2 or v2 == u336 then
                            v1 = false
                        else
                            u334 = if u334 ~= v2 then v2 else nil
                            u335 = os.clock()
                            v1 = true
                        end
                    else
                        UserInputService_2 = game:GetService("UserInputService")
                        TouchEnabled_2 = UserInputService_2.TouchEnabled
                            and (not UserInputService_2.MouseEnabled
                                or game:GetService("RunService"):IsStudio())

                        if TouchEnabled_2 then
                            v2 = coneAtScreenPoint(X_2, Y_2, 44)

                            if not v2 or v2 == u336 then
                                v1 = false
                            else
                                u334 = if u334 ~= v2 then v2 else nil
                                u335 = os.clock()
                                v1 = true
                            end
                        else
                            v1 = false
                        end
                    end

                    if v1 then
                        return
                    end
                end

                confirmPlace()
            end))
            local clickconn_2 = _G.clickconn
            v2 = ("%*tap"):format(a2_2)
            clickconn_2[v2] = (UserInputService.TouchTapInWorld:Connect(function(a1, a2)
                -- Line: 4302
                -- upvalues: placeConnsDead (val), a2_2 (val), GamepadService (upval), coneAtScreenPoint (upval)
                -- upvalues: u336 (upval), u334 (upval), u335 (upval), confirmPlace (val)
                if placeConnsDead() then
                    return
                end

                if not a2 then
                    local TouchEnabled = false

                    if _G.freeplaceenabled == true then
                        local UserInputService = game:GetService("UserInputService")
                        TouchEnabled = UserInputService.TouchEnabled
                            and (not UserInputService.MouseEnabled
                                or game:GetService("RunService"):IsStudio())
                            and shared.placingArmed == true
                    end

                    if TouchEnabled then
                        if shared.isInDynamicThumbstickArea and shared.isInDynamicThumbstickArea(a1) then
                            return
                        end

                        if _G[("placing%*"):format(a2_2)] then
                            local v1, v2
                            local X = a1.X
                            local Y = a1.Y

                            if shared.lAltPressed or GamepadService.GamepadCursorEnabled then
                                v2 = coneAtScreenPoint(X, Y, 44)

                                if not v2 or v2 == u336 then
                                    v1 = false
                                else
                                    u334 = if u334 ~= v2 then v2 else nil
                                    u335 = os.clock()
                                    v1 = true
                                end
                            else
                                local UserInputService_2 = game:GetService("UserInputService")
                                local TouchEnabled_2 = UserInputService_2.TouchEnabled
                                    and (not UserInputService_2.MouseEnabled
                                        or game:GetService("RunService"):IsStudio())

                                if TouchEnabled_2 then
                                    v2 = coneAtScreenPoint(X, Y, 44)

                                    if not v2 or v2 == u336 then
                                        v1 = false
                                    else
                                        u334 = if u334 ~= v2 then v2 else nil
                                        u335 = os.clock()
                                        v1 = true
                                    end
                                else
                                    v1 = false
                                end
                            end

                            if v1 then
                                return
                            end
                        end

                        confirmPlace()
                    end
                end
            end))
            local clickconn_3 = _G.clickconn
            v2 = ("%*pad"):format(a2_2)
            clickconn_3[v2] = (UserInputService.InputBegan:Connect(function(a1, a2)
                -- Line: 4322
                -- upvalues: placeConnsDead (val), u132 (ref), GamepadService (upval), UserInputService (upval)
                -- upvalues: LocalPlayer (upval), a2_2 (val), coneAtScreenPoint (upval), u336 (upval), u334 (upval)
                -- upvalues: u335 (upval), confirmPlace (val)
                local GamepadEnabled, GamepadEnabled_2, TouchEnabled, UserInputService_2, UserInputService_3,
                    UserInputService_4, X, X_2, Y, Y_2, v1, v2, v3
                local dispatch = 0

                while true do
                    if dispatch < 27 then
                        if dispatch < 13 then
                            if dispatch < 6 then
                                if dispatch < 3 then
                                    if dispatch < 1 then
                                        dispatch = if not placeConnsDead() then 2 else 1
                                    elseif dispatch < 2 then
                                        return
                                    else
                                        dispatch = if a1.UserInputType.Name:match("^Gamepad") then
                                            4
                                        else
                                            3
                                    end
                                elseif dispatch < 4 then
                                    return
                                else
                                    dispatch = if dispatch < 5 then
                                        if not shared.placingArmed then 9 else 5
                                    else
                                        if a1.KeyCode ~= Enum.KeyCode.DPadLeft then 7 else 6
                                end
                            elseif dispatch < 9 then
                                if dispatch < 7 then
                                    u132 = u132 + 15
                                    dispatch = 9
                                elseif dispatch < 8 then
                                    dispatch = if a1.KeyCode ~= Enum.KeyCode.DPadRight then
                                        9
                                    else
                                        8
                                else
                                    u132 = u132 - 15
                                    dispatch = 9
                                end
                            elseif dispatch < 11 then
                                if dispatch < 10 then
                                    GamepadEnabled = false
                                    dispatch = if a1.KeyCode ~= Enum.KeyCode.ButtonR2 then
                                        19
                                    else
                                        10
                                else
                                    UserInputService_2 = game:GetService("UserInputService")
                                    GamepadEnabled = UserInputService_2.GamepadEnabled
                                    dispatch = if not GamepadEnabled then 14 else 11
                                end
                            elseif dispatch < 12 then
                                dispatch = if UserInputService_2.MouseEnabled then 13 else 12
                            else
                                GamepadEnabled = not UserInputService_2.TouchEnabled
                                dispatch = if GamepadEnabled then 14 else 13
                            end
                        elseif dispatch < 20 then
                            if dispatch < 16 then
                                if dispatch < 14 then
                                    GamepadEnabled = game:GetService("RunService"):IsStudio()
                                    dispatch = 14
                                elseif dispatch < 15 then
                                    dispatch = if not GamepadEnabled then 19 else 15
                                else
                                    GamepadEnabled = true
                                    dispatch = if shared.placingArmed == true then 19 else 16
                                end
                            elseif dispatch < 18 then
                                if dispatch < 17 then
                                    dispatch = if shared.structureToolActive == true then 18 else 17
                                else
                                    GamepadEnabled = false
                                    dispatch = 19
                                end
                            elseif dispatch < 19 then
                                GamepadEnabled = true
                                dispatch = 19
                            else
                                dispatch = if GamepadEnabled then 23 else 20
                            end
                        elseif dispatch < 23 then
                            if dispatch < 21 then
                                dispatch = if a2 then 22 else 21
                            else
                                if not (dispatch < 22) then
                                    return
                                end

                                dispatch = if a1.KeyCode == Enum.KeyCode.ButtonA then 23 else 22
                            end
                        elseif dispatch < 25 then
                            if dispatch < 24 then
                                dispatch = if not GamepadService.GamepadCursorEnabled then 52 else 24
                            else
                                v1 = (UserInputService:GetMouseLocation())
                                    - game:GetService("GuiService"):GetGuiInset()
                                X = v1.X
                                Y = v1.Y
                                dispatch = if shared.lAltPressed then 27 else 25
                            end
                        elseif dispatch < 26 then
                            dispatch = if GamepadService.GamepadCursorEnabled then 27 else 26
                        else
                            v2 = false
                            dispatch = 32
                        end
                    elseif dispatch < 44 then
                        if dispatch < 37 then
                            if dispatch < 33 then
                                if dispatch < 31 then
                                    local dispatchExit = nil

                                    for i6, n in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(X, Y)) do
                                        local dispatch2 = 28

                                        while true do
                                            if not (dispatch2 < 29) then
                                                v2 = true
                                                dispatchExit = 32
                                                break
                                            end

                                            if not n.Active then
                                                break
                                            else
                                                dispatch2 = 29
                                            end
                                        end

                                        if dispatchExit then
                                            break
                                        end
                                    end

                                    dispatch = if dispatchExit == 32 then 32 else 31
                                elseif dispatch < 32 then
                                    v2 = false
                                    dispatch = 32
                                else
                                    dispatch = if not v2 then 34 else 33
                                end
                            elseif dispatch < 35 then
                                if dispatch < 34 then
                                    return
                                else
                                    dispatch = if not _G[("placing%*"):format(a2_2)] then 58 else 35
                                end
                            elseif dispatch < 36 then
                                X_2 = v1.X
                                Y_2 = v1.Y
                                dispatch = if shared.lAltPressed then 42 else 36
                            else
                                dispatch = if GamepadService.GamepadCursorEnabled then 42 else 37
                            end
                        elseif dispatch < 40 then
                            if dispatch < 38 then
                                UserInputService_3 = game:GetService("UserInputService")
                                TouchEnabled = UserInputService_3.TouchEnabled
                                dispatch = if not TouchEnabled then 40 else 38
                            elseif dispatch < 39 then
                                TouchEnabled = not UserInputService_3.MouseEnabled
                                dispatch = if TouchEnabled then 40 else 39
                            else
                                TouchEnabled = game:GetService("RunService"):IsStudio()
                                dispatch = 40
                            end
                        elseif dispatch < 42 then
                            if dispatch < 41 then
                                dispatch = if TouchEnabled then 42 else 41
                            else
                                v2 = false
                                dispatch = 49
                            end
                        elseif dispatch < 43 then
                            v3 = coneAtScreenPoint(X_2, Y_2, 44)
                            dispatch = if not v3 then 48 else 43
                        else
                            dispatch = if v3 == u336 then 48 else 44
                        end
                    elseif dispatch < 52 then
                        if dispatch < 47 then
                            if dispatch < 45 then
                                dispatch = if u334 ~= v3 then 46 else 45
                            else
                                u334 = if dispatch < 46 then nil else v3
                                dispatch = 47
                            end
                        elseif not (dispatch < 49) then
                            if not (dispatch < 50) then
                                return
                            end

                            dispatch = if not v2 then 58 else 50
                        else
                            if dispatch < 48 then
                                u335 = os.clock()
                                v2 = true
                            else
                                v2 = false
                            end

                            dispatch = 49
                        end
                    elseif not (dispatch < 55) then
                        if not (dispatch < 57) then
                            if dispatch < 58 then
                                return
                            end

                            confirmPlace()

                            return
                        end

                        if dispatch < 56 then
                            GamepadEnabled_2 = game:GetService("RunService"):IsStudio()
                            dispatch = 56
                        else
                            dispatch = if GamepadEnabled_2 then 58 else 57
                        end
                    elseif dispatch < 53 then
                        UserInputService_4 = game:GetService("UserInputService")
                        GamepadEnabled_2 = UserInputService_4.GamepadEnabled
                        dispatch = if not GamepadEnabled_2 then 56 else 53
                    elseif dispatch < 54 then
                        dispatch = if UserInputService_4.MouseEnabled then 55 else 54
                    else
                        GamepadEnabled_2 = not UserInputService_4.TouchEnabled
                        dispatch = if GamepadEnabled_2 then 56 else 55
                    end
                end
            end))
            local v3 = u16.MouseButton1Click:Connect(function() -- Line: 4365; upvalues: a2_2 (val)
                _G[("place%*"):format((a2_2:gsub(" ", "")))]()
            end)

            table.insert(shared.turretConns, v3)

            v3 = (u126:GetPropertyChangedSignal("Value")):Connect(function()
                -- Line: 4371
                -- upvalues: u126 (val), u85 (val)
                if not (0 < u126.Value) then
                    u85.Visible = false
                    return
                end

                u85.Visible = true
                u85.Text = math.floor(u126.Value)
            end)
            table.insert(shared.turretConns, v3)

            v3 = a2.mouse.WheelForward:Connect(function() -- Line: 4382; upvalues: u132 (ref)
                u132 = u132 + 15
            end)
            table.insert(shared.turretConns, v3)

            v3 = a2.mouse.WheelBackward:Connect(function() -- Line: 4388; upvalues: u132 (ref)
                u132 = u132 - 15
            end)
            table.insert(shared.turretConns, v3)
        end

        for i, v in ipairs(u55) do
            if not v.dev then
                for i2, i3 in ipairs(v.items) do
                    buildItem(v, i3, i2)
                end
            elseif LocalPlayer:GetAttribute("zonky") == true then
                for i4, j in ipairs(v.items) do
                    buildItem(v, j, i4)
                end
            else
                local u407 = false
                table.insert(
                    shared.turretConns,
                    ((LocalPlayer:GetAttributeChangedSignal("zonky")):Connect(function()
                        -- Line: 4400
                        -- upvalues: u407 (ref), LocalPlayer (upval), Frame (val), v (val), buildItem (val)
                        if not u407 and LocalPlayer:GetAttribute("zonky") == true and Frame.Parent then
                            u407 = true

                            for i, i2 in ipairs(v.items) do
                                buildItem(v, i2, i)
                            end
                        end
                    end))
                )
            end
        end

        for i5, k in ipairs(frameBox:GetChildren()) do
            if k:HasTag("cratebtn") then
                adoptCrate(k)
            end
        end

        refreshRow()
        debug.profileend()
    end

    function u0.createEngineButton(a1, a2)
        -- Line: 4429
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: ClientInputHandler (val)
        local v1

        if not shared.heliConns then
            shared.heliConns = {}
        end

        local v2 = Instance.new("ImageButton", a1)
        v2.MouseButton1Down:Connect(playSelectSound)

        local v3 = squareButton(v2)
        v3.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v3.Size = UDim2.new(0.9, 0, 0.9, 0)
        v3.Name = "Engine"
        v3.BackgroundTransparency = 0.7
        v3.BorderSizePixel = 0
        v3.BackgroundColor3 = Color3.new(0, 0, 0)
        v3.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v3.Image = "rbxassetid://9452693245"
        v3.ImageTransparency = 1
        v3.ClipsDescendants = false
        v2 = Instance.new("UIStroke", v3)
        v2.Thickness = 0
        v2.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        local u58 = Instance.new("ImageLabel", v3)
        u58.BackgroundTransparency = 1
        u58.Position = UDim2.new(0.5, 0, 0.45, 0)
        u58.AnchorPoint = Vector2.new(0.5, 0.5)
        u58.Image = "rbxassetid://9452693245"
        u58.Size = UDim2.new(0.8, 0, 0.8, 0)
        u58.ImageColor3 = Color3.fromRGB(164, 255, 175)
        u58.Name = "img"
        local v4 = Instance.new("TextLabel", v3)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v3.Selectable = false
        end

        bindKeyLabel(v4, "enginetoggle")

        v4.AnchorPoint = Vector2.new(0, 1)
        v4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v4.RichText = true
        v4.TextStrokeTransparency = 1
        local v5 = Instance.new("UIStroke", v4)
        v5.Thickness = 2
        v5.Color = u38
        v5.Transparency = 0.7
        v4.TextColor3 = Color3.new(1, 1, 1)
        v4.BorderSizePixel = 0
        v4.BackgroundTransparency = 0.4
        v4.TextXAlignment = Enum.TextXAlignment.Left
        v4.TextYAlignment = Enum.TextYAlignment.Center
        v4.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v4.TextScaled = true
        v4.Size = UDim2.new(1, 0, 0.28, 0)
        v4.Name = "key"
        v4.ZIndex = 3
        v5 = Instance.new("TextLabel", v3)
        v5.Size = UDim2.new(1, 0, 0.2, 0)
        v5.AnchorPoint = Vector2.new(1, 1)
        v5.Position = UDim2.new(1, 0, 1, 0)
        v5.TextXAlignment = Enum.TextXAlignment.Center
        v5.TextYAlignment = Enum.TextYAlignment.Center
        v5.Text = "Engine"
        v5.BackgroundTransparency = 1
        v5.TextStrokeTransparency = 1
        v4 = Instance.new("UIStroke", v5)
        v4.Thickness = 2
        v4.Color = u38
        v4.Transparency = 0.7
        v5.TextColor3 = Color3.new(1, 1, 1)
        v5.BorderSizePixel = 0
        v5.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v5.TextScaled = true
        v5.Name = "textshell"
        v5.Parent = v3
        local EngineOn = a2:WaitForChild("EngineOn")
        local u197 = Color3.fromRGB(164, 255, 175)
        local u202 = Color3.fromRGB(255, 121, 121)
        local u207 = Color3.fromRGB(255, 209, 123)
        local u212 = Color3.fromRGB(52, 52, 52)
        local Attribute = a2:GetAttribute("plane")

        if not Attribute then
            Attribute = a2:GetAttribute("heli")
        end

        local function allEnginesDead() -- Line: 4520; upvalues: a2 (val)
            for i, v in ipairs(a2:GetDescendants()) do
                if v:IsA("BasePart") and v.Name == "Engine" and 0 < (v:GetAttribute("Health") or 0) then
                    return false
                end
            end

            return true
        end

        local function paint(a1)
            -- Line: 4529
            -- upvalues: Attribute (val), allEnginesDead (val), u58 (val), u207 (val), EngineOn (val), u197 (val)
            -- upvalues: u202 (val), u212 (val)
            if not a1 then
                return
            end

            if 0 < (a1:GetAttribute("Health") or 0) then
                if a1:GetAttribute("cranking") then
                    u58.ImageColor3 = u207
                    return
                end

                if EngineOn.Value then
                    u58.ImageColor3 = u197
                    return
                end

                u58.ImageColor3 = u202

                return
            end

            if Attribute and not allEnginesDead() then
                if a1:GetAttribute("cranking") then
                    u58.ImageColor3 = u207
                    return
                end

                if EngineOn.Value then
                    u58.ImageColor3 = u197
                    return
                end

                u58.ImageColor3 = u202

                return
            end

            u58.ImageColor3 = u212
        end

        local function connectEngineState(a1, a2) -- Line: 4545; upvalues: paint (val), EngineOn (val)
            paint(a1)

            table.insert(
                a2,
                (EngineOn.Changed:Connect(function() -- Line: 4548; upvalues: paint (upval), a1 (val)
                    paint(a1)
                end))
            )

            table.insert(
                a2,
                ((a1:GetAttributeChangedSignal("cranking")):Connect(function()
                    -- Line: 4552
                    -- upvalues: paint (upval), a1 (val)
                    paint(a1)
                end))
            )
        end

        local function resolveEngine(a1, a2_2) -- Line: 4557; upvalues: a2 (val)
            local u3 = a1()

            if u3 then
                a2_2(u3)
                return
            end

            task.spawn(function() -- Line: 4565; upvalues: a2 (upval), u3 (ref), a1 (val), a2_2 (val)
                local v1 = os.clock() + 10

                while os.clock() < v1 do
                    if not a2.Parent then
                        break
                    end

                    u3 = a1()

                    if u3 then
                        a2_2(u3)
                        return
                    end

                    task.wait(0.25)
                end
            end)
        end

        if EngineOn and not a2:GetAttribute("heli") then
            local u300

            if a2:GetAttribute("plane") then
                local u242 = nil

                local function onEngine(a1)
                    -- Line: 4585
                    -- upvalues: u242 (ref), connectEngineState (val), a2 (val), allEnginesDead (val), paint (val)
                    u242 = a1
                    connectEngineState(a1, shared.turretConns)

                    for i, v in ipairs(a2:GetDescendants()) do
                        if v:IsA("BasePart") and v.Name == "Engine" then
                            table.insert(
                                shared.turretConns,
                                ((v:GetAttributeChangedSignal("Health")):Connect(function()
                                    -- Line: 4591
                                    -- upvalues: a2 (upval), allEnginesDead (upval), paint (upval), a1 (val)
                                    if a2.EngineOn.Value and allEnginesDead() then
                                        _G.enginetoggle("off")
                                        return
                                    end

                                    paint(a1)
                                end))
                            )
                        end
                    end
                end

                local function u244() -- Line: 4602; upvalues: a2 (val)
                    return a2:FindFirstChild("Engine", true)
                end

                local Engine = a2:FindFirstChild("Engine", true)

                if not Engine then
                    task.spawn(function() -- Line: 4565; upvalues: a2 (val), Engine (ref), u244 (val), onEngine (val)
                        local v1 = os.clock() + 10

                        while os.clock() < v1 do
                            if not a2.Parent then
                                break
                            end

                            Engine = u244()

                            if Engine then
                                onEngine(Engine)
                                return
                            end

                            task.wait(0.25)
                        end
                    end)
                else
                    onEngine(Engine)
                end

                local __G = _G

                function __G.enginetoggle(a1)
                    -- Line: 4606
                    -- upvalues: ClientInputHandler (upval), u242 (ref), u58 (val), u207 (val), paint (val)
                    local v1
                    _, _, v1 = ClientInputHandler:InvokeServer("eng", a1)

                    if u242 then
                        if v1 == "starting" then
                            u58.ImageColor3 = u207
                            return
                        end

                        paint(u242)
                    end
                end

                _G.engicon = u58
                v1 = v3.MouseButton1Click:Connect(function() -- Line: 4620
                    _G.enginetoggle()
                end)

                table.insert(shared.turretConns, v1)

                return
            end

            local u275 = nil

            local function findTankEngine() -- Line: 4630; upvalues: a2 (val)
                local Hull = a2:FindFirstChild("Hull")
                local Model = Hull and Hull:FindFirstChildOfClass("Model")
                local v1 = Model and Model:FindFirstChild("Hull")

                return v1 and v1:FindFirstChild("Engine") or nil
            end

            local function onEngine_2(a1)
                -- Line: 4638
                -- upvalues: u275 (ref), connectEngineState (val), a2 (val), paint (val)
                u275 = a1
                connectEngineState(a1, shared.turretConns)

                table.insert(
                    shared.turretConns,
                    ((a1:GetAttributeChangedSignal("Health")):Connect(function()
                        -- Line: 4642
                        -- upvalues: a2 (upval), a1 (val), paint (upval)
                        if a2.EngineOn.Value and (a1:GetAttribute("Health") or 0) <= 0 then
                            _G.enginetoggle("off")
                            return
                        end

                        paint(a1)
                    end))
                )
            end

            local Hull = a2:FindFirstChild("Hull")
            local Model = Hull and Hull:FindFirstChildOfClass("Model")
            local v6 = Model and Model:FindFirstChild("Hull")

            if not v6 then
                u300 = nil
            else
                u300 = v6:FindFirstChild("Engine")

                if not u300 then
                    u300 = nil
                end
            end

            if not u300 then
                task.spawn(function()
                    -- Line: 4565
                    -- upvalues: a2 (val), u300 (ref), findTankEngine (val), onEngine_2 (val)
                    local v1 = os.clock() + 10

                    while os.clock() < v1 do
                        if not a2.Parent then
                            break
                        end

                        u300 = findTankEngine()

                        if u300 then
                            onEngine_2(u300)
                            return
                        end

                        task.wait(0.25)
                    end
                end)
            else
                onEngine_2(u300)
            end

            local __G_2 = _G

            function __G_2.enginetoggle(a1)
                -- Line: 4653
                -- upvalues: ClientInputHandler (upval), u275 (ref), u58 (val), u207 (val), paint (val)
                local v1
                _, _, v1 = ClientInputHandler:InvokeServer("eng", a1)

                if u275 then
                    if v1 == "starting" then
                        u58.ImageColor3 = u207
                        return
                    end

                    paint(u275)
                end
            end

            _G.engicon = u58
            local v7 = v3.MouseButton1Click:Connect(function() -- Line: 4667
                _G.enginetoggle()
            end)

            table.insert(shared.turretConns, v7)

            return
        end

        if EngineOn and a2:GetAttribute("heli") then
            local u364 = nil

            local function onEngine_3(a1)
                -- Line: 4675
                -- upvalues: u364 (ref), connectEngineState (val), a2 (val), allEnginesDead (val), paint (val)
                u364 = a1
                connectEngineState(a1, shared.heliConns)

                for i, v in ipairs(a2:GetDescendants()) do
                    if v:IsA("BasePart") and v.Name == "Engine" then
                        table.insert(
                            shared.heliConns,
                            ((v:GetAttributeChangedSignal("Health")):Connect(function()
                                -- Line: 4681
                                -- upvalues: a2 (upval), allEnginesDead (upval), paint (upval), a1 (val)
                                if a2.EngineOn.Value and allEnginesDead() then
                                    _G.enginetoggle("off")
                                    return
                                end

                                paint(a1)
                            end))
                        )
                    end
                end
            end

            local function u369() -- Line: 4692; upvalues: a2 (val)
                return a2:FindFirstChild("Engine", true)
            end

            local Engine_2 = a2:FindFirstChild("Engine", true)

            if not Engine_2 then
                task.spawn(function() -- Line: 4565; upvalues: a2 (val), Engine_2 (ref), u369 (val), onEngine_3 (val)
                    local v1 = os.clock() + 10

                    while os.clock() < v1 do
                        if not a2.Parent then
                            break
                        end

                        Engine_2 = u369()

                        if Engine_2 then
                            onEngine_3(Engine_2)
                            return
                        end

                        task.wait(0.25)
                    end
                end)
            else
                onEngine_3(Engine_2)
            end

            local __G_3 = _G

            function __G_3.enginetoggle(a1)
                -- Line: 4696
                -- upvalues: ClientInputHandler (upval), u364 (ref), u58 (val), u207 (val), paint (val)
                local v1
                _, _, v1 = ClientInputHandler:InvokeServer("eng", a1)

                if u364 then
                    if v1 == "starting" then
                        u58.ImageColor3 = u207
                        return
                    end

                    paint(u364)
                end
            end

            _G.engicon = u58
            v1 = v3.MouseButton1Click:Connect(function() -- Line: 4710
                _G.enginetoggle()
            end)

            table.insert(shared.heliConns, v1)
        end
    end

    local u418 = Color3.fromRGB(60, 140, 255)
    local u423 = Color3.fromRGB(80, 80, 80)

    local function makeAPSRing(a1) -- Line: 4721
        debug.profilebegin("makeAPSRing")

        local Frame = Instance.new("Frame")
        Frame.Name = "APSRingFrame"
        Frame.BackgroundTransparency = 1
        local v1 = a1 and UDim2.new(0.75, 0, 0.75, 0) or UDim2.new(1, 0, 1, 0)
        Frame.Size = v1
        Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v1 = Instance.new("CanvasGroup", Frame)
        v1.Name = "Left"
        v1.Size = UDim2.new(0.5, 0, 1, 0)
        v1.BackgroundTransparency = 1
        v1.ClipsDescendants = true
        local v2 = Instance.new("ImageLabel", v1)
        v2.ImageTransparency = 0
        v2.BackgroundTransparency = 1
        v2.ImageColor3 = Color3.fromHSV(0.3333333333333333, 1, 1)
        v2.Size = UDim2.new(2, 0, 1, 0)
        v2.Image = "rbxassetid://13896348981"
        v1 = Instance.new("UIGradient", v2)
        v1.Rotation = 180
        v1.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.4999, 0),
            NumberSequenceKeypoint.new(0.5001, 1),
            (NumberSequenceKeypoint.new(1, 1)),
        })
        local v3 = Instance.new("CanvasGroup", Frame)
        v3.Name = "Right"
        v3.Size = UDim2.new(0.5, 0, 1, 0)
        v3.BackgroundTransparency = 1
        v3.Position = UDim2.new(0.5, 0, 0, 0)
        v3.ClipsDescendants = true
        local v4 = Instance.new("ImageLabel", v3)
        v4.ImageTransparency = 0
        v4.AnchorPoint = Vector2.new(0.5, 0)
        v4.BackgroundTransparency = 1
        v4.ImageColor3 = Color3.fromHSV(0.3333333333333333, 1, 1)
        v4.Size = UDim2.new(2, 0, 1, 0)
        v4.Image = "rbxassetid://13896348981"
        v3 = Instance.new("UIGradient", v4)
        v3.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.4999, 0),
            NumberSequenceKeypoint.new(0.5001, 1),
            (NumberSequenceKeypoint.new(1, 1)),
        })

        debug.profileend()

        return Frame, v1, v3, v2, v4
    end

    function u0.InitAPSRing(a1, a2)
        -- Line: 4773
        -- upvalues: makeAPSRing (val), u423 (val), u418 (val), LocalPlayer (val), ViewportHud (val)
        -- types: a2: userdata
        local u2 = false
        local u3 = false
        local u4 = nil
        local u5 = nil

        task.defer(function()
            -- Line: 4776
            -- upvalues: a1 (val), a2 (val), u2 (ref), u4 (ref), u3 (ref), u5 (ref), makeAPSRing (upval), u423 (upval)
            -- upvalues: u418 (upval), LocalPlayer (upval), ViewportHud (upval)
            local Hull, Turret, cooldownLeft, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
            debug.profilebegin("InitAPSRing")

            local v11 = {}
            local v12 = {}
            local u381 = 0
            local u408 = 0
            local _next = next
            local v13 = nil

            for k, v in _next, a1, v13 do
                Turret = a2.Turret
                v10 = v:IsDescendantOf(Turret)
                Hull = a2.Hull
                v1 = v:IsDescendantOf(Hull)

                if v10 and not u2 then
                    u2 = true
                    u4 = Instance.new("Frame")
                    u4.Name = "TotalAPSFrameTurret"
                    u4.BackgroundTransparency = 1
                    u4.Position = UDim2.new(0, 0, 1, 0)
                    u4.Size = UDim2.new(0.35, 0, 0.35, 0)
                    u4.AnchorPoint = Vector2.new(0, 1)
                    u4.SizeConstraint = Enum.SizeConstraint.RelativeYY
                end

                if v1 and not u3 then
                    u3 = true
                    u5 = Instance.new("Frame")
                    u5.Name = "TotalAPSFrameHull"
                    u5.BackgroundTransparency = 1
                    u5.Position = UDim2.new(0, 0, 1, 0)
                    u5.Size = UDim2.new(0.35, 0, 0.35, 0)
                    u5.AnchorPoint = Vector2.new(0, 1)
                    u5.SizeConstraint = Enum.SizeConstraint.RelativeYY
                end

                u114, v2, v3, u117, u118 = makeAPSRing(v1)

                if v:GetAttribute("HzLimit") then
                    v4 = v:GetAttribute("HzLimit").Y - v:GetAttribute("HzLimit").X
                    v5 = (v:GetAttribute("HzLimit").Y + v:GetAttribute("HzLimit").X) / 2
                    local TextLabel = Instance.new("TextLabel")
                    TextLabel.BackgroundTransparency = 1
                    TextLabel.TextStrokeTransparency = 0.8
                    TextLabel.Text = v:GetAttribute("Charges")
                    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                    v6 = math.sin((math.rad(v5 + 180))) * 0.45
                    v7 = math.cos((math.rad(v5 + 180))) * 0.45
                    v8 = 1

                    if table.find(v12, Vector2.new(v6, v7)) then
                        v8 = 0.9
                    end

                    if v1 and v11 then
                        v8 = if not table.find(v11, Vector2.new(v6, v7)) then 0.7 else 0.6
                    end

                    TextLabel.Position = UDim2.new(v8 * v6 + 0.5, 0, v8 * v7 + 0.5, 0)
                    table.insert(v1 and v11 or v12, (Vector2.new(v6, v7)))

                    TextLabel.Size = UDim2.new(0.05, 0, 0.05, 0)
                    TextLabel.Font = Enum.Font.Gotham
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Center
                    TextLabel.TextYAlignment = Enum.TextYAlignment.Center
                    TextLabel.TextColor3 = Color3.fromHSV(0.3333333333333333, 1, 1)
                    TextLabel.TextScaled = true
                    local u270 = TextLabel:Clone()
                    u270.Name = "APSCooldown"
                    u270.Position = TextLabel.Position + UDim2.new(0, 0, 0.065, 0)
                    u270.Size = UDim2.new(0.35, 0, 0.04, 0)
                    u270.TextScaled = true
                    u270.Text = ""
                    u270.Visible = false
                    v3.Rotation = math.clamp(v4, 0, 180)
                    v2.Rotation = math.clamp(v4, 180, 360)
                    TextLabel.Parent = v10 and u4 or u5
                    u270.Parent = TextLabel.Parent
                    u114.Rotation = -(v4 / 2 + v5)
                    u114.Parent = v10 and u4 or u5

                    if v:GetAttribute("HzLimit").X < u381 then
                        u381 = math.clamp((v:GetAttribute("HzLimit")).X, -180, 180)
                    end

                    if u408 < v:GetAttribute("HzLimit").Y then
                        u408 = math.clamp((v:GetAttribute("HzLimit")).Y, -180, 180)
                    end

                    function cooldownLeft() -- Line: 4851; upvalues: v (val)
                        local Attribute = v:GetAttribute("LastFiredTime")

                        if not Attribute then
                            return 0
                        end

                        return Attribute + (v:GetAttribute("Cooldown") or 5)
                            - workspace:GetServerTimeNow()
                    end

                    local u411 = 0

                    local function updateColor()
                        -- Line: 4859
                        -- upvalues: v (val), u117 (val), u423 (upval), u118 (val), TextLabel (val), u270 (val)
                        -- upvalues: u114 (val), u418 (upval)
                        debug.profilebegin("updateColor")

                        local Attribute = v:GetAttribute("Charges")
                        local v1 = math.max(Attribute / (v:GetAttribute("TotalCharges")), 0)
                        local v2 = math.max(math.min((v.APS:GetAttribute("Health")) / v.APS:GetAttribute("TotalHealth"), (v.RefRadar.Value:GetAttribute("Health")) / (v.RefRadar.Value:GetAttribute("TotalHealth"))), 0)

                        if Attribute <= 0 then
                            u117.ImageColor3 = u423
                            u118.ImageColor3 = u423
                            TextLabel.TextColor3 = u423
                            u270.Visible = false
                            u114.ZIndex = -5
                        elseif not (v2 <= 0) then
                            local Attribute_6 = v:GetAttribute("LastFiredTime")

                            if not ((if Attribute_6 then
                                Attribute_6 + (v:GetAttribute("Cooldown") or 5)
                                    - workspace:GetServerTimeNow()
                            else
                                0)
                                > 0) then
                                u117.ImageColor3 = Color3.fromHSV(v2 / 3, 1, 1)
                                u118.ImageColor3 = Color3.fromHSV(v2 / 3, 1, 1)
                                TextLabel.TextColor3 = Color3.fromHSV(v1 / 3, 1, 1)
                                u270.Visible = false
                            else
                                u117.ImageColor3 = u418
                                u118.ImageColor3 = u418
                                TextLabel.TextColor3 = u418
                                u270.TextColor3 = u418
                            end

                            u114.ZIndex = math.ceil(v2 * 100)
                        else
                            u117.ImageColor3 = u423
                            u118.ImageColor3 = u423
                            TextLabel.TextColor3 = u423
                            u270.Visible = false
                            u114.ZIndex = -5
                        end

                        debug.profileend()
                    end

                    v9 = (v:GetAttributeChangedSignal("Charges")):Connect(function()
                        -- Line: 4919
                        -- upvalues: TextLabel (val), v (val), updateColor (val)
                        TextLabel.Text = v:GetAttribute("Charges")
                        updateColor()
                    end)

                    table.insert(shared.turretConns, v9)

                    v9 = (v:GetAttributeChangedSignal("LastFiredTime")):Connect(function()
                        -- Line: 4895
                        -- upvalues: u411 (ref), updateColor (val), v (val), u270 (val)
                        u411 = u411 + 1
                        local u2 = u411

                        updateColor()

                        local Attribute = v:GetAttribute("LastFiredTime")

                        if (if Attribute then
                            Attribute + (v:GetAttribute("Cooldown") or 5) - workspace:GetServerTimeNow()
                        else
                            0)
                            <= 0 then
                            return
                        end

                        task.spawn(function()
                            -- Line: 4900
                            -- upvalues: u270 (upval), u2 (val), u411 (upval), v (upval), updateColor (upval)
                            local Attribute, v1, v2
                            local v3 = nil
                            u270.Visible = true

                            while u2 == u411 do
                                if not v.Parent then
                                    break
                                end

                                Attribute = v:GetAttribute("LastFiredTime")

                                if (if Attribute then
                                    Attribute + (v:GetAttribute("Cooldown") or 5)
                                        - workspace:GetServerTimeNow()
                                else
                                    0)
                                    <= 0 then
                                    break
                                end

                                v2 = string.format("%.1fs", v1)

                                if v2 ~= v3 then
                                    v3 = v2
                                    u270.Text = v2
                                end

                                task.wait(0.1)
                            end

                            if u2 == u411 and v.Parent then
                                u270.Visible = false
                                updateColor()
                            end
                        end)
                    end)
                    table.insert(shared.turretConns, v9)

                    v9 = (v.APS:GetAttributeChangedSignal("Health")):Connect(function()
                        -- Line: 4928
                        -- upvalues: updateColor (val)
                        updateColor()
                    end)
                    table.insert(shared.turretConns, v9)

                    v9 = (v.RefRadar.Value:GetAttributeChangedSignal("Health")):Connect(function()
                        -- Line: 4933
                        -- upvalues: updateColor (val)
                        updateColor()
                    end)
                    table.insert(shared.turretConns, v9)

                    u411 = u411 + 1
                    local u504 = u411

                    updateColor()

                    v3 = v:GetAttribute("LastFiredTime")

                    if not ((if v3 then
                        v3 + (v:GetAttribute("Cooldown") or 5) - workspace:GetServerTimeNow()
                    else
                        0)
                        <= 0) then
                        task.spawn(function()
                            -- Line: 4900
                            -- upvalues: u270 (val), u504 (val), u411 (ref), v (val), updateColor (val)
                            local Attribute, v1, v2
                            local v3 = nil
                            u270.Visible = true

                            while u504 == u411 do
                                if not v.Parent then
                                    break
                                end

                                Attribute = v:GetAttribute("LastFiredTime")

                                if (if Attribute then
                                    Attribute + (v:GetAttribute("Cooldown") or 5)
                                        - workspace:GetServerTimeNow()
                                else
                                    0)
                                    <= 0 then
                                    break
                                end

                                v2 = string.format("%.1fs", v1)

                                if v2 ~= v3 then
                                    v3 = v2
                                    u270.Text = v2
                                end

                                task.wait(0.1)
                            end

                            if u504 == u411 and v.Parent then
                                u270.Visible = false
                                updateColor()
                            end
                        end)
                    end
                else
                    warn(("[E-107] APS %s on %s has no HzLimit attribute; its ring was skipped"):format(v.Name, v.Parent and v.Parent.Name or "?"))
                end
            end

            a2:SetAttribute("MaxAPS", u408)
            a2:SetAttribute("MinAPS", u381)

            task.defer(function()
                -- Line: 4944
                -- upvalues: u4 (upval), makeAPSRing (upval), u408 (ref), u381 (ref), LocalPlayer (upval)
                -- upvalues: ViewportHud (upval), a2 (upval)
                if u4 then
                    local v1
                    local v2 = makeAPSRing()
                    v2.Name = "ResupAPSRing"
                    v2.Size = UDim2.new(0.975, 0, 0.975, 0)
                    v2.ZIndex = 1000
                    v2.Rotation = -(u408 - u381) / 2
                    v2.Parent = u4
                    u4.Parent = LocalPlayer.PlayerGui.ViewPort

                    ViewportHud.attachAPS(u4)

                    local PrimaryPart = a2.Turret[a2.TurretStr.Value].PrimaryPart

                    while a2:GetAttribute("Dead") ~= true do
                        if not a2.Parent then
                            break
                        end

                        _, v1 = workspace.CurrentCamera.CFrame:ToObjectSpace(PrimaryPart.CFrame):ToOrientation()
                        u4.Rotation = -math.deg(v1)

                        task.wait()
                    end
                end
            end)

            task.defer(function()
                -- Line: 4962
                -- upvalues: u5 (upval), makeAPSRing (upval), u408 (ref), u381 (ref), LocalPlayer (upval)
                -- upvalues: ViewportHud (upval), a2 (upval)
                if u5 then
                    local v1
                    local v2 = makeAPSRing()
                    v2.Name = "ResupAPSRing"
                    v2.Size = UDim2.new(0.975, 0, 0.975, 0)
                    v2.ZIndex = 1000
                    v2.Rotation = -(u408 - u381) / 2
                    v2.Parent = u5
                    u5.Parent = LocalPlayer.PlayerGui.ViewPort

                    ViewportHud.attachAPS(u5)

                    local HullNode = a2.HullNode

                    while a2:GetAttribute("Dead") ~= true do
                        if not a2.Parent then
                            break
                        end

                        _, v1 = workspace.CurrentCamera.CFrame:ToObjectSpace(HullNode.CFrame):ToOrientation()
                        u5.Rotation = -math.deg(v1)

                        task.wait()
                    end
                end
            end)

            debug.profileend()
        end)
    end

    function u0.createRepairSG()
        -- Line: 4984
        -- upvalues: ReplicatedStorage (val), LocalPlayer (val), playSelectSound (val), Inputs (val)
        debug.profilebegin("createRepairSG")

        local v1 = Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
        local u13 = Instance.new("Frame", v1)
        u13.Size = UDim2.new(1, 0, 0.1, 0)
        u13.Position = UDim2.new(0.5, 0, 0.79, 0)
        u13.BackgroundTransparency = 1
        u13.BorderSizePixel = 0
        u13.AnchorPoint = Vector2.new(0.5, 0)
        v1.Name = "RepairGUIs"
        local RunService = game:GetService("RunService")
        local TweenService = game:GetService("TweenService")
        local u43 = {}
        local u47 = shared.CombineRepairs == true
        local u48 = 0.25

        local function lerp(a1, a2, a3) -- Line: 5004
            return a1 + (a2 - a1) * a3
        end

        local function layoutStride() -- Line: 5008; upvalues: u13 (val)
            return u13.AbsoluteSize.Y + 0.005 * u13.AbsoluteSize.X
        end

        local function registerRepairItem(a1, a2, a3, a4, a5)
            -- Line: 5014
            -- upvalues: u43 (val), u47 (ref), TweenService (val)
            local ImageTransparency_2, v1
            local u5 = {
                remaining = (1 / 0),
                targetX = 0,
                finishing = false,
                fade = 0,
                dead = false,
                gui = a1,
                countdown = a2,
                right = a3,
                left = a4,
                id = a5,
            }
            u43[#u43 + 1] = u5
            u47 = shared.CombineRepairs == true
            a1.Visible = not u47

            for i, v in ipairs(a1:GetDescendants()) do
                if v:IsA("ImageLabel") then
                    ImageTransparency_2 = v.ImageTransparency
                    v.ImageTransparency = 1
                    v1 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

                    TweenService:Create(
                        v,
                        v1,
                        {ImageTransparency = ImageTransparency_2}
                    ):Play()
                end
            end

            local ImageTransparency = a1.ImageTransparency
            a1.ImageTransparency = 1

            TweenService:Create(
                a1,
                TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                {ImageTransparency = ImageTransparency}
            ):Play()

            if a2 then
                a2.TextTransparency = 1
                a2.TextStrokeTransparency = 1

                TweenService:Create(
                    a2,
                    TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    {TextTransparency = 0, TextStrokeTransparency = 0.5}
                ):Play()
            end

            a1.Destroying:Once(function() -- Line: 5048; upvalues: u5 (val)
                u5.dead = true
            end)

            return function(a1) -- Line: 5052; upvalues: u5 (val)
                u5.remaining = a1
            end
        end

        local function buildRepairGui(a1) -- Line: 5057; upvalues: u13 (val)
            local v1 = Instance.new("ImageLabel", u13)
            v1.Name = "repairBG"
            v1.BackgroundTransparency = 1
            v1.Image = "rbxassetid://13898661066"
            v1.ImageTransparency = 0.7
            v1.ImageColor3 = Color3.fromRGB(255, 255, 255)
            v1.Position = UDim2.new(0, 0, 0.5, 0)
            v1.Size = UDim2.new(1, 0, 1, 0)
            v1.AnchorPoint = Vector2.new(0.5, 0.5)
            v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
            local v2 = Instance.new("Frame", v1)
            v2.Name = "Left"
            v2.Size = UDim2.new(0.5, 0, 1, 0)
            v2.BackgroundTransparency = 1
            v2.ClipsDescendants = true
            local v3 = Instance.new("ImageLabel", v2)
            v3.ImageTransparency = 0
            v3.BackgroundTransparency = 1
            v3.Size = UDim2.new(2, 0, 1, 0)
            v3.Image = "rbxassetid://13896348981"
            v2 = Instance.new("UIGradient", v3)
            v2.Rotation = 180
            v2.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.4999, 0),
                NumberSequenceKeypoint.new(0.5001, 1),
                (NumberSequenceKeypoint.new(1, 1)),
            })
            local v4 = Instance.new("Frame", v1)
            v4.Name = "Right"
            v4.Size = UDim2.new(0.5, 0, 1, 0)
            v4.BackgroundTransparency = 1
            v4.Position = UDim2.new(0.5, 0, 0, 0)
            v4.ClipsDescendants = true
            local v5 = Instance.new("ImageLabel", v4)
            v5.ImageTransparency = 0
            v5.AnchorPoint = Vector2.new(0.5, 0)
            v5.BackgroundTransparency = 1
            v5.Size = UDim2.new(2, 0, 1, 0)
            v5.Image = "rbxassetid://13896348981"
            v4 = Instance.new("UIGradient", v5)
            v4.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.4999, 0),
                NumberSequenceKeypoint.new(0.5001, 1),
                (NumberSequenceKeypoint.new(1, 1)),
            })
            local v6 = Instance.new("ImageLabel", v1)
            v6.Name = "Icon"
            v6.Size = UDim2.new(0.6, 0, 0.6, 0)
            v6.BackgroundTransparency = 1
            v6.Image = a1 or "rbxassetid://4483345737"
            v6.AnchorPoint = Vector2.new(0.5, 0.5)
            v6.Position = UDim2.new(0.5, 0, 0.5, 0)
            local TextLabel = Instance.new("TextLabel")
            TextLabel.Name = "Countdown"
            TextLabel.BackgroundTransparency = 1
            TextLabel.AnchorPoint = Vector2.new(0.5, 1)
            TextLabel.Position = UDim2.new(0.5, 0, 0, 0)
            TextLabel.Size = UDim2.new(1.4, 0, 0.3, 0)
            TextLabel.Font = Enum.Font.Gotham
            TextLabel.TextScaled = true
            TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            TextLabel.TextStrokeTransparency = 0.7
            TextLabel.Text = ""
            TextLabel.ZIndex = 10
            TextLabel.Parent = v1

            return v1, v5, v3, v4, v2, TextLabel, v6
        end

        local u61 = Color3.fromRGB(155, 255, 0)
        local u66 = Color3.fromRGB(255, 255, 255)
        local u67 = {}
        local v2, v3, v4, v5, v6, v7, v8 = buildRepairGui()
        u67.gui = v2
        u67.rightImg = v3
        u67.leftImg = v4
        u67.right = v5
        u67.left = v6
        u67.countdown = v7
        u67.icon = v8
        u67.gui.Name = "RepairSummary"
        u67.gui.Position = UDim2.new(0.5, 0, 0.5, 0)
        u67.gui.Visible = false
        u67.alpha = 1
        u67.green = 0
        u67.progress = 0
        u67.done = false

        local function spinnerOf(a1) -- Line: 5144
            if a1.right and a1.left then
                return (math.clamp((a1.right.Rotation + a1.left.Rotation - 180) / 360, 0, 1))
            end

            return 0
        end

        local function updateSummary(a1, a2, a3)
            -- Line: 5151
            -- upvalues: u47 (ref), u67 (val), u43 (val), u66 (val), u61 (val)
            local v1

            if not u47 then
                if not u47 or not (u67.alpha < 1) then
                    u67.alpha = 1
                else
                    if not u67.done then
                        for i, v in ipairs(u43) do
                            if v.finishing then
                                u67.done = true
                                break
                            end
                        end
                    end

                    if u67.done then
                        u67.progress = 1
                        u67.green = math.min(1, u67.green + a1 / 0.2)
                        u67.countdown.Text = "0.0"
                    end

                    u67.alpha = math.min(1, u67.alpha + a1 / 0.5)
                end
            elseif #a2 > 0 then
                local v2 = nil
                local v3, v4, v5 = a2, a1, a3

                for i4, j in ipairs(a2) do
                    if j.remaining < (1 / 0) then
                        if not v2 or v2.remaining < j.remaining then
                            v2 = j
                        end
                    end
                end

                v2 = v2 or v3[1]
                v1 = if not v2.right then
                    0
                else
                    if v2.left then
                        math.clamp((v2.right.Rotation + v2.left.Rotation - 180) / 360, 0, 1)
                    else
                        0

                if 1 <= u67.alpha then
                    u67.progress = v1
                    u67.green = 0
                    u67.countdown.Text = ""
                end

                u67.done = false
                u67.alpha = math.max(0, u67.alpha - v4 / 0.25)
                u67.green = math.max(0, u67.green - v4 / 0.2)
                local progress = u67.progress
                u67.progress = progress + (v1 - progress) * v5

                if v2.id and u67.icon.Image ~= v2.id then
                    u67.icon.Image = v2.id
                end

                if v2.remaining < (1 / 0) then
                    u67.countdown.Text = string.format("%.1f", (math.max(v2.remaining, 0)))
                end
            elseif not u47 or not (u67.alpha < 1) then
                u67.alpha = 1
            else
                if not u67.done then
                    for i2, i3 in ipairs(u43) do
                        if i3.finishing then
                            u67.done = true
                            break
                        end
                    end
                end

                if u67.done then
                    u67.progress = 1
                    u67.green = math.min(1, u67.green + a1 / 0.2)
                    u67.countdown.Text = "0.0"
                end

                u67.alpha = math.min(1, u67.alpha + a1 / 0.5)
            end

            local alpha_3 = u67.alpha
            v1 = alpha_3 < 1

            if u67.gui.Visible ~= v1 then
                u67.gui.Visible = v1
            end

            if not v1 then
                return
            end

            u67.gui.ImageTransparency = 0.7 + 0.30000000000000004 * alpha_3
            u67.icon.ImageTransparency = alpha_3
            u67.leftImg.ImageTransparency = alpha_3
            u67.rightImg.ImageTransparency = alpha_3
            v1 = u66:Lerp(u61, u67.green)
            u67.leftImg.ImageColor3 = v1
            u67.rightImg.ImageColor3 = v1
            v1 = u67.progress * 360
            u67.right.Rotation = math.clamp(v1, 0, 180)
            u67.left.Rotation = math.clamp(v1, 180, 360)
            u67.countdown.TextTransparency = alpha_3
            u67.countdown.TextStrokeTransparency = 0.5 + 0.5 * alpha_3
        end

        local AssistSync = ReplicatedStorage:WaitForChild("AssistSync", 5)
        local u99 = 0
        local u100 = false
        local u108 = RunService.RenderStepped:Connect(function(a1)
            -- Line: 5222
            -- upvalues: u48 (ref), u47 (ref), u43 (val), u13 (val), updateSummary (val), AssistSync (val), u99 (ref)
            -- upvalues: u100 (ref)
            local v1
            u48 = u48 - a1

            if u48 <= 0 then
                u48 = 0.25
                u47 = shared.CombineRepairs == true
            end

            for i = #u43, 1, -1 do
                v1 = u43[i]

                if v1.dead or not v1.gui.Parent then
                    table.remove(u43, i)
                end
            end

            local v2 = {}

            for i2, v in ipairs(u43) do
                if v.remaining <= 0.05 then
                    v.finishing = true
                end

                if not v.finishing then
                    v2[#v2 + 1] = v
                end
            end

            local remaining_4 = nil

            for i3, j in ipairs(v2) do
                if j.remaining < (1 / 0) then
                    if not remaining_4 or remaining_4 < j.remaining then
                        remaining_4 = j.remaining
                    end
                end
            end

            shared.repairRemaining = remaining_4
            local v3 = 1 - math.exp(-a1 * 14)
            local v4 = #u43

            if v4 > 0 then
                local currentX, v5
                table.sort(
                    v2,
                    function(a1, a2) -- Line: 5252
                        return a1.remaining < a2.remaining
                    end
                )

                v4 = u13.AbsoluteSize.Y + 0.005 * u13.AbsoluteSize.X
                v1 = #v2

                for i4, k in ipairs(v2) do
                    k.targetX = (i4 - 1 - (v1 - 1) / 2) * v4
                end

                for i5, n in ipairs(u43) do
                    if n.gui.Visible == u47 then
                        n.gui.Visible = not u47
                    end

                    if n.currentX ~= nil then
                        currentX = n.currentX
                        n.currentX = currentX + (n.targetX - currentX) * v3
                    else
                        n.currentX = n.targetX
                    end

                    n.gui.Position = UDim2.new(0.5, n.currentX, 0.5, 0)

                    if n.countdown then
                        if n.finishing then
                            v5 = n.fade + a1 / 0.4
                            n.fade = math.min(1, v5)
                            n.countdown.Text = "0.0"
                            n.countdown.TextTransparency = n.fade
                            n.countdown.TextStrokeTransparency = 0.5 + 0.5 * n.fade
                        elseif n.remaining < (1 / 0) then
                            n.countdown.Text = string.format("%.1f", (math.max(n.remaining, 0)))
                        end
                    end
                end
            end

            updateSummary(a1, v2, v3)

            if AssistSync then
                local remaining_3 = nil
                local remaining_2 = nil

                for i6, m in ipairs(v2) do
                    if m.remaining < (1 / 0) then
                        if m.gui.Name ~= "ReplenishCrew" then
                            if not remaining_3 or remaining_3 < m.remaining then
                                remaining_3 = m.remaining
                            end
                        elseif not remaining_2 or remaining_2 < m.remaining then
                            remaining_2 = m.remaining
                        end
                    end
                end

                local v6 = nil
                local extinguishEndTime = shared.extinguishEndTime

                if extinguishEndTime then
                    local v7 = os.clock()

                    if v7 < extinguishEndTime then
                        v6 = extinguishEndTime - v7
                    end
                end

                v3 = true

                if remaining_3 == nil then
                    v3 = true

                    if v6 == nil then
                        v3 = remaining_2 ~= nil
                    end
                end

                u99 = u99 + a1

                if u99 >= 0.3 then
                    if v3 or u100 then
                        u99 = 0
                        u100 = v3

                        AssistSync:FireServer(remaining_3, v6, remaining_2)
                    end
                end
            end
        end)

        v1.Destroying:Once(function() -- Line: 5319; upvalues: u108 (ref), AssistSync (val), u100 (ref)
            if u108 then
                u108:Disconnect()
            end

            if AssistSync and u100 then
                AssistSync:FireServer(nil, nil)
            end
        end)

        local _shared = shared

        function _shared.makeRepairGui(a1) -- Line: 5327; upvalues: buildRepairGui (val), registerRepairItem (val)
            debug.profilebegin("makeRepairGui")

            local u6, v1, v2, v3, v4, v5 = buildRepairGui(a1)
            local v6 = registerRepairItem(u6, v5, v3, v4, a1 or "rbxassetid://4483345737")
            local _shared = shared
            local repairSpinners = shared.repairSpinners or setmetatable(
                {},
                {__mode = "k"}
            )
            _shared.repairSpinners = repairSpinners
            local repairSpinners_2 = shared.repairSpinners
            repairSpinners_2[u6] = {id = a1 or "rbxassetid://4483345737", right = v3, left = v4}

            u6.Destroying:Once(function() -- Line: 5334; upvalues: u6 (val)
                if shared.repairSpinners then
                    shared.repairSpinners[u6] = nil
                end
            end)

            debug.profileend()

            return u6, v1, v2, v3, v4, v6
        end

        local _shared_2 = shared

        function _shared_2.makeRepairButton(a1, a2)
            -- Line: 5343
            -- upvalues: LocalPlayer (upval), playSelectSound (upval), Inputs (upval)
            local ImageLabel, TextLabel, new_2, v1, v2, v3, v4, v5, v6, v7
            debug.profilebegin("makeRepairButton")

            if shared.crewRole == "driver" and type(a1) == "string" then
                if a2 == "RepairLabel" or a2 == "UnRepairLabel" then
                    a1 = (a1:gsub("to stop repairing", "to stop assisting")):gsub("to repair", "to assist repairs")
                end
            end

            if a2 ~= "RepairLabel" and a2 ~= "UnRepairLabel" and a2 ~= "FireLabel" then
                v1 = Instance.new("ImageButton", LocalPlayer.PlayerGui.ownNotif)
                v1.MouseButton1Down:Connect(playSelectSound)

                v1.Name = a2
                v1.BackgroundTransparency = 1
                v1.Image = "rbxassetid://13898661066"
                v1.ImageTransparency = 0.7
                v1.ImageColor3 = Color3.fromRGB(255, 255, 255)
                v1.Position = UDim2.new(0.5, 0, 0.7, 0)
                v1.Size = UDim2.new(0.1, 0, 0.1, 0)
                v1.AnchorPoint = Vector2.new(0.5, 0.5)
                v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
                ImageLabel = Instance.new("ImageLabel")
                ImageLabel.Position = UDim2.new(0.5, 0, 0, 0)
                ImageLabel.AnchorPoint = Vector2.new(0.5, 1)
                ImageLabel.Size = UDim2.new(0, 0, 0.3, 0)
                ImageLabel.Image = "rbxassetid://15419953087"
                ImageLabel.BackgroundTransparency = 1
                ImageLabel.AutomaticSize = Enum.AutomaticSize.X
                ImageLabel.ScaleType = Enum.ScaleType.Slice
                ImageLabel.SliceCenter = Rect.new(100, 100, 100, 100)
                ImageLabel.Parent = v1
                TextLabel = Instance.new("TextLabel")
                TextLabel.RichText = true
                TextLabel.BackgroundTransparency = 1
                TextLabel.TextScaled = true
                TextLabel.Font = Enum.Font.Gotham
                TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                TextLabel.Text = " " .. a1 .. " "
                TextLabel.TextWrapped = false
                TextLabel.TextSize = workspace.CurrentCamera.ViewportSize.Y / 30
                TextLabel.Position = UDim2.new(0, 0, 0, 0)
                TextLabel.Size = UDim2.new(0, 0, 1, 0)
                TextLabel.AutomaticSize = Enum.AutomaticSize.X
                TextLabel.Parent = ImageLabel
                v3 = Instance.new("Frame", v1)
                v3.Name = "Left"
                v3.Size = UDim2.new(0.5, 0, 1, 0)
                v3.BackgroundTransparency = 1
                v3.ClipsDescendants = true
                v2 = Instance.new("ImageLabel", v3)
                v2.ImageTransparency = 0
                v2.BackgroundTransparency = 1
                v2.Size = UDim2.new(2, 0, 1, 0)
                v2.Image = "rbxassetid://13896348981"
                v3 = Instance.new("UIGradient", v2)
                v3.Rotation = 180
                v3.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.4999, 0),
                    NumberSequenceKeypoint.new(0.5001, 1),
                    (NumberSequenceKeypoint.new(1, 1)),
                })
                v4 = Instance.new("Frame", v1)
                v4.Name = "Right"
                v4.Size = UDim2.new(0.5, 0, 1, 0)
                v4.BackgroundTransparency = 1
                v4.Position = UDim2.new(0.5, 0, 0, 0)
                v4.ClipsDescendants = true
                v5 = Instance.new("ImageLabel", v4)
                v5.ImageTransparency = 0
                v5.AnchorPoint = Vector2.new(0.5, 0)
                v5.BackgroundTransparency = 1
                v5.Size = UDim2.new(2, 0, 1, 0)
                v5.Image = "rbxassetid://13896348981"
                v4 = Instance.new("UIGradient", v5)
                new_2 = NumberSequence.new
                v7 = {
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.4999, 0),
                    NumberSequenceKeypoint.new(0.5001, 1),
                    (NumberSequenceKeypoint.new(1, 1)),
                }
                v4.Transparency = new_2(v7)
                v6 = Instance.new("ImageLabel", v1)
                v6.Size = UDim2.new(0.6, 0, 0.6, 0)
                v6.BackgroundTransparency = 1
                v6.Image = "rbxassetid://9442338600"

                if a2 == "FireLabel" then
                    v6.Image = "rbxassetid://9444520689"
                end

                v6.AnchorPoint = Vector2.new(0.5, 0.5)
                v6.Position = UDim2.new(0.5, 0, 0.5, 0)

                if a2 ~= "FireLabel" then
                    v7 = v1.MouseButton1Down:Connect(function() -- Line: 5441; upvalues: Inputs (upval)
                        Inputs.holdF()
                    end)
                    table.insert(shared.repairInputConns, v7)

                    v1.MouseButton1Up:Connect(function() -- Line: 5446; upvalues: Inputs (upval)
                        Inputs.releaseF()
                    end)

                    table.insert(shared.repairInputConns, v7)
                else
                    v6 = v1.MouseButton1Click:Connect(function() -- Line: 5436; upvalues: Inputs (upval)
                        Inputs.tap6()
                    end)
                    table.insert(shared.putOutFireConns, v6)
                end

                debug.profileend()

                return v1, v5, v2, v4, v3
            end

            if LocalPlayer
                and LocalPlayer.PlayerGui
                and LocalPlayer.PlayerGui:FindFirstChild("ownNotif") then
                if LocalPlayer.PlayerGui.ownNotif:FindFirstChild("OtherRepairLabel") then
                    LocalPlayer.PlayerGui.ownNotif.OtherRepairLabel:Destroy()
                end

                if LocalPlayer.PlayerGui.ownNotif:FindFirstChild("UnOtherRepairLabel") then
                    LocalPlayer.PlayerGui.ownNotif.UnOtherRepairLabel:Destroy()
                end

                game.ReplicatedStorage.yoomY:FireServer(false)

                v1 = Instance.new("ImageButton", LocalPlayer.PlayerGui.ownNotif)
                v1.MouseButton1Down:Connect(playSelectSound)

                v1.Name = a2
                v1.BackgroundTransparency = 1
                v1.Image = "rbxassetid://13898661066"
                v1.ImageTransparency = 0.7
                v1.ImageColor3 = Color3.fromRGB(255, 255, 255)
                v1.Position = UDim2.new(0.5, 0, 0.7, 0)
                v1.Size = UDim2.new(0.1, 0, 0.1, 0)
                v1.AnchorPoint = Vector2.new(0.5, 0.5)
                v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
                ImageLabel = Instance.new("ImageLabel")
                ImageLabel.Position = UDim2.new(0.5, 0, 0, 0)
                ImageLabel.AnchorPoint = Vector2.new(0.5, 1)
                ImageLabel.Size = UDim2.new(0, 0, 0.3, 0)
                ImageLabel.Image = "rbxassetid://15419953087"
                ImageLabel.BackgroundTransparency = 1
                ImageLabel.AutomaticSize = Enum.AutomaticSize.X
                ImageLabel.ScaleType = Enum.ScaleType.Slice
                ImageLabel.SliceCenter = Rect.new(100, 100, 100, 100)
                ImageLabel.Parent = v1
                TextLabel = Instance.new("TextLabel")
                TextLabel.RichText = true
                TextLabel.BackgroundTransparency = 1
                TextLabel.TextScaled = true
                TextLabel.Font = Enum.Font.Gotham
                TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                TextLabel.Text = " " .. a1 .. " "
                TextLabel.TextWrapped = false
                TextLabel.TextSize = workspace.CurrentCamera.ViewportSize.Y / 30
                TextLabel.Position = UDim2.new(0, 0, 0, 0)
                TextLabel.Size = UDim2.new(0, 0, 1, 0)
                TextLabel.AutomaticSize = Enum.AutomaticSize.X
                TextLabel.Parent = ImageLabel
                v3 = Instance.new("Frame", v1)
                v3.Name = "Left"
                v3.Size = UDim2.new(0.5, 0, 1, 0)
                v3.BackgroundTransparency = 1
                v3.ClipsDescendants = true
                v2 = Instance.new("ImageLabel", v3)
                v2.ImageTransparency = 0
                v2.BackgroundTransparency = 1
                v2.Size = UDim2.new(2, 0, 1, 0)
                v2.Image = "rbxassetid://13896348981"
                v3 = Instance.new("UIGradient", v2)
                v3.Rotation = 180
                v3.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.4999, 0),
                    NumberSequenceKeypoint.new(0.5001, 1),
                    (NumberSequenceKeypoint.new(1, 1)),
                })
                v4 = Instance.new("Frame", v1)
                v4.Name = "Right"
                v4.Size = UDim2.new(0.5, 0, 1, 0)
                v4.BackgroundTransparency = 1
                v4.Position = UDim2.new(0.5, 0, 0, 0)
                v4.ClipsDescendants = true
                v5 = Instance.new("ImageLabel", v4)
                v5.ImageTransparency = 0
                v5.AnchorPoint = Vector2.new(0.5, 0)
                v5.BackgroundTransparency = 1
                v5.Size = UDim2.new(2, 0, 1, 0)
                v5.Image = "rbxassetid://13896348981"
                v4 = Instance.new("UIGradient", v5)
                new_2 = NumberSequence.new
                v7 = {
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.4999, 0),
                    NumberSequenceKeypoint.new(0.5001, 1),
                    (NumberSequenceKeypoint.new(1, 1)),
                }
                v4.Transparency = new_2(v7)
                v6 = Instance.new("ImageLabel", v1)
                v6.Size = UDim2.new(0.6, 0, 0.6, 0)
                v6.BackgroundTransparency = 1
                v6.Image = "rbxassetid://9442338600"

                if a2 == "FireLabel" then
                    v6.Image = "rbxassetid://9444520689"
                end

                v6.AnchorPoint = Vector2.new(0.5, 0.5)
                v6.Position = UDim2.new(0.5, 0, 0.5, 0)

                if a2 ~= "FireLabel" then
                    v7 = v1.MouseButton1Down:Connect(function() -- Line: 5441; upvalues: Inputs (upval)
                        Inputs.holdF()
                    end)
                    table.insert(shared.repairInputConns, v7)

                    v1.MouseButton1Up:Connect(function() -- Line: 5446; upvalues: Inputs (upval)
                        Inputs.releaseF()
                    end)

                    table.insert(shared.repairInputConns, v7)
                else
                    v6 = v1.MouseButton1Click:Connect(function() -- Line: 5436; upvalues: Inputs (upval)
                        Inputs.tap6()
                    end)
                    table.insert(shared.putOutFireConns, v6)
                end

                debug.profileend()

                return v1, v5, v2, v4, v3
            end

            game.ReplicatedStorage.yoomY:FireServer(false)
        end

        debug.profileend()
    end

    local function getViewPort(a1) -- Line: 5458
        local PlayerGui = a1.PlayerGui
        local v1 = nil
        local v2 = nil

        for i, j in PlayerGui:GetChildren() do
            if j:IsA("ScreenGui") and j.Name == "ViewPort" then
                if not j:HasTag("dronehide") then
                    v2 = v2 or j
                else
                    v1 = j
                end
            end
        end

        v1 = v1 or v2

        if not v1 then
            v1 = Instance.new("ScreenGui")
            v1.Name = "ViewPort"
            v1.IgnoreGuiInset = true
            v1.ScreenInsets = Enum.ScreenInsets.None
            v1.DisplayOrder = 1
            v1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

            v1:AddTag("dronehide")

            v2 = Instance.new("UIPadding", v1)
            v2.PaddingBottom = UDim.new(0, 10)
            v2.PaddingLeft = UDim.new(0, 10)
            v2.PaddingRight = UDim.new(0, 10)
            v2.PaddingTop = UDim.new(0, 10)
            v1.Parent = PlayerGui
        end

        return v1
    end

    local u433 = {"RightFire", "LeftFire", "RightMG", "RightRkt", "MobileAim"}

    local function purgeMobileActionButtons(a1) -- Line: 5491; upvalues: u433 (val)
        local PlayerGui = a1 and a1:FindFirstChild("PlayerGui")

        if not PlayerGui then
            return
        end

        local Other = PlayerGui:FindFirstChild("Other")

        if Other then
            for i, j in Other:GetChildren() do
                if j.Name == "DroneUp" or j.Name == "DroneDown" then
                    j:Destroy()
                end
            end
        end

        for k, n in PlayerGui:GetChildren() do
            if n:IsA("ScreenGui") then
                if n.Name == "ViewPort" then
                    for m, i5 in n:GetChildren() do
                        if i5:IsA("ImageButton") then
                            for i6, i7 in u433 do
                                if i5.Name:sub(1, #i7) == i7 then
                                    i5:Destroy()
                                    break
                                end
                            end
                        end
                    end
                elseif n.Name == "ViewPort2" then
                    for i8, i9 in n:GetChildren() do
                        if i9:IsA("ImageButton") then
                            for i10, i11 in u433 do
                                if i9.Name:sub(1, #i11) == i11 then
                                    i9:Destroy()
                                    break
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    local function v19(a1) -- Line: 5520
        local ownNotif = a1.PlayerGui:FindFirstChild("ownNotif")
        local ModuleTextContainer = ownNotif and ownNotif:FindFirstChild("ModuleTextContainer")

        if not ModuleTextContainer then
            return 0
        end

        return -ModuleTextContainer.AbsolutePosition.X
            - ModuleTextContainer.AbsoluteSize.X / 2
    end

    function u0.createFireButtons(a1) -- Line: 5530; upvalues: getViewPort (val), playSelectSound (val)
        debug.profilebegin("createFireButtons")

        local v1 = getViewPort(a1)
        local v2 = Instance.new("ImageButton", v1)

        v2.MouseButton1Down:Connect(playSelectSound)

        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.175, 0, 0.175, 0)
        v2.AnchorPoint = Vector2.new(1, 1)
        local ImageLabel = v1:FindFirstChild("ImageLabel")
        local v3 = ImageLabel
            and UDim2.new(0, ImageLabel.AbsoluteSize.X + 50, -0.15, ImageLabel.AbsolutePosition.Y)
            or UDim2.new(0.32, 50, 0.8, 0)
        v2.Position = v3
        v2.Image = "rbxassetid://9478614560"
        v2.BackgroundTransparency = 0.8
        v2.BackgroundColor3 = Color3.new(0, 0, 0)
        v2.Name = "LeftFire"
        local v4 = Instance.new("UICorner", v2)
        v4.CornerRadius = UDim.new(1, 0)
        v4 = Instance.new("UIStroke", v2)
        v4.Thickness = 1
        v4.Color = Color3.fromRGB(150, 150, 150)
        v4 = v2:Clone()

        v4.MouseButton1Down:Connect(playSelectSound)

        v4.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v4.Parent = v1
        v4.Size = UDim2.new(0.175, 0, 0.175, 0)
        v4.AnchorPoint = Vector2.new(1, 1)
        local ownNotif = a1.PlayerGui:FindFirstChild("ownNotif")
        local ModuleTextContainer = ownNotif and ownNotif:FindFirstChild("ModuleTextContainer")
        v1 = if ModuleTextContainer then
            -ModuleTextContainer.AbsolutePosition.X
                - ModuleTextContainer.AbsoluteSize.X / 2
        else
            0
        v3 = not (v1 == 0) and UDim2.new(1, v1 - 50, 0.688, -18)
            or UDim2.new(0.98, -50, 0.688, -18)
        v4.Position = v3
        v4.Name = "RightFire"

        debug.profileend()

        return {v2, v4}
    end

    function u0.createMobileMGButton(a1) -- Line: 5567; upvalues: getViewPort (val), playSelectSound (val)
        debug.profilebegin("createMobileMGButton")

        local v1 = Instance.new("ImageButton", (getViewPort(a1)))
        v1.MouseButton1Down:Connect(playSelectSound)

        v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v1.Size = UDim2.new(0.0875, 0, 0.0875, 0)
        v1.AnchorPoint = Vector2.new(1, 1)
        local new = UDim2.new
        local ownNotif = a1.PlayerGui:FindFirstChild("ownNotif")
        local ModuleTextContainer = ownNotif and ownNotif:FindFirstChild("ModuleTextContainer")
        v1.Position = new(0.93, (if ModuleTextContainer then -ModuleTextContainer.AbsolutePosition.X - ModuleTextContainer.AbsoluteSize.X / 2 else 0) - 50, 0.52, -18)
        v1.Image = "rbxassetid://14211632428"
        v1.BackgroundTransparency = 0.8
        v1.BackgroundColor3 = Color3.new(0, 0, 0)
        v1.Name = "RightMG"
        local v2 = Instance.new("UICorner", v1)
        v2.CornerRadius = UDim.new(1, 0)
        v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 1
        v2.Color = Color3.fromRGB(150, 150, 150)

        debug.profileend()

        return v1
    end

    function u0.createMobileDroneButtons(a1) -- Line: 5587; upvalues: playSelectSound (val)
        debug.profilebegin("createMobileDroneButtons")

        local v1 = Instance.new("ImageButton", a1.PlayerGui.Other)
        v1.MouseButton1Down:Connect(playSelectSound)

        v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v1.Size = UDim2.new(0.0875, 0, 0.0875, 0)
        v1.AnchorPoint = Vector2.new(1, 1)
        v1.Position = UDim2.new(0.9, 0, 0.425, -18)
        v1.Image = ""
        v1.BackgroundTransparency = 0.8
        v1.BackgroundColor3 = Color3.new(0, 0, 0)
        v1.Name = "DroneUp"
        v1.Visible = false

        v1:AddTag("showindrone")

        local v2 = Instance.new("ImageLabel", v1)
        v2.AnchorPoint = Vector2.new(0.5, 0.5)
        v2.Position = UDim2.new(0.5, 0, 0.5, 0)
        v2.BackgroundTransparency = 1
        v2.Size = UDim2.new(1, 0, 1, 0)
        v2.Rotation = 90
        v2.Image = "rbxassetid://4370337241"
        v2.Name = "icon"
        v2 = Instance.new("UICorner", v1)
        v2.CornerRadius = UDim.new(1, 0)
        v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 1
        v2.Color = Color3.fromRGB(150, 150, 150)
        v2 = v1:Clone()

        v2.MouseButton1Down:Connect(playSelectSound)

        v2.Parent = v1.Parent
        v2.Name = "DroneDown"
        v2.icon.Rotation = -90
        v2.Position = UDim2.new(0.9, 0, 0.6, -18)

        debug.profileend()

        return v1, v2
    end

    function u0.createConsoleDroneButtons(a1)
        -- Line: 5628
        -- upvalues: playSelectSound (val), bindKeyLabel (val), u38 (val)
        debug.profilebegin("createConsoleDroneButtons")

        local v1 = Instance.new("ImageButton", a1.PlayerGui.Other)
        v1.MouseButton1Down:Connect(playSelectSound)

        v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v1.Size = UDim2.new(0.034999999999999996, 0, 0.034999999999999996, 0)
        v1.AnchorPoint = Vector2.new(1, 1)
        v1.Position = UDim2.new(0.95, 0, 0.425, -18)
        v1.Image = ""
        v1.BackgroundTransparency = 0.8
        v1.BackgroundColor3 = Color3.new(0, 0, 0)
        v1.Name = "DroneUp"
        v1.Visible = false
        local v2 = Instance.new("TextLabel", v1)
        v2.AnchorPoint = Vector2.new(0.5, 0.5)
        v2.Position = UDim2.new(0.5, 0, 0.5, 0)
        v2.BackgroundTransparency = 1
        v2.Size = UDim2.new(0.8, 0, 0.8, 0)

        bindKeyLabel(v2, "droneup")

        v2.RichText = true
        v2.RichText = true
        v2.TextScaled = true
        v2.Name = "icon"
        v2.TextColor3 = Color3.fromRGB(255, 223, 64)
        v2 = Instance.new("UICorner", v1)
        v2.CornerRadius = UDim.new(1, 0)
        v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 1
        v2.Color = Color3.fromRGB(150, 150, 150)
        v2 = v1:Clone()

        v2.MouseButton1Down:Connect(playSelectSound)

        v2.Parent = v1.Parent
        v2.Name = "DroneDown"
        v2.Position = UDim2.new(0.95, 0, 0.5, -18)
        v2.icon.TextColor3 = Color3.fromRGB(255, 63, 56)

        bindKeyLabel(v2.icon, "dronedown")

        v2.icon.RichText = true
        local v3 = Instance.new("UIStroke", v2)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7

        debug.profileend()

        return v1, v2
    end

    function u0.createDroneButtons(a1) -- Line: 5673; upvalues: playSelectSound (val), bindKeyLabel (val)
        debug.profilebegin("createDroneButtons")

        local v1 = Instance.new("ImageButton", a1.PlayerGui.Other)
        v1.MouseButton1Down:Connect(playSelectSound)

        v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v1.Size = UDim2.new(0.15, 0, 0.034999999999999996, 0)
        v1.AnchorPoint = Vector2.new(1, 1)
        v1.Position = UDim2.new(0.96, 0, 0.45, -18)
        v1.Image = ""
        v1.BackgroundTransparency = 0.8
        v1.BackgroundColor3 = Color3.new(0, 0, 0)
        v1.Name = "DroneUp"
        v1.Visible = false
        local v2 = Instance.new("TextLabel", v1)
        v2.AnchorPoint = Vector2.new(0.5, 0.5)
        v2.Position = UDim2.new(0.5, 0, 0.5, 0)
        v2.BackgroundTransparency = 1
        v2.Size = UDim2.new(0.8, 0, 0.8, 0)

        bindKeyLabel(v2, "droneup")

        v2.RichText = true
        v2.TextScaled = true
        v2.Name = "icon"
        v2.TextColor3 = Color3.fromRGB(225, 225, 225)
        v2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v2 = Instance.new("UICorner", v1)
        v2.CornerRadius = UDim.new(0.1, 0)
        v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 1
        v2.Color = Color3.fromRGB(150, 150, 150)
        v2 = v1:Clone()

        v2.MouseButton1Down:Connect(playSelectSound)

        v2.Parent = v1.Parent
        v2.Name = "DroneDown"
        v2.Position = UDim2.new(0.96, 0, 0.5, -18)
        v2.icon.TextColor3 = Color3.fromRGB(225, 225, 225)

        bindKeyLabel(v2.icon, "dronedown")

        v2.icon.RichText = true
        debug.profileend()

        return v1, v2
    end

    function u0.createMobileRktButton(a1) -- Line: 5720; upvalues: getViewPort (val), playSelectSound (val)
        debug.profilebegin("createMobileRktButton")

        local v1 = Instance.new("ImageButton", (getViewPort(a1)))
        v1.MouseButton1Down:Connect(playSelectSound)

        v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v1.Size = UDim2.new(0.0875, 0, 0.0875, 0)
        v1.AnchorPoint = Vector2.new(1, 1)
        local new = UDim2.new
        local ownNotif = a1.PlayerGui:FindFirstChild("ownNotif")
        local ModuleTextContainer = ownNotif and ownNotif:FindFirstChild("ModuleTextContainer")
        v1.Position = new(0.885, (if ModuleTextContainer then -ModuleTextContainer.AbsolutePosition.X - ModuleTextContainer.AbsoluteSize.X / 2 else 0) - 50, 0.6, -18)
        v1.Image = "rbxassetid://13518375921"
        v1.BackgroundTransparency = 0.8
        v1.BackgroundColor3 = Color3.new(0, 0, 0)
        v1.Name = "RightRkt"
        local v2 = Instance.new("UICorner", v1)
        v2.CornerRadius = UDim.new(1, 0)
        v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 1
        v2.Color = Color3.fromRGB(150, 150, 150)

        debug.profileend()

        return v1
    end

    function u0.createAimButton(a1) -- Line: 5740; upvalues: getViewPort (val), playSelectSound (val)
        debug.profilebegin("createAimButton")

        local v1 = Instance.new("ImageButton", (getViewPort(a1)))
        v1.MouseButton1Down:Connect(playSelectSound)

        v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v1.Size = UDim2.new(0.105, 0, 0.105, 0)
        v1.AnchorPoint = Vector2.new(1, 1)
        local new = UDim2.new
        local ownNotif = a1.PlayerGui:FindFirstChild("ownNotif")
        local ModuleTextContainer = ownNotif and ownNotif:FindFirstChild("ModuleTextContainer")
        v1.Position = new(1, (if ModuleTextContainer then -ModuleTextContainer.AbsolutePosition.X - ModuleTextContainer.AbsoluteSize.X / 2 else 0) - 50, 0.5, -18)
        v1.Image = "rbxassetid://10766614758"
        v1.BackgroundTransparency = 0.8
        v1.BackgroundColor3 = Color3.new(0, 0, 0)
        v1.Name = "MobileAim"
        local v2 = Instance.new("UICorner", v1)
        v2.CornerRadius = UDim.new(1, 0)
        v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 1
        v2.Color = Color3.fromRGB(150, 150, 150)

        debug.profileend()

        return v1
    end

    function applyAutoFlex(a1, a2, a3, a4) -- Line: 5761
        local u4 = false
        local u5 = nil
        local queue = nil

        local function refresh()
            -- Line: 5766
            -- upvalues: u4 (ref), a1 (val), a2 (val), a3 (val), a4 (val), u5 (ref), queue (ref)
            local X_2, key
            u4 = false
            local X = a1.AbsoluteSize.X
            local Y = a1.AbsoluteSize.Y
            local v1 = a2.Padding.Scale * X + a2.Padding.Offset
            local v2 = 0
            local v3 = 0
            local v4 = 0

            for i, v in ipairs(a1:GetChildren()) do
                if v:IsA("GuiObject") and v.Visible then
                    v4 = v4 + 1
                    X_2 = v.Size.X

                    if v.SizeConstraint ~= Enum.SizeConstraint.RelativeYY then
                        v3 = v3 + (X_2.Scale * X + X_2.Offset)
                    else
                        v2 = v2 + X_2.Scale
                        v3 = v3 + X_2.Offset
                    end

                    if a3 and shared.isMobile then
                        key = v:FindFirstChild("key")

                        if key then
                            key.Visible = false
                        end
                    end
                end
            end

            if X <= 0 then
                return
            end

            if v4 > 1 then
                v3 = v3 + v1 * (v4 - 1)
            end

            if a4 then
                a4(if not (v2 > 0) then nil else math.max(1, (math.floor((X - v3) / v2))))
            end

            v4 = v2 * Y + v3

            if not (X + 0.5 < v4) then
                a2.HorizontalFlex = Enum.UIFlexAlignment.None
            elseif X ~= u5 then
                a2.HorizontalFlex = Enum.UIFlexAlignment.None
                queue()
            else
                a2.HorizontalFlex = Enum.UIFlexAlignment.Fill
            end

            u5 = X
        end

        function queue() -- Line: 5805; upvalues: u4 (ref), refresh (val)
            if u4 then
                return
            end

            u4 = true
            task.defer(refresh)
        end

        local u12 = setmetatable(
            {},
            {__mode = "k"}
        )

        local function watchChild(a1) -- Line: 5812; upvalues: u12 (val), queue (ref)
            if a1:IsA("GuiObject") and not u12[a1] then
                u12[a1] = true
                table.insert(shared.connTblShell, ((a1:GetPropertyChangedSignal("Size")):Connect(queue)))
                table.insert(shared.connTblShell, ((a1:GetPropertyChangedSignal("SizeConstraint")):Connect(queue)))
                table.insert(shared.connTblShell, ((a1:GetPropertyChangedSignal("Visible")):Connect(queue)))
            end
        end

        for i, v in ipairs(a1:GetChildren()) do
            watchChild(v)
        end

        local connTblShell = shared.connTblShell
        local v1 = queue

        table.insert(connTblShell, ((a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(v1)))

        table.insert(
            shared.connTblShell,
            (a1.ChildAdded:Connect(function(a1) -- Line: 5824; upvalues: watchChild (val), queue (ref)
                watchChild(a1)
                queue()
            end))
        )

        table.insert(shared.connTblShell, (a1.ChildRemoved:Connect(queue)))
        queue()
    end

    local u449 = false
    local u450 = 0
    local u454 = setmetatable(
        {},
        {__mode = "k"}
    )
    local u455 = nil

    local function v20(a1) -- Line: 5840
        local Parent = a1 and a1.Parent
        return Parent and Parent:FindFirstChild("Detached")
    end

    local function radarHolder(a1) -- Line: 5845
        local Parent = a1 and a1.Parent
        return Parent and Parent:FindFirstChild("RadarDock")
    end

    function u0.barTile(a1, a2) -- Line: 5850
        if not a1 then
            return nil
        end

        local v1 = a1:FindFirstChild(a2)

        if v1 then
            return v1
        end

        local Parent = a1 and a1.Parent
        local v2 = Parent and Parent:FindFirstChild("Detached")
        v1 = v2 and v2:FindFirstChild(a2)

        if v1 then
            return v1
        end

        local Parent_2 = a1 and a1.Parent
        local RadarDock = Parent_2 and Parent_2:FindFirstChild("RadarDock")

        return RadarDock and RadarDock:FindFirstChild(a2) or nil
    end

    function u0.barTiles(a1) -- Line: 5867
        local v1 = {}

        if not a1 then
            return v1
        end

        for i, v in ipairs(a1:GetChildren()) do
            table.insert(v1, v)
        end

        local _ipairs = ipairs
        local v2 = {}
        local Parent = a1 and a1.Parent
        local v3 = Parent and Parent:FindFirstChild("Detached") or false
        local Parent_2 = a1 and a1.Parent
        local v4 = Parent_2 and Parent_2:FindFirstChild("RadarDock")
        v2[1] = v3
        v2[2] = v4 or false

        for i2, i3 in _ipairs(v2) do
            if i3 then
                for i4, j in ipairs(i3:GetChildren()) do
                    if j:IsA("GuiObject") then
                        table.insert(v1, j)
                    end
                end
            end
        end

        return v1
    end

    shared.barTile = u0.barTile
    shared.barTiles = u0.barTiles
    shared.roundBarTile = u0.roundTile

    local function sequenceBar(a1) -- Line: 5891; upvalues: u450 (ref)
        local LayoutOrder
        local v1 = {}

        for i, v in ipairs(a1:GetChildren()) do
            if v:IsA("GuiObject") then
                if v:GetAttribute("barSeq") == nil then
                    u450 = u450 + 1
                    LayoutOrder = v.LayoutOrder

                    v:SetAttribute("barOrder", LayoutOrder)
                    v:SetAttribute("barSeq", u450)
                end

                table.insert(v1, v)
            end
        end

        table.sort(
            v1,
            function(a1, a2) -- Line: 5903
                local v1 = a1:GetAttribute("barOrder") or 0
                local v2 = a2:GetAttribute("barOrder") or 0

                if v1 ~= v2 then
                    return v1 < v2
                end

                return (a1:GetAttribute("barSeq") or 0) < (a2:GetAttribute("barSeq") or 0)
            end
        )

        for i2, i3 in ipairs(v1) do
            i3.LayoutOrder = i2 * 10
        end

        a1:SetAttribute("barSequenced", true)
    end

    local function syncDivider(a1) -- Line: 5916
        local ShellDivider = a1:FindFirstChild("ShellDivider")

        if not ShellDivider then
            return
        end

        local v1 = false

        for i, v in ipairs(a1:GetChildren()) do
            if v:IsA("GuiButton") and v.Visible and ShellDivider.LayoutOrder < v.LayoutOrder then
                v1 = true
                break
            end
        end

        if not v1 then
            if not ShellDivider:GetAttribute("hide") then
                ShellDivider:SetAttribute("barDividerHidden", true)
                ShellDivider:SetAttribute("hide", true)

                ShellDivider.Visible = false
            end

            return
        end

        if not ShellDivider:GetAttribute("barDividerHidden") then
            return
        end

        ShellDivider:SetAttribute("barDividerHidden", nil)
        ShellDivider:SetAttribute("hide", nil)

        ShellDivider.Visible = true
    end

    local function attachTile(a1, a2) -- Line: 5941; upvalues: u454 (val), u0 (val)
        local v1 = u454[a2]
        u454[a2] = nil
        a2.Parent = a1

        if v1 then
            a2.SizeConstraint = v1.constraint
            a2.AnchorPoint = v1.anchor
            a2.Position = v1.position
            a2.Size = v1.size
        end

        u0.roundTile(a2, false)
    end

    local function detachTile(a1, a2, a3) -- Line: 5954; upvalues: u454 (val), u0 (val)
        if a2.Parent ~= a1 then
            local v1 = u454[a2]
                or {
                    constraint = a2.SizeConstraint,
                    anchor = a2.AnchorPoint,
                    position = a2.Position,
                    size = a2.Size,
                }
            u454[a2] = v1
            a2.Parent = a1
        end

        local v2 = a3.size or 0.12
        a2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        a2.AnchorPoint = Vector2.new(a3.anchorX or 0.5, a3.anchorY or 0.5)
        a2.Position = UDim2.fromScale(a3.x or 0.5, a3.y or 0.5)
        a2.Size = UDim2.fromScale(v2, v2)

        u0.roundTile(a2, true)
    end

    local function applyBarLayoutTo(a1, a2)
        -- Line: 5972
        -- upvalues: u449 (ref), ReplicatedStorage (val), sequenceBar (val), syncDivider (val), detachTile (val)
        -- upvalues: u454 (val), u0 (val)
        local v1 = {}

        if not u449 then
            local MobileLayout = require(ReplicatedStorage.VehicleModuleScripts.MobileLayout)
            local success, err = pcall(MobileLayout.getLayout)

            if success then
                v1 = MobileLayout.detachedMap(err)
            end
        end

        if a1.Parent and a2.Parent then
            local v2, v3
            local v4 = {}

            for i, v in ipairs(a2:GetChildren()) do
                if v:IsA("GuiObject") then
                    table.insert(v4, v)
                end
            end

            if next(v1) == nil and #v4 == 0 then
                if a1:GetAttribute("barSequenced") then
                    sequenceBar(a1)
                    syncDivider(a1)
                end

                return
            end

            sequenceBar(a1)

            local v5 = {}
            local v6, v7 = a1, a2

            for i2, i3 in ipairs(v4) do
                v2 = v1[i3.Name]

                if not v2 or v5[i3.Name] then
                    v3 = u454[i3]
                    u454[i3] = nil
                    i3.Parent = v6

                    if v3 then
                        i3.SizeConstraint = v3.constraint
                        i3.AnchorPoint = v3.anchor
                        i3.Position = v3.position
                        i3.Size = v3.size
                    end

                    u0.roundTile(i3, false)
                else
                    v5[i3.Name] = true
                    detachTile(v7, i3, v2)
                end
            end

            for i4, j in ipairs(v6:GetChildren()) do
                v4 = j:IsA("GuiButton") and v1[j.Name]

                if v4 and not v5[j.Name] then
                    v5[j.Name] = true
                    detachTile(v7, j, v4)
                end
            end

            sequenceBar(v6)
            syncDivider(v6)
        end
    end

    function u0.applyBarLayout() -- Line: 6019; upvalues: u455 (ref), applyBarLayoutTo (val)
        local v1 = u455

        if v1 and v1.frameBox.Parent and v1.holder.Parent then
            applyBarLayoutTo(v1.frameBox, v1.holder)
        end
    end

    function u0.setBarDetachSuspended(a1) -- Line: 6026; upvalues: u449 (ref), u0 (val)
        u449 = a1 == true
        u0.applyBarLayout()
    end

    shared.applyBarLayout = u0.applyBarLayout
    shared.setBarDetachSuspended = u0.setBarDetachSuspended

    local function setupBarDetach(a1, a2)
        -- Line: 6034
        -- upvalues: u455 (ref), syncDivider (val), applyBarLayoutTo (val)
        local UserInputService = game:GetService("UserInputService")
        local TouchEnabled = UserInputService.TouchEnabled
            and (not UserInputService.MouseEnabled or game:GetService("RunService"):IsStudio())

        if not TouchEnabled then
            return
        end

        local Frame = Instance.new("Frame")
        Frame.Name = "Detached"
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0
        Frame.Size = UDim2.fromScale(1, 1)
        Frame.Visible = a2.Visible
        local UIPadding = Instance.new("UIPadding")
        UIPadding.PaddingTop = UDim.new(0, 10)
        UIPadding.PaddingBottom = UDim.new(0, 10)
        UIPadding.PaddingLeft = UDim.new(0, 10)
        UIPadding.PaddingRight = UDim.new(0, 10)
        UIPadding.Parent = Frame
        Frame.Parent = a1
        u455 = {frameBox = a2, holder = Frame}

        table.insert(
            shared.connTblShell,
            ((a2:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 6052; upvalues: Frame (val), a2 (val)
                Frame.Visible = a2.Visible
            end))
        )

        local u68 = setmetatable(
            {},
            {__mode = "k"}
        )

        local function watchVisible(a1) -- Line: 6056; upvalues: u68 (val), a2 (val), syncDivider (upval)
            if not u68[a1] and a1:IsA("GuiButton") then
                u68[a1] = true
                table.insert(
                    shared.connTblShell,
                    ((a1:GetPropertyChangedSignal("Visible")):Connect(function()
                        -- Line: 6061
                        -- upvalues: a1 (val), a2 (upval), syncDivider (upval)
                        if a1.Parent == a2 and a2:GetAttribute("barSequenced") then
                            syncDivider(a2)
                        end
                    end))
                )
            end
        end

        for i, v in ipairs(a2:GetChildren()) do
            watchVisible(v)
        end

        local u84 = false

        local function queue() -- Line: 6071; upvalues: u84 (ref), Frame (val), a2 (val), applyBarLayoutTo (upval)
            if u84 then
                return
            end

            u84 = true
            task.defer(function()
                -- Line: 6076
                -- upvalues: u84 (upval), Frame (upval), a2 (upval), applyBarLayoutTo (upval)
                u84 = false

                if Frame.Parent and a2.Parent then
                    applyBarLayoutTo(a2, Frame)
                end
            end)
        end

        table.insert(
            shared.connTblShell,
            (a2.ChildAdded:Connect(function(a1)
                -- Line: 6083
                -- upvalues: watchVisible (val), u84 (ref), Frame (val), a2 (val), applyBarLayoutTo (upval)
                if a1:IsA("GuiObject") then
                    watchVisible(a1)

                    if u84 then
                        return
                    end

                    u84 = true
                    task.defer(function()
                        -- Line: 6076
                        -- upvalues: u84 (upval), Frame (upval), a2 (upval), applyBarLayoutTo (upval)
                        u84 = false

                        if Frame.Parent and a2.Parent then
                            applyBarLayoutTo(a2, Frame)
                        end
                    end)
                end
            end))
        )

        if not u84 then
            u84 = true
            task.defer(function() -- Line: 6076; upvalues: u84 (ref), Frame (val), a2 (val), applyBarLayoutTo (upval)
                u84 = false

                if Frame.Parent and a2.Parent then
                    applyBarLayoutTo(a2, Frame)
                end
            end)
        end
    end

    local u478 = {DeployRadar = 1, Track = 2, CycleTarget = 3}
    local u479 = {"side", "bottom", "top"}
    local u483 = nil
    local u484 = nil
    local u485 = false
    local u486 = nil

    local function scopeLive(a1) -- Line: 6103; upvalues: LocalPlayer (val)
        local v1 = false

        if typeof(a1) == "Instance" then
            v1 = false

            if a1.Parent ~= nil then
                v1 = a1:IsDescendantOf(LocalPlayer.PlayerGui)
            end
        end

        return v1
    end

    local function expectsScope(a1) -- Line: 6107
        if typeof(a1) ~= "Instance" then
            return false
        end

        for i, v in ipairs(a1:GetDescendants()) do
            if v:IsA("BasePart")
                and v.Name == "Radar"
                and v:GetAttribute("Health")
                and v:GetAttribute("Search") == true then
                return true
            end
        end

        return false
    end

    local function scopeShown(a1) -- Line: 6119
        local Parent = a1

        while Parent do
            if Parent:IsA("LayerCollector") then
                break
            end

            if Parent:IsA("GuiObject") and not Parent.Visible then
                return false
            end

            Parent = Parent.Parent
        end

        return true
    end

    local function tileTab(a1) -- Line: 6130
        local key = a1:FindFirstChild("key")

        if key and key.Visible and not a1:GetAttribute("barRound") then
            return 0.38
        end

        return 0
    end

    local function radarPlace() -- Line: 6135; upvalues: u479 (val)
        return u479[tonumber(shared.RadarDockPlace) or 1] or "side"
    end

    local function scopeSpan(a1, a2) -- Line: 6139
        local radarFootprint = shared.radarFootprint

        if type(radarFootprint) == "function" then
            local success, err, v1 = pcall(radarFootprint, a1)

            if success and type(err) == "number" and type(v1) == "number" then
                return err, v1
            end
        end

        return a2.AbsolutePosition.Y, a2.AbsolutePosition.Y + a2.AbsoluteSize.Y
    end

    local function reserveRadar(a1, a2, a3) -- Line: 6150
        if a1.above == a2 and a1.below == a3 then
            return
        end

        a1.above = a2
        a1.below = a3

        if shared.repinRadar then
            task.defer(shared.repinRadar)
        end
    end

    __real_registers[7] = shared

    __real_registers[7].radarDockReserve = function() -- Line: 6160; upvalues: u484 (ref)
        local v1 = u484

        if v1 and v1.frame.Parent then
            return v1.above or 0, v1.below or 0
        end

        return 0, 0
    end

    local function placeRadarDock()
        -- Line: 6168
        -- upvalues: u484 (ref), u483 (ref), LocalPlayer (val), UserInputService (val), u478 (val), u479 (val)
        -- upvalues: scopeShown (val), scopeSpan (val)
        local v1 = u484

        if v1 and v1.frame.Parent and v1.frameBox.Parent then
            local frame = v1.frame
            local v2 = {}

            for i, v in ipairs(frame:GetChildren()) do
                if v:IsA("GuiObject") and v.Visible then
                    table.insert(v2, v)
                end
            end

            local v3 = u483

            if #v2 ~= 0 then
                local v4 = false

                if typeof(v3) == "Instance" then
                    v4 = false

                    if v3.Parent ~= nil then
                        v4 = v3:IsDescendantOf(LocalPlayer.PlayerGui)
                    end
                end

                if v4 then
                    local Attribute = LocalPlayer:GetAttribute("HideCommonFunctions")

                    if Attribute == nil then
                        Attribute = shared.HideCommonFunctions
                    end

                    v4 = false

                    if Attribute == true then
                        local UserInputService_2 = game:GetService("UserInputService")
                        local TouchEnabled = UserInputService_2.TouchEnabled
                            and (not UserInputService_2.MouseEnabled
                                or game:GetService("RunService"):IsStudio())

                        if TouchEnabled then
                            v4 = false
                        elseif not shared.isMobile then
                            local v5 = rawget(_G, "keybindSystem")

                            if not v5 or not v5.getCurrentPlatform then
                                v4 = UserInputService.PreferredInput
                                    == Enum.PreferredInput.KeyboardAndMouse
                            else
                                local success, err = pcall(v5.getCurrentPlatform, v5)
                                v4 = if not success then
                                    UserInputService.PreferredInput
                                        == Enum.PreferredInput.KeyboardAndMouse
                                else
                                    if not err then
                                        UserInputService.PreferredInput
                                            == Enum.PreferredInput.KeyboardAndMouse
                                    else
                                        err == "pc"
                            end
                        else
                            v4 = false
                        end
                    end

                    if not v4 then
                        local X, fromOffset_2, key, v6, v7, v8, v9, v10, v11, v12
                        table.sort(
                            v2,
                            function(a1, a2) -- Line: 6186; upvalues: u478 (upval)
                                return (u478[a1.Name] or 0) < (u478[a2.Name] or 0)
                            end
                        )

                        v4 = v3:FindFirstChild("Background") or v3
                        local AbsolutePosition = v4.AbsolutePosition
                        local AbsoluteSize = v4.AbsoluteSize
                        local Parent = frame.Parent
                        local AbsolutePosition_2 = Parent.AbsolutePosition
                        local AbsoluteSize_2 = Parent.AbsoluteSize
                        local v13 = 0

                        for i2, i3 in ipairs(v2) do
                            key = i3:FindFirstChild("key")
                            v13 = math.max(v13, if not key then 0 else if not key.Visible then 0 else if i3:GetAttribute("barRound") then 0 else 0.38)
                        end

                        local v14 = #v2
                        local v15 = math.max(v1.frameBox.AbsoluteSize.Y * 0.9, 1)
                        local v16 = u479[tonumber(shared.RadarDockPlace) or 1] or "side"
                        v15 = math.round((if v16 ~= "side" then math.floor(v15) else math.floor((math.max(math.min(v15, (AbsoluteSize.Y - (v14 - 1) * 6) / (v14 * (v13 + 1))), v15 * (if not v1.round then 0.5 else 0.8))))) * (v13 + 1))
                            + 6
                        local v17 = math.ceil(v14 / (if v16 ~= "side" then 1 else math.clamp(math.floor((AbsoluteSize.Y + 6) / v15), 1, v14)))
                        local v18 = math.ceil(v14 / v17)
                        v14 = v17 * v6 + (v17 - 1) * 6
                        v17 = v18 * v15 - 6
                        local PlayerGui_2 = LocalPlayer.PlayerGui
                        local v19 = PlayerGui_2:FindFirstChild("SafeAreaProbe")

                        if not v19 then
                            v19 = Instance.new("ScreenGui")
                            v19.Name = "SafeAreaProbe"
                            v19.ResetOnSpawn = false
                            v19.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
                            v19.Parent = PlayerGui_2
                        end

                        local Y_2 = AbsolutePosition_2.Y
                        local v20 = AbsolutePosition_2.X + AbsoluteSize_2.X
                        local v21 = AbsolutePosition_2.Y + AbsoluteSize_2.Y

                        if 0 < v19.AbsoluteSize.X then
                            Y_2 = v19.AbsolutePosition.Y
                            v20 = v19.AbsolutePosition.X + v19.AbsoluteSize.X
                            v21 = v19.AbsolutePosition.Y + v19.AbsoluteSize.Y
                        end

                        if v16 ~= "side" then
                            local v22, v23
                            v9, v22 = scopeSpan(v3, v4)
                            v19 = game:GetService("GuiService")
                            local v24 = math.max(0, v19.TopbarInset.Max.Y - (v19:GetGuiInset()).Y)
                            X = AbsolutePosition.X

                            if v16 ~= "top" then
                                v8 = v22 + 6
                                v23 = v17 + 6

                                if v1.above ~= 0 or v1.below ~= v23 then
                                    v1.above = 0
                                    v1.below = v23

                                    if shared.repinRadar then
                                        task.defer(shared.repinRadar)
                                    end
                                end
                            else
                                Y_2 = math.max(Y_2, v24 + 6)
                                v8 = v9 - 6 - v17
                                v23 = v24 + v17 + 12

                                if v1.above ~= v23 or v1.below ~= 0 then
                                    v1.above = v23
                                    v1.below = 0

                                    if shared.repinRadar then
                                        task.defer(shared.repinRadar)
                                    end
                                end
                            end

                            v8 = math.clamp(v8, Y_2, (math.max(Y_2, v21 - v17)))
                        else
                            X = AbsolutePosition.X + AbsoluteSize.X + 6

                            if scopeShown(v3) then
                                v9 = X + v14

                                if v20 - 10 < v9 then
                                    X = AbsolutePosition.X - 6 - v14
                                end
                            else
                                X = AbsolutePosition.X
                            end

                            v8 = math.clamp(AbsolutePosition.Y, Y_2, (math.max(Y_2, v21 - v17)))

                            if v1.above ~= 0 or v1.below ~= 0 then
                                v1.above = 0
                                v1.below = 0

                                if shared.repinRadar then
                                    task.defer(shared.repinRadar)
                                end
                            end
                        end

                        frame.Position = UDim2.fromOffset(math.round(X - AbsolutePosition_2.X), (math.round(v8 - AbsolutePosition_2.Y)))
                        frame.Size = UDim2.fromOffset(v14, v17)

                        for i4, j in ipairs(v2) do
                            v8 = (i4 - 1) // v18
                            v7 = (i4 - 1) % v18
                            fromOffset_2 = UDim2.fromOffset
                            v10 = v8 * (v6 + 6)
                            v11 = v7 * v15
                            v12 = v6 * v13
                            j.Position = fromOffset_2(v10, v11 + math.round(v12))
                            j.Size = UDim2.fromOffset(v6, v6)
                        end

                        frame.Visible = true

                        return
                    end
                end
            end

            frame.Visible = false

            if v1.above == 0 and v1.below == 0 then
                return
            end

            v1.above = 0
            v1.below = 0

            if shared.repinRadar then
                task.defer(shared.repinRadar)
            end
        end
    end

    local function queueRadarDock() -- Line: 6260; upvalues: u485 (ref), placeRadarDock (val)
        if u485 then
            return
        end

        u485 = true
        task.defer(function() -- Line: 6265; upvalues: u485 (upval), placeRadarDock (upval)
            u485 = false
            placeRadarDock()
        end)
    end

    local function watchRadar(a1, a2) -- Line: 6271; upvalues: queueRadarDock (val)
        for i, v in ipairs(a2) do
            table.insert(shared.connTblShell, ((a1:GetPropertyChangedSignal(v)):Connect(queueRadarDock)))
        end
    end

    local function dockTile(a1, a2) -- Line: 6277; upvalues: u454 (val), u0 (val), watchRadar (val)
        if a2.Parent == a1.frame then
            return
        end

        local v1 = u454[a2]
            or {
                constraint = a2.SizeConstraint,
                anchor = a2.AnchorPoint,
                position = a2.Position,
                size = a2.Size,
            }
        u454[a2] = v1
        a2.SizeConstraint = Enum.SizeConstraint.RelativeXY
        a2.AnchorPoint = Vector2.zero
        a2.Parent = a1.frame

        u0.roundTile(a2, a1.round)

        if not a1.watched[a2] then
            a1.watched[a2] = true
            watchRadar(
                a2,
                {"Visible"}
            )

            local key = a2:FindFirstChild("key")

            if key then
                watchRadar(
                    key,
                    {"Visible"}
                )
            end
        end
    end

    local function syncRadarDock()
        -- Line: 6301
        -- upvalues: u484 (ref), u483 (ref), LocalPlayer (val), u0 (val), u478 (val), dockTile (val), u454 (val)
        -- upvalues: u485 (ref), placeRadarDock (val)
        local v1 = u484

        if v1 and v1.frame.Parent and v1.frameBox.Parent then
            local v2 = u483
            local v3 = false

            if typeof(v2) == "Instance" then
                v3 = false

                if v2.Parent ~= nil then
                    v3 = v2:IsDescendantOf(LocalPlayer.PlayerGui)
                end
            end

            if v3 then
                for i, v in ipairs(u0.barTiles(v1.frameBox)) do
                    if u478[v.Name] and v:IsA("GuiObject") then
                        dockTile(v1, v)
                    end
                end
            elseif not (os.clock() < v1.grace) then
                local frameBox, v4

                for i2, i3 in ipairs(v1.frame:GetChildren()) do
                    if i3:IsA("GuiObject") then
                        frameBox = v1.frameBox
                        v4 = u454[i3]
                        u454[i3] = nil
                        i3.Parent = frameBox

                        if v4 then
                            i3.SizeConstraint = v4.constraint
                            i3.AnchorPoint = v4.anchor
                            i3.Position = v4.position
                            i3.Size = v4.size
                        end

                        u0.roundTile(i3, false)
                    end
                end
            else
                for i4, j in ipairs(u0.barTiles(v1.frameBox)) do
                    if u478[j.Name] and j:IsA("GuiObject") then
                        dockTile(v1, j)
                    end
                end
            end

            if u485 then
                return
            end

            u485 = true
            task.defer(function() -- Line: 6265; upvalues: u485 (upval), placeRadarDock (upval)
                u485 = false
                placeRadarDock()
            end)
        end
    end

    local function hookRadarScope(a1)
        -- Line: 6322
        -- upvalues: u483 (ref), LocalPlayer (val), watchRadar (val), syncRadarDock (val)
        local v1 = u483

        if a1.hooked ~= v1 then
            local v2 = false

            if typeof(v1) == "Instance" then
                v2 = false

                if v1.Parent ~= nil then
                    v2 = v1:IsDescendantOf(LocalPlayer.PlayerGui)
                end
            end

            if v2 then
                a1.hooked = v1
                watchRadar(
                    v1,
                    {"AbsolutePosition", "AbsoluteSize", "Visible"}
                )

                local Parent = v1.Parent

                if Parent and Parent:IsA("GuiObject") then
                    watchRadar(
                        Parent,
                        {"Visible"}
                    )
                end

                local Background = v1:FindFirstChild("Background")

                if Background then
                    watchRadar(
                        Background,
                        {"AbsolutePosition", "AbsoluteSize"}
                    )
                end

                table.insert(
                    shared.connTblShell,
                    (v1.AncestryChanged:Connect(function() -- Line: 6337; upvalues: syncRadarDock (upval)
                        task.defer(syncRadarDock)
                    end))
                )
            end
        end
    end

    local function radarDockFor(a1)
        -- Line: 6342
        -- upvalues: u484 (ref), expectsScope (val), u486 (ref), ViewportHud (val), watchRadar (val), LocalPlayer (val)
        -- upvalues: onCommonChange (val), queueRadarDock (val), hookRadarScope (val), syncRadarDock (val)
        local v1 = u484

        if v1 and v1.frameBox == a1 and v1.frame.Parent then
            return v1
        end

        local Parent = a1 and a1.Parent

        if Parent and expectsScope(u486) then
            local Frame = Instance.new("Frame")
            Frame.Name = "RadarDock"
            Frame.BackgroundTransparency = 1
            Frame.BorderSizePixel = 0
            Frame.ZIndex = -5
            Frame.Visible = false
            local UserInputService = game:GetService("UserInputService")
            local TouchEnabled = UserInputService.TouchEnabled
                and (not UserInputService.MouseEnabled or game:GetService("RunService"):IsStudio())

            if not TouchEnabled then
                Frame:AddTag("bar-plate")
            end

            Frame.Parent = Parent
            v1 = {
                frame = Frame,
                frameBox = a1,
                round = TouchEnabled,
                grace = os.clock() + 10,
                watched = setmetatable(
                    {},
                    {__mode = "k"}
                ),
            }
            u484 = v1

            ViewportHud.watchBlock(Frame)

            watchRadar(
                a1,
                {"AbsoluteSize"}
            )

            watchRadar(
                Parent,
                {"AbsoluteSize"}
            )

            local PlayerGui = LocalPlayer.PlayerGui
            local SafeAreaProbe = PlayerGui:FindFirstChild("SafeAreaProbe")

            if not SafeAreaProbe then
                SafeAreaProbe = Instance.new("ScreenGui")
                SafeAreaProbe.Name = "SafeAreaProbe"
                SafeAreaProbe.ResetOnSpawn = false
                SafeAreaProbe.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
                SafeAreaProbe.Parent = PlayerGui
            end

            watchRadar(
                SafeAreaProbe,
                {"AbsolutePosition", "AbsoluteSize"}
            )

            onCommonChange(queueRadarDock)
            hookRadarScope(v1)
            task.delay(10, syncRadarDock)

            return v1
        end

        return nil
    end

    local function dockRadarTile(a1, a2)
        -- Line: 6380
        -- upvalues: u478 (val), radarDockFor (val), u483 (ref), LocalPlayer (val), dockTile (val), u485 (ref)
        -- upvalues: placeRadarDock (val)
        if a2 and u478[a2.Name] then
            local v1 = radarDockFor(a1)

            if not v1 then
                return
            end

            local v2 = u483
            local v3 = false

            if typeof(v2) == "Instance" then
                v3 = false

                if v2.Parent ~= nil then
                    v3 = v2:IsDescendantOf(LocalPlayer.PlayerGui)
                end
            end

            if not v3 and not (os.clock() < v1.grace) then
                return
            end

            dockTile(v1, a2)

            if u485 then
                return
            end

            u485 = true
            task.defer(function() -- Line: 6265; upvalues: u485 (upval), placeRadarDock (upval)
                u485 = false
                placeRadarDock()
            end)
        end
    end

    __real_registers[8] = shared

    __real_registers[8].dockRadar = function(a1)
        -- Line: 6394
        -- upvalues: u483 (ref), u484 (ref), hookRadarScope (val), syncRadarDock (val)
        u483 = a1
        local v1 = u484

        if v1 and v1.frame.Parent then
            hookRadarScope(v1)
        end

        syncRadarDock()
    end

    shared.refreshRadarDock = queueRadarDock
    local u507 = {
        BarHide = true,
        FrameBox = true,
        FrameBoxShade = true,
        Detached = true,
        RadarDock = true,
    }
    local u513 = nil

    local function barHideAllowed() -- Line: 6411
        local UserInputService = game:GetService("UserInputService")
        local TouchEnabled = UserInputService.TouchEnabled
            and (not UserInputService.MouseEnabled or game:GetService("RunService"):IsStudio())
            or shared.isMobile == true

        return not TouchEnabled
    end

    local function barHideEase(a1) -- Line: 6415
        return (game:GetService("TweenService")):GetValue(a1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
    end

    local function barChevron(a1, a2) -- Line: 6419
        local Frame = Instance.new("Frame")
        Frame.Name = a2
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0
        Frame.ClipsDescendants = true
        Frame.ZIndex = 3
        local Frame_2 = Instance.new("Frame")
        Frame_2.Name = "mark"
        Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame_2.BackgroundTransparency = 1
        Frame_2.BorderSizePixel = 0
        Frame_2.Rotation = 45
        Frame_2.ZIndex = 3
        local UIStroke = Instance.new("UIStroke")
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        UIStroke.Color = Color3.new(1, 1, 1)
        UIStroke.Parent = Frame_2
        Frame_2.Parent = Frame
        Frame.Parent = a1

        return Frame
    end

    local function fitBarHide(a1) -- Line: 6443
        local fromOffset, mark, v1
        local CurrentCamera = workspace.CurrentCamera
        local v2 = math.round(0.018 * (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) + 11)
        local v3 = math.round(v2 * 0.22)
        local v4 = math.round(v2 * 0.26) * 2
        local v5 = math.round(v4 * 0.43)
        local v6 = v4 / 1.4142135623730951
        local v7 = math.max(2, (math.round(v2 * 0.07)))
        local X = 0

        if a1.key then
            a1.fit.Scale = v2 * 0.62 / 16
            a1.key.Position = UDim2.new(0, v3, 0.5, 0)

            if a1.key:GetAttribute("hide") ~= true then
                X = a1.key.AbsoluteSize.X
            end
        end

        local v8 = v3 + v4 + v3

        if X > 0.5 then
            v8 = v8 + ((math.ceil(X)) + math.round(v2 * 0.2))
        end

        a1.button.Size = UDim2.fromOffset(v8, v2)
        local v9 = math.floor((v2 - v5 - v4 / 2) / 2)

        for i, v in ipairs(a1.chevrons) do
            v.Size = UDim2.fromOffset(v4, v4 / 2)
            fromOffset = UDim2.fromOffset
            v1 = v8 - v3 - v4
            v.Position = fromOffset(v1, v9 + (i - 1) * v5)
            mark = v.mark
            mark.Size = UDim2.fromOffset(v6, v6)
            mark.Position = UDim2.fromScale(0.5, if not a1.up then 0 else 1)
            mark.UIStroke.Thickness = v7
        end

        a1.w = v8
        a1.h = v2
    end

    local function barHideRest(a1) -- Line: 6476; upvalues: u377 (ref), u507 (val)
        local gui = a1.gui
        local FrameBoxShade = gui:FindFirstChild("FrameBoxShade")

        if FrameBoxShade and FrameBoxShade.Visible then
            local Visible_2, Visible_3, v1, v2, v3
            local AbsolutePosition = gui.AbsolutePosition

            local function rect(a1) -- Line: 6483; upvalues: AbsolutePosition (val), u377 (upval)
                local AbsolutePosition_2 = a1.AbsolutePosition
                local AbsoluteSize = a1.AbsoluteSize

                if not (AbsoluteSize.X < 1) and not (AbsoluteSize.Y < 1) then
                    local v1 = AbsolutePosition_2.Y - AbsolutePosition.Y - u377
                    local v2 = {}
                    local v3 = AbsolutePosition_2.X - AbsolutePosition.X
                    local v4 = AbsolutePosition_2.X - AbsolutePosition.X + AbsoluteSize.X
                    v2[1] = v3
                    v2[2] = v1
                    v2[3] = v4
                    v2[4] = v1 + AbsoluteSize.Y

                    return v2
                end

                return nil
            end

            local v4 = rect(FrameBoxShade)

            if not v4 then
                return nil
            end

            local u241 = v4[2]
            local u231 = {}

            local function add(a1) -- Line: 6497; upvalues: rect (val), u231 (val), u241 (ref)
                local Visible = a1:IsA("GuiObject") and a1.Visible and rect(a1)

                if Visible then
                    table.insert(u231, Visible)

                    u241 = math.min(u241, Visible[2])
                end
            end

            local v5 = a1

            for i, v in ipairs(gui:GetChildren()) do
                if v:IsA("GuiObject") and v.Visible and not u507[v.Name] then
                    if v:HasTag("bar-plate") then
                        Visible_2 = v:IsA("GuiObject") and v.Visible and rect(v)

                        if Visible_2 then
                            table.insert(u231, Visible_2)

                            u241 = math.min(u241, Visible_2[2])
                        end
                    elseif not gui:FindFirstChild(v.Name .. "Shade") then
                        for i2, i3 in ipairs(v:GetChildren()) do
                            Visible_3 = i3:IsA("GuiObject") and i3.Visible and rect(i3)

                            if Visible_3 then
                                table.insert(u231, Visible_3)

                                u241 = math.min(u241, Visible_3[2])
                            end
                        end
                    end
                end
            end

            local w = v5.w
            local h = v5.h
            local v6 = math.round(v4[3] - w)
            local v7 = v4[2] - 6 - h
            local MGBarShade = gui:FindFirstChild("MGBarShade")
            local Visible = MGBarShade and MGBarShade.Visible and rect(MGBarShade)

            if Visible and Visible[4] <= v4[2] then
                v2 = Visible[4]

                if v4[2] - 12 <= v2 then
                    v7 = Visible[4] - h
                end
            end

            v2 = #u231

            for j = 0, v2 do
                v1 = false

                for i4, k in ipairs(u231) do
                    if k[1] < v6 + w + 6 then
                        v3 = k[3]

                        if v6 - 6 < v3 and k[2] < v7 + h + 6 then
                            v3 = k[4]

                            if v7 - 6 < v3 then
                                v7 = k[2] - 6 - h
                                v1 = true
                            end
                        end
                    end
                end

                if not v1 then
                    break
                end
            end

            return {
                x = v6,
                y = math.round(v7),
                low = math.round(v4[4] - h),
                dist = gui.AbsoluteSize.Y - u241 + 24,
            }
        end

        return nil
    end

    local function placeBarHide(a1) -- Line: 6538
        local rest = a1.rest
        a1.button.Visible = rest ~= nil

        if rest then
            a1.button.Position = UDim2.fromOffset(rest.x, (math.round(rest.y + (rest.low - rest.y) * ((game:GetService("TweenService")):GetValue(a1.t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))))
        end
    end

    local function applyBarHide(a1) -- Line: 6546; upvalues: u377 (ref)
        if 1 <= a1.t then
            u377 = 4096
        elseif a1.t <= 0 then
            u377 = 0
        elseif a1.rest then
            local t = a1.t
            u377 = math.round(((game:GetService("TweenService")):GetValue(t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)) * a1.rest.dist)
        else
            u377 = 0
        end

        a1.place()

        local rest_2 = a1.rest
        a1.button.Visible = rest_2 ~= nil

        if rest_2 then
            a1.button.Position = UDim2.fromOffset(rest_2.x, (math.round(rest_2.y + (rest_2.low - rest_2.y) * ((game:GetService("TweenService")):GetValue(a1.t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))))
        end
    end

    local function queueBarHide(a1) -- Line: 6558; upvalues: u513 (ref), fitBarHide (val), barHideRest (val)
        if not a1.queued and not a1.conn then
            a1.queued = true
            task.defer(function()
                -- Line: 6563
                -- upvalues: a1 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
                a1.queued = false

                if not a1.conn and u513 == a1 and a1.button.Parent then
                    fitBarHide(a1)

                    a1.rest = barHideRest(a1)
                    local v1 = a1
                    local rest = v1.rest
                    v1.button.Visible = rest ~= nil

                    if rest then
                        v1.button.Position = UDim2.fromOffset(rest.x, (math.round(rest.y + (rest.low - rest.y) * ((game:GetService("TweenService")):GetValue(v1.t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))))
                    end
                end
            end)
        end
    end

    local function setBarHidden(a1)
        -- Line: 6574
        -- upvalues: u513 (ref), fitBarHide (val), barHideRest (val), applyBarHide (val)
        local u1 = u513

        if u1 and u1.button.Parent then
            shared.BarHidden = a1
            u1.target = if not a1 then 0 else 1
            u1.up = a1

            fitBarHide(u1)

            if not u1.conn then
                u1.rest = barHideRest(u1)
            end

            if not u1.rest then
                u1.t = u1.target
                applyBarHide(u1)

                return
            end

            if u1.conn then
                return
            end

            u1.conn = (game:GetService("RunService")).RenderStepped:Connect(function(a1)
                -- Line: 6594
                -- upvalues: u513 (upval), u1 (val), applyBarHide (upval), fitBarHide (upval), barHideRest (upval)
                if u513 == u1 and u1.button.Parent then
                    local v1 = a1 / 0.25
                    local v2 = if not (u1.t < u1.target) then
                        math.max(u1.target, u1.t - v1)
                    else
                        math.min(u1.target, u1.t + v1)
                    u1.t = v2

                    applyBarHide(u1)

                    if u1.t == u1.target then
                        u1.conn:Disconnect()

                        u1.conn = nil
                        local u42 = u1

                        if not u42.queued then
                            if u42.conn then
                                return
                            end

                            u42.queued = true
                            task.defer(function()
                                -- Line: 6563
                                -- upvalues: u42 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
                                u42.queued = false

                                if not u42.conn and u513 == u42 and u42.button.Parent then
                                    fitBarHide(u42)

                                    u42.rest = barHideRest(u42)
                                    local v1 = u42
                                    local rest = v1.rest
                                    v1.button.Visible = rest ~= nil

                                    if rest then
                                        v1.button.Position = UDim2.fromOffset(rest.x, (math.round(rest.y + (rest.low - rest.y) * ((game:GetService("TweenService")):GetValue(v1.t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))))
                                    end
                                end
                            end)
                        end
                    end

                    return
                end

                u1.conn:Disconnect()

                u1.conn = nil
            end)
            table.insert(shared.connTblShell, u1.conn)
        end
    end

    local function barHideFor(a1, a2)
        -- Line: 6612
        -- upvalues: u513 (ref), playSelectSound (val), gui (val), UserInputService (val), fitBarHide (val)
        -- upvalues: barHideRest (val), barChevron (val), onCommonChange (val), setBarHidden (val)
        u513 = nil
        _G.hidebar = nil
        local UserInputService_2 = game:GetService("UserInputService")
        local TouchEnabled = UserInputService_2.TouchEnabled
            and (not UserInputService_2.MouseEnabled or game:GetService("RunService"):IsStudio())
            or shared.isMobile == true

        if TouchEnabled then
            return
        end

        local ImageButton = Instance.new("ImageButton")
        ImageButton.MouseButton1Down:Connect(playSelectSound)

        ImageButton.Name = "BarHide"
        ImageButton.BackgroundColor3 = Color3.new(0, 0, 0)
        ImageButton.BackgroundTransparency = 0.45
        ImageButton.BorderSizePixel = 0
        ImageButton.ImageTransparency = 1
        ImageButton.Visible = false
        ImageButton.ZIndex = 2

        ImageButton:AddTag("bar-plate")

        local v1 = shared.BarHidden == true
        local u56 = {gui = a1, button = ImageButton, place = a2}
        u56.t = if not v1 then 0 else 1
        u56.up = v1
        u56.target = u56.t

        if gui then
            v1 = gui.slot("hidebar")
            v1:AddTag("bar-keys")

            v1.AnchorPoint = Vector2.new(0, 0.5)
            local v2 = false

            if shared.BarKeyLabels == false then
                local UserInputService_3 = game:GetService("UserInputService")
                local TouchEnabled_2 = UserInputService_3.TouchEnabled
                    and (not UserInputService_3.MouseEnabled
                        or game:GetService("RunService"):IsStudio())

                if TouchEnabled_2 then
                    v2 = false
                elseif not shared.isMobile then
                    local v3 = rawget(_G, "keybindSystem")

                    if not v3 or not v3.getCurrentPlatform then
                        v2 = UserInputService.PreferredInput
                            == Enum.PreferredInput.KeyboardAndMouse
                    else
                        local success, err = pcall(v3.getCurrentPlatform, v3)
                        v2 = if not success then
                            UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                        else
                            if not err then
                                UserInputService.PreferredInput
                                    == Enum.PreferredInput.KeyboardAndMouse
                            else
                                err == "pc"
                    end
                else
                    v2 = false
                end
            end

            v1:SetAttribute("hide", v2 or nil)

            u56.fit = Instance.new("UIScale")
            u56.fit.Parent = v1
            v1.Parent = ImageButton
            u56.key = v1

            table.insert(
                shared.connTblShell,
                ((v1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 6639
                    -- upvalues: u56 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
                    local u0 = u56

                    if not u0.queued then
                        if u0.conn then
                            return
                        end

                        u0.queued = true
                        task.defer(function()
                            -- Line: 6563
                            -- upvalues: u0 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
                            u0.queued = false

                            if not u0.conn and u513 == u0 and u0.button.Parent then
                                fitBarHide(u0)

                                u0.rest = barHideRest(u0)
                                local v1 = u0
                                local rest = v1.rest
                                v1.button.Visible = rest ~= nil

                                if rest then
                                    v1.button.Position = UDim2.fromOffset(rest.x, (math.round(rest.y + (rest.low - rest.y) * ((game:GetService("TweenService")):GetValue(v1.t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))))
                                end
                            end
                        end)
                    end
                end))
            )
        end

        u56.chevrons = {barChevron(ImageButton, "chevron1"), (barChevron(ImageButton, "chevron2"))}
        fitBarHide(u56)

        ImageButton.Parent = a1
        u513 = u56

        local function hook(a1)
            -- Line: 6647
            -- upvalues: ImageButton (val), u56 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
            if a1 ~= ImageButton and a1:IsA("GuiObject") then
                for i, v in ipairs({"AbsolutePosition", "AbsoluteSize", "Visible"}) do
                    table.insert(
                        shared.connTblShell,
                        ((a1:GetPropertyChangedSignal(v)):Connect(function()
                            -- Line: 6652
                            -- upvalues: u56 (upval), u513 (upval), fitBarHide (upval), barHideRest (upval)
                            local u0 = u56

                            if not u0.queued then
                                if u0.conn then
                                    return
                                end

                                u0.queued = true
                                task.defer(function()
                                    -- Line: 6563
                                    -- upvalues: u0 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
                                    u0.queued = false

                                    if not u0.conn and u513 == u0 and u0.button.Parent then
                                        fitBarHide(u0)

                                        u0.rest = barHideRest(u0)
                                        local v1 = u0
                                        local rest = v1.rest
                                        v1.button.Visible = rest ~= nil

                                        if rest then
                                            v1.button.Position = UDim2.fromOffset(rest.x, (math.round(rest.y + (rest.low - rest.y) * ((game:GetService("TweenService")):GetValue(v1.t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))))
                                        end
                                    end
                                end)
                            end
                        end))
                    )
                end
            end
        end

        for i, v in ipairs(a1:GetChildren()) do
            hook(v)
        end

        table.insert(
            shared.connTblShell,
            (a1.ChildAdded:Connect(function(a1)
                -- Line: 6660
                -- upvalues: hook (val), u56 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
                hook(a1)

                local u4 = u56

                if not u4.queued then
                    if u4.conn then
                        return
                    end

                    u4.queued = true
                    task.defer(function()
                        -- Line: 6563
                        -- upvalues: u4 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
                        u4.queued = false

                        if not u4.conn and u513 == u4 and u4.button.Parent then
                            fitBarHide(u4)

                            u4.rest = barHideRest(u4)
                            local v1 = u4
                            local rest = v1.rest
                            v1.button.Visible = rest ~= nil

                            if rest then
                                v1.button.Position = UDim2.fromOffset(rest.x, (math.round(rest.y + (rest.low - rest.y) * ((game:GetService("TweenService")):GetValue(v1.t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))))
                            end
                        end
                    end)
                end
            end))
        )

        table.insert(
            shared.connTblShell,
            (a1.ChildRemoved:Connect(function()
                -- Line: 6664
                -- upvalues: u56 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
                local u0 = u56

                if not u0.queued then
                    if u0.conn then
                        return
                    end

                    u0.queued = true
                    task.defer(function()
                        -- Line: 6563
                        -- upvalues: u0 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
                        u0.queued = false

                        if not u0.conn and u513 == u0 and u0.button.Parent then
                            fitBarHide(u0)

                            u0.rest = barHideRest(u0)
                            local v1 = u0
                            local rest = v1.rest
                            v1.button.Visible = rest ~= nil

                            if rest then
                                v1.button.Position = UDim2.fromOffset(rest.x, (math.round(rest.y + (rest.low - rest.y) * ((game:GetService("TweenService")):GetValue(v1.t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))))
                            end
                        end
                    end)
                end
            end))
        )

        table.insert(
            shared.connTblShell,
            ((a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 6667
                -- upvalues: u56 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
                local u0 = u56

                if not u0.queued then
                    if u0.conn then
                        return
                    end

                    u0.queued = true
                    task.defer(function()
                        -- Line: 6563
                        -- upvalues: u0 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
                        u0.queued = false

                        if not u0.conn and u513 == u0 and u0.button.Parent then
                            fitBarHide(u0)

                            u0.rest = barHideRest(u0)
                            local v1 = u0
                            local rest = v1.rest
                            v1.button.Visible = rest ~= nil

                            if rest then
                                v1.button.Position = UDim2.fromOffset(rest.x, (math.round(rest.y + (rest.low - rest.y) * ((game:GetService("TweenService")):GetValue(v1.t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))))
                            end
                        end
                    end)
                end
            end))
        )

        onCommonChange(function()
            -- Line: 6670
            -- upvalues: u56 (val), UserInputService (upval), u513 (upval), fitBarHide (upval), barHideRest (upval)
            if u56.key then
                local key = u56.key
                local v1 = false

                if shared.BarKeyLabels == false then
                    local UserInputService_2 = game:GetService("UserInputService")
                    local TouchEnabled = UserInputService_2.TouchEnabled
                        and (not UserInputService_2.MouseEnabled
                            or game:GetService("RunService"):IsStudio())

                    if TouchEnabled then
                        v1 = false
                    elseif not shared.isMobile then
                        local v2 = rawget(_G, "keybindSystem")

                        if not v2 or not v2.getCurrentPlatform then
                            v1 = UserInputService.PreferredInput
                                == Enum.PreferredInput.KeyboardAndMouse
                        else
                            local success, err = pcall(v2.getCurrentPlatform, v2)
                            v1 = if not success then
                                UserInputService.PreferredInput
                                    == Enum.PreferredInput.KeyboardAndMouse
                            else
                                if not err then
                                    UserInputService.PreferredInput
                                        == Enum.PreferredInput.KeyboardAndMouse
                                else
                                    err == "pc"
                        end
                    else
                        v1 = false
                    end
                end

                key:SetAttribute("hide", v1 or nil)
            end

            local u62 = u56

            if not u62.queued then
                if u62.conn then
                    return
                end

                u62.queued = true
                task.defer(function()
                    -- Line: 6563
                    -- upvalues: u62 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
                    u62.queued = false

                    if not u62.conn and u513 == u62 and u62.button.Parent then
                        fitBarHide(u62)

                        u62.rest = barHideRest(u62)
                        local v1 = u62
                        local rest = v1.rest
                        v1.button.Visible = rest ~= nil

                        if rest then
                            v1.button.Position = UDim2.fromOffset(rest.x, (math.round(rest.y + (rest.low - rest.y) * ((game:GetService("TweenService")):GetValue(v1.t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))))
                        end
                    end
                end)
            end
        end)

        ImageButton.MouseButton1Click:Connect(function() -- Line: 6676; upvalues: setBarHidden (upval)
            setBarHidden(not shared.BarHidden)
        end)

        local __G_2 = _G

        function __G_2.hidebar()
            -- Line: 6679
            -- upvalues: u513 (upval), u56 (val), ImageButton (val), setBarHidden (upval)
            if u513 == u56 and ImageButton.Parent then
                setBarHidden(not shared.BarHidden)
            end
        end

        if not u56.queued then
            if u56.conn then
                return
            end

            u56.queued = true
            task.defer(function()
                -- Line: 6563
                -- upvalues: u56 (val), u513 (upval), fitBarHide (upval), barHideRest (upval)
                u56.queued = false

                if not u56.conn and u513 == u56 and u56.button.Parent then
                    fitBarHide(u56)

                    u56.rest = barHideRest(u56)
                    local v1 = u56
                    local rest = v1.rest
                    v1.button.Visible = rest ~= nil

                    if rest then
                        v1.button.Position = UDim2.fromOffset(rest.x, (math.round(rest.y + (rest.low - rest.y) * ((game:GetService("TweenService")):GetValue(v1.t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)))))
                    end
                end
            end)
        end
    end

    function u0.createBottomBar(a1)
        -- Line: 6687
        -- upvalues: u147 (val), purgeMobileActionButtons (val), ReplicatedStorage (val), u0 (val), keysHidden (ref)
        -- upvalues: u374 (ref), u379 (ref), u486 (ref), u484 (ref), u377 (ref), u376 (ref), u378 (ref), barSpan (val)
        -- upvalues: u381 (ref), refreshBarRows (val), BindableEvent (val), u485 (ref), placeRadarDock (val)
        -- upvalues: queueBarSpan (val), watchBarSpan (val), LocalPlayer (val), applyAutoFlex (ref), rowShade (val)
        -- upvalues: watchCommon (val), onCommonChange (val), syncKeys (val), setupBarDetach (val), barHideFor (val)
        -- upvalues: wireButton (val), squareButton (val), keyTab (val)
        local v1, v2, v3
        debug.profilebegin("createBottomBar")

        for i = #u147, 1, -1 do
            v2 = u147[i]

            if not v2.label or not v2.label.Parent then
                table.remove(u147, i)
            end
        end

        if shared.connTblShell then
            for i2, v in ipairs(shared.connTblShell) do
                if typeof(v) == "RBXScriptConnection" then
                    v:Disconnect()
                end
            end
        end

        shared.connTblShell = {}
        local ownNotif = game.Players.LocalPlayer.PlayerGui:FindFirstChild("ownNotif")

        if ownNotif then
            for i3, j in ipairs({"FireLabel", "RepairLabel", "UnRepairLabel", "OtherRepairLabel", "UnOtherRepairLabel"}) do
                v3 = ownNotif:FindFirstChild(j)

                if v3 then
                    v3:Destroy()
                end
            end
        end

        shared.onFire = false
        purgeMobileActionButtons(game.Players.LocalPlayer)

        local u99 = Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
        u99.Name = "SSG"
        u99.ScreenInsets = Enum.ScreenInsets.None
        local gui = ReplicatedStorage:FindFirstChild("gui")
            and ReplicatedStorage.gui:FindFirstChild("bar")
                and ReplicatedStorage.gui.bar:FindFirstChild("link")

        if gui then
            gui:Clone().Parent = u99
        end

        u99:AddTag("timetrialhide")
        u0.applyTimeTrialHide(u99)

        local u137 = Instance.new("Frame", u99)
        u137.AnchorPoint = Vector2.new(0.5, 1)
        u137.Position = UDim2.new(0.5, 0, 1, 0)
        u137.BorderSizePixel = 0
        u137.BackgroundTransparency = 1
        u137.Name = "FrameBox"

        u137:SetAttribute("keyTab", if not keysHidden() then 0.38 else 0)

        u374 = nil
        u379 = nil
        u486 = a1
        u484 = nil

        if shared.BarHidden ~= true then
            v1 = 0
        else
            local UserInputService = game:GetService("UserInputService")
            local TouchEnabled = UserInputService.TouchEnabled
                and (not UserInputService.MouseEnabled or game:GetService("RunService"):IsStudio())
                or shared.isMobile == true
            v1 = if TouchEnabled then 0 else 4096
        end

        u377 = v1

        local function sizeFrameBox()
            -- Line: 6746
            -- upvalues: u374 (upval), u376 (upval), u378 (upval), barSpan (upval), u99 (val), u137 (val), u377 (upval)
            local v1, v2, v3
            local v4 = tonumber(shared.BottomBarScale)
            v4 = 0.025 * (if v4 then math.clamp(v4, 0.5, 2) else 1)
            local v5 = 40 * v3

            if not u374 then
                v1 = v4
                v2 = v5
            else
                local CurrentCamera = workspace.CurrentCamera
                local v6 = v4 * (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) + v5

                if not (u374 < v6) then
                    v1 = v4
                    v2 = v5
                else
                    v1 = 0
                    v2 = u374
                end
            end

            v3, v4 = barSpan(u99)
            u137.Position = UDim2.new(0.5, v3, 1, u377)
            u137.Size = UDim2.new(0, v4, v1, v2)
        end

        sizeFrameBox()

        function u381() -- Line: 6753; upvalues: u137 (val), sizeFrameBox (val), refreshBarRows (upval), u99 (val)
            if not u137.Parent then
                return
            end

            sizeFrameBox()
            refreshBarRows(u99)
        end

        local _shared = shared

        function _shared.refreshBottomBar()
            -- Line: 6760
            -- upvalues: u137 (val), sizeFrameBox (val), refreshBarRows (upval), u99 (val), BindableEvent (upval)
            -- upvalues: u485 (upval), placeRadarDock (upval)
            if not u137.Parent then
                return
            end

            sizeFrameBox()
            refreshBarRows(u99)
            BindableEvent:Fire()

            if u485 then
                return
            end

            u485 = true
            task.defer(function() -- Line: 6265; upvalues: u485 (upval), placeRadarDock (upval)
                u485 = false
                placeRadarDock()
            end)
        end

        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            table.insert(shared.connTblShell, ((CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(queueBarSpan)))
        end

        watchBarSpan(
            u99,
            {"AbsolutePosition", "AbsoluteSize"}
        )

        local PlayerGui = LocalPlayer.PlayerGui
        local SafeAreaProbe = PlayerGui:FindFirstChild("SafeAreaProbe")

        if not SafeAreaProbe then
            SafeAreaProbe = Instance.new("ScreenGui")
            SafeAreaProbe.Name = "SafeAreaProbe"
            SafeAreaProbe.ResetOnSpawn = false
            SafeAreaProbe.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
            SafeAreaProbe.Parent = PlayerGui
        end

        v3 = {"AbsolutePosition", "AbsoluteSize"}
        watchBarSpan(SafeAreaProbe, v3)

        local GameGui = LocalPlayer.PlayerGui:FindFirstChild("GameGui")

        if GameGui and GameGui:IsA("LayerCollector") then
            watchBarSpan(
                GameGui,
                {"Enabled"}
            )

            local MapBG = GameGui:FindFirstChild("MapBG")

            if MapBG and MapBG:IsA("GuiObject") then
                watchBarSpan(
                    MapBG,
                    {"AbsolutePosition", "AbsoluteSize", "Visible"}
                )
            end
        end

        local v4 = Instance.new("UIListLayout", u137)
        v4.Padding = UDim.new(0.005, 0)
        v4.FillDirection = Enum.FillDirection.Horizontal
        v4.HorizontalAlignment = Enum.HorizontalAlignment.Center
        v4.SortOrder = Enum.SortOrder.LayoutOrder
        v4.VerticalAlignment = Enum.VerticalAlignment.Center

        applyAutoFlex(
            u137,
            v4,
            true,
            function(a1) -- Line: 6791; upvalues: u374 (upval), sizeFrameBox (val), refreshBarRows (upval), u99 (val)
                if a1 == u374 then
                    return
                end

                u374 = a1
                sizeFrameBox()
                refreshBarRows(u99)
            end
        )

        rowShade(u137, v4)
        watchCommon(u137)

        onCommonChange(function()
            -- Line: 6801
            -- upvalues: u137 (val), syncKeys (upval), keysHidden (upval), refreshBarRows (upval), u99 (val)
            if not u137.Parent then
                return
            end

            syncKeys()
            u137:SetAttribute("keyTab", if not keysHidden() then 0.38 else 0)
            refreshBarRows(u99)
        end)

        setupBarDetach(u99, u137)

        barHideFor(
            u99,
            function()
                -- Line: 6810
                -- upvalues: u137 (val), u376 (upval), u377 (upval), refreshBarRows (upval), u99 (val)
                if u137.Parent then
                    u137.Position = UDim2.new(0.5, u376, 1, u377)
                    refreshBarRows(u99)
                end
            end
        )

        u0.createEngineButton(u137, a1)

        local CrewRole = require(game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("CrewRole"))

        if CrewRole.role() then
            local function gate(a1) -- Line: 6820; upvalues: CrewRole (val)
                if a1:IsA("GuiObject") and CrewRole.barHidden(a1) then
                    a1.Visible = false
                end
            end

            table.insert(
                shared.connTblShell,
                (u137.ChildAdded:Connect(function(a1) -- Line: 6825; upvalues: gate (val)
                    task.defer(gate, a1)
                end))
            )

            for i4, k in ipairs(u137:GetChildren()) do
                if k:IsA("GuiObject") and CrewRole.barHidden(k) then
                    k.Visible = false
                end
            end

            v3 = require(game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("CrewHud")).attach(u137, a1, wireButton, squareButton)

            if v3 and v3.key then
                v3.key.Position = UDim2.new()
                keyTab(v3.key)
            end
        end

        debug.profileend()
    end

    function u0.createDroneGui(a1, a2)
        -- Line: 6840
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: Inputs (val)
        debug.profilebegin("createDroneGui")

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = "Drone"
        v2.BackgroundTransparency = 0.7
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = "rbxassetid://91145785189677"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("ImageLabel", v2)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://91145785189677"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("TextLabel", v2)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        bindKeyLabel(v1, "launchdrone")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v1)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "Drone"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = v2
        local u185 = Instance.new("TextLabel", v2)
        u185.Name = "Timer"
        u185.Size = UDim2.new(1, 0, 0.8, 0)
        u185.AnchorPoint = Vector2.new(0.5, 0.5)
        u185.Position = UDim2.new(0.5, 0, 0.5, 0)
        u185.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        u185.TextStrokeTransparency = 0.4
        u185.TextTransparency = 0.15
        u185.Visible = false
        u185.TextXAlignment = Enum.TextXAlignment.Center
        u185.TextYAlignment = Enum.TextYAlignment.Center
        u185.Text = ""
        u185.BackgroundTransparency = 1
        u185.TextColor3 = Color3.new(1, 1, 1)
        u185.TextScaled = true
        u185.BorderSizePixel = 0
        _G.dronetimer = u185
        v1 = Instance.new("UIPadding", u185)
        v1.PaddingTop = UDim.new(0.1, 0)
        v1.PaddingBottom = UDim.new(0.1, 0)
        v1.PaddingLeft = UDim.new(0.1, 0)
        v1.PaddingRight = UDim.new(0.1, 0)
        v1 = Instance.new("Frame", v2)
        v1.Name = "LoadingBar"
        v1.Size = UDim2.new(1, 0, 0, 0)
        v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v1.BackgroundTransparency = 0.5
        v1.BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1.AnchorPoint = Vector2.new(0, 1)
        v1.Position = UDim2.new(0, 0, 1, 0)
        v1.BorderSizePixel = 0
        local v4 = v2.MouseButton1Click:Connect(function()
            -- Line: 6960
            -- upvalues: Inputs (upval), a2 (val), u185 (val)
            Inputs.droneSignal(a2, u185)
        end)

        table.insert(shared.turretConns, v4)
        debug.profileend()
    end

    function u0.createHullAimGui(a1)
        -- Line: 6968
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        debug.profilebegin("createHullAimGui")

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = "HullAim"
        v2.BackgroundTransparency = 0.7
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = Color3.new(0, 0, 0)
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = "rbxassetid://9169581012"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", v2)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://9169581012"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        local v3 = Instance.new("ImageLabel", v1)
        v3.Name = "AimImg"
        v3.BackgroundTransparency = 1
        v3.Size = UDim2.new(2, 0, 2, 0)
        v3.Image = "rbxassetid://9208751916"
        v3.ImageColor3 = Color3.fromRGB(200, 200, 200)
        v3.ImageTransparency = 1
        v3.AnchorPoint = Vector2.new(0.5, 0.5)
        v3.Position = UDim2.new(0.5, 0, 0.5, 0)
        v3 = Instance.new("UIStroke", v2)
        v3.Thickness = 0
        v3.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v3 = Instance.new("TextLabel", v2)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        bindKeyLabel(v3, "hullaim")

        v3.AnchorPoint = Vector2.new(0, 1)
        v3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v3.RichText = true
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.BackgroundTransparency = 0.4
        v3.TextXAlignment = Enum.TextXAlignment.Left
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Size = UDim2.new(1, 0, 0.28, 0)
        v3.Name = "key"
        v3.ZIndex = 3
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "Hull Aim"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = v2

        debug.profileend()
    end

    function u0.createFCSGui(a1, a2)
        -- Line: 7062
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: Inputs (val), LocalPlayer (val)
        debug.profilebegin("createFCSGui")

        local _shared = shared
        _shared.FCS = not not a2
        local v1 = Instance.new("ImageButton", a1)

        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = "Sight"
        v2.BackgroundTransparency = if not shared.FCS then 0.7 else 0.5
        v2.BorderSizePixel = 0
        local Value = a2 and game.ReplicatedStorage:WaitForChild("THEME").Value
            or Color3.fromRGB(0, 0, 0)
        v2.BackgroundColor3 = Value
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = if not a2 then "rbxassetid://16948484959" else "rbxassetid://16948485119"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", v2)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = if not a2 then "rbxassetid://16948484959" else "rbxassetid://16948485119"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("TextLabel", v2)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        bindKeyLabel(v1, "fcs")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v1)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "Sight"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = v2
        v3 = v2.MouseButton1Click:Connect(function() -- Line: 7145; upvalues: Inputs (upval), LocalPlayer (upval)
            Inputs.toggleFCS(workspace.Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name))
        end)

        table.insert(shared.turretConns, v3)
        debug.profileend()
    end

    function u0.createThermalsGui(a1)
        -- Line: 7152
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: LocalPlayer (val), Inputs (val)
        debug.profilebegin("createThermalsGui")

        shared.Thermals = false
        local v1 = Instance.new("ImageButton", a1)

        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = "Thermals"
        v2.BackgroundTransparency = 0.7
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = "rbxassetid://16995148054"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", v2)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://16995148054"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("TextLabel", v2)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        bindKeyLabel(v1, "thermals")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v1)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "Thermals"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = v2
        v3 = v2.MouseButton1Click:Connect(function() -- Line: 7235; upvalues: LocalPlayer (upval), Inputs (upval)
            _G.thermals(true)

            local v1 = workspace.Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name)

            if v1 and v1:FindFirstChild("Turret") then
                Inputs.toggleThermals(v1)
            end
        end)

        table.insert(shared.turretConns, v3)
        debug.profileend()
    end

    function u0.createNightVisionGui(a1)
        -- Line: 7247
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: LocalPlayer (val), Inputs (val)
        debug.profilebegin("createNightVisionGui")

        shared.NightVision = false
        local v1 = Instance.new("ImageButton", a1)

        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = "NightVision"
        v2.BackgroundTransparency = 0.7
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = "rbxassetid://16995148054"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", v2)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://16995148054"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("TextLabel", v2)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        bindKeyLabel(v1, "nightvision")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v1)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "NVD"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = v2
        v3 = v2.MouseButton1Click:Connect(function() -- Line: 7330; upvalues: LocalPlayer (upval), Inputs (upval)
            _G.nightvision(true)

            local v1 = workspace.Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name)

            if v1 and v1:FindFirstChild("Turret") then
                Inputs.toggleNightVision(v1)
            end
        end)

        table.insert(shared.turretConns, v3)
        debug.profileend()
    end

    function u0.createDeployRadarGui(a1, a2)
        -- Line: 7341
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: dockRadarTile (val)
        debug.profilebegin("createDeployRadarGui")

        local Value = game.ReplicatedStorage:WaitForChild("THEME").Value
        local u12 = nil
        local u70 = nil

        for i, v in ipairs(a2:GetDescendants()) do
            if v:IsA("Folder") and v.Name == "Deploy" and v:GetAttribute("DeployRadar") ~= nil then
                u12 = v
                break
            end
        end

        if not u12 then
            for i2, i3 in ipairs(a2:GetDescendants()) do
                if i3:IsA("BasePart") and i3.Name == "Radar" then
                    if not i3:GetAttribute("Search") and not i3:GetAttribute("Track") then
                        continue
                    end

                    u70 = i3
                    break
                end
            end
        end

        if not u12 and not u70 then
            debug.profileend()
            return
        end

        local u85 = nil

        local function hasbatterypower() -- Line: 7370; upvalues: u85 (ref), a2 (val)
            if not u85 or u85.Parent == nil then
                u85 = a2:FindFirstChild("Battery", true)
            end

            local Attribute = u85 and u85:GetAttribute("Power")

            if Attribute and Attribute <= 0 then
                return false
            end

            return true
        end

        local function isOn() -- Line: 7383; upvalues: u12 (ref), u70 (ref)
            if u12 then
                return u12:GetAttribute("DeployRadar") ~= true
            end

            return u70:GetAttribute("RadarOn") ~= false
        end

        local v1 = Instance.new("ImageButton", a1)

        v1.MouseButton1Down:Connect(playSelectSound)

        local u112 = squareButton(v1)
        u112.SizeConstraint = Enum.SizeConstraint.RelativeYY
        u112.Size = UDim2.new(0.9, 0, 0.9, 0)
        u112.Name = "DeployRadar"
        u112.BackgroundTransparency = 0.7
        u112.BorderSizePixel = 0
        u112.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        u112.BorderColor3 = Value
        u112.Image = "rbxassetid://123255045799970"
        u112.ImageTransparency = 1
        u112.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", u112)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://123255045799970"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", u112)
        v1.Thickness = 0
        v1.Color = Value
        v1 = Instance.new("TextLabel", u112)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            u112.Selectable = false
        end

        bindKeyLabel(v1, "deployradar")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 2
        v2.Color = u38
        v2.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v2 = Instance.new("TextLabel", u112)
        v2.Size = UDim2.new(1, 0, 0.2, 0)
        v2.AnchorPoint = Vector2.new(1, 1)
        v2.Position = UDim2.new(1, 0, 1, 0)
        v2.TextXAlignment = Enum.TextXAlignment.Center
        v2.TextYAlignment = Enum.TextYAlignment.Center
        v2.Text = "Radar"
        v2.BackgroundTransparency = 1
        v2.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v2.TextColor3 = Color3.new(1, 1, 1)
        v2.BorderSizePixel = 0
        v2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v2.TextScaled = true
        v2.Name = "textshell"
        v2.Parent = u112

        local function refresh() -- Line: 7468; upvalues: u12 (ref), u70 (ref), u112 (val), Value (val)
            local v1
            u112.BackgroundColor3 = (if not u12 then
                u70:GetAttribute("RadarOn") ~= false
            else
                u12:GetAttribute("DeployRadar") ~= true)
                and Value
                or Color3.fromRGB(0, 0, 0)
            u112.BackgroundTransparency = if not v1 then 0.8 else 0.5
        end

        local v3 = (if not u12 then
            u70:GetAttribute("RadarOn") ~= false
        else
            u12:GetAttribute("DeployRadar") ~= true)
            and Value
            or Color3.fromRGB(0, 0, 0)
        u112.BackgroundColor3 = v3
        u112.BackgroundTransparency = if not v1 then 0.8 else 0.5
        local __G = _G

        function __G.deployradar(a1, a2_2) -- Line: 7476; upvalues: u85 (ref), a2 (val), u12 (ref), u70 (ref)
            local Attribute_2, DeployRadarToggle

            if _G.controllingdrone then
                return
            end

            if not u85 or u85.Parent == nil then
                u85 = a2:FindFirstChild("Battery", true)
            end

            local Attribute = u85 and u85:GetAttribute("Power")

            if (if not Attribute then true else not (Attribute <= 0)) and not a2_2 then
                if a2_2 then
                    return
                end

                if not (if not u12 then
                    u70:GetAttribute("RadarOn") ~= false
                else
                    u12:GetAttribute("DeployRadar") ~= true) then
                    if not u85 or u85.Parent == nil then
                        u85 = a2:FindFirstChild("Battery", true)
                    end

                    Attribute_2 = u85 and u85:GetAttribute("Power")

                    if not (if not Attribute_2 then true else not (Attribute_2 <= 0)) then
                        return
                    end
                end

                if a1 then
                    DeployRadarToggle = game.ReplicatedStorage:FindFirstChild("DeployRadarToggle")

                    if DeployRadarToggle then
                        DeployRadarToggle:FireServer()
                    end

                    return
                end

                if _G.keybindSystem and _G.keybindSystem:isActionActive("deployradar") then
                    DeployRadarToggle = game.ReplicatedStorage:FindFirstChild("DeployRadarToggle")

                    if DeployRadarToggle then
                        DeployRadarToggle:FireServer()
                    end

                    return
                end

                return
            end

            if if not u12 then
                u70:GetAttribute("RadarOn") ~= false
            else
                u12:GetAttribute("DeployRadar") ~= true then
                if not (if not u12 then
                    u70:GetAttribute("RadarOn") ~= false
                else
                    u12:GetAttribute("DeployRadar") ~= true) then
                    if not u85 or u85.Parent == nil then
                        u85 = a2:FindFirstChild("Battery", true)
                    end

                    Attribute_2 = u85 and u85:GetAttribute("Power")

                    if not (if not Attribute_2 then true else not (Attribute_2 <= 0)) then
                        return
                    end
                end

                if true then
                    DeployRadarToggle = game.ReplicatedStorage:FindFirstChild("DeployRadarToggle")

                    if DeployRadarToggle then
                        DeployRadarToggle:FireServer()
                    end

                    return
                end

                if _G.keybindSystem and _G.keybindSystem:isActionActive("deployradar") then
                    DeployRadarToggle = game.ReplicatedStorage:FindFirstChild("DeployRadarToggle")

                    if DeployRadarToggle then
                        DeployRadarToggle:FireServer()
                    end

                    return
                end

                return
            end

            if a2_2 then
                return
            end

            if not (if not u12 then
                u70:GetAttribute("RadarOn") ~= false
            else
                u12:GetAttribute("DeployRadar") ~= true) then
                if not u85 or u85.Parent == nil then
                    u85 = a2:FindFirstChild("Battery", true)
                end

                Attribute_2 = u85 and u85:GetAttribute("Power")

                if not (if not Attribute_2 then true else not (Attribute_2 <= 0)) then
                    return
                end
            end

            if a1 then
                DeployRadarToggle = game.ReplicatedStorage:FindFirstChild("DeployRadarToggle")

                if DeployRadarToggle then
                    DeployRadarToggle:FireServer()
                end

                return
            end

            if _G.keybindSystem and _G.keybindSystem:isActionActive("deployradar") then
                DeployRadarToggle = game.ReplicatedStorage:FindFirstChild("DeployRadarToggle")

                if DeployRadarToggle then
                    DeployRadarToggle:FireServer()
                end
            end
        end

        v3 = u112.MouseButton1Click:Connect(function() -- Line: 7496
            _G.deployradar(true)
        end)

        table.insert(shared.turretConns, v3)

        v3 = ((u12 or u70):GetAttributeChangedSignal(if not u12 then "RadarOn" else "DeployRadar")):Connect(refresh)
        table.insert(shared.turretConns, v3)
        dockRadarTile(a1, u112)
        debug.profileend()
    end

    function u0.createDeployThingGui(a1, a2)
        -- Line: 7509
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        debug.profilebegin("createDeployThingGui")

        local Value = game.ReplicatedStorage:WaitForChild("THEME").Value
        local u12 = nil

        for i, v in ipairs(a2:GetDescendants()) do
            if v:IsA("Folder") and v.Name == "Deploy" and v:GetAttribute("DeployThing") ~= nil then
                u12 = v
                break
            end
        end

        if not u12 then
            debug.profileend()
            return
        end

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local u53 = squareButton(v1)
        u53.SizeConstraint = Enum.SizeConstraint.RelativeYY
        u53.Size = UDim2.new(0.9, 0, 0.9, 0)
        u53.Name = "DeployThing"
        u53.BackgroundTransparency = 0.7
        u53.BorderSizePixel = 0
        u53.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        u53.BorderColor3 = Value
        u53.Image = "rbxassetid://84200895531837"
        u53.ImageTransparency = 1
        u53.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", u53)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://84200895531837"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", u53)
        v1.Thickness = 0
        v1.Color = Value
        v1 = Instance.new("TextLabel", u53)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            u53.Selectable = false
        end

        bindKeyLabel(v1, "deploything")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 2
        v2.Color = u38
        v2.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v2 = Instance.new("TextLabel", u53)
        v2.Size = UDim2.new(1, 0, 0.2, 0)
        v2.AnchorPoint = Vector2.new(1, 1)
        v2.Position = UDim2.new(1, 0, 1, 0)
        v2.TextXAlignment = Enum.TextXAlignment.Center
        v2.TextYAlignment = Enum.TextYAlignment.Center
        v2.Text = "Deploy"
        v2.BackgroundTransparency = 1
        v2.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v2.TextColor3 = Color3.new(1, 1, 1)
        v2.BorderSizePixel = 0
        v2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v2.TextScaled = true
        v2.Name = "textshell"
        v2.Parent = u53

        local function refresh() -- Line: 7604; upvalues: u12 (ref), u53 (val), Value (val)
            local v1
            u53.BackgroundColor3 = u12:GetAttribute("DeployThing") == true and Value
                or Color3.fromRGB(0, 0, 0)
            u53.BackgroundTransparency = if not v1 then 0.8 else 0.5
        end

        local v3 = u12:GetAttribute("DeployThing") == true and Value or Color3.fromRGB(0, 0, 0)
        u53.BackgroundColor3 = v3
        u53.BackgroundTransparency = if not v1 then 0.8 else 0.5

        function _G.deploything(a1) -- Line: 7611
            local DeployThingToggle

            if _G.controllingdrone then
                return
            end

            if a1 then
                DeployThingToggle = game.ReplicatedStorage:FindFirstChild("DeployThingToggle")

                if DeployThingToggle then
                    DeployThingToggle:FireServer()
                end

                return
            end

            if _G.keybindSystem and _G.keybindSystem:isActionActive("deploything") then
                DeployThingToggle = game.ReplicatedStorage:FindFirstChild("DeployThingToggle")

                if DeployThingToggle then
                    DeployThingToggle:FireServer()
                end
            end
        end

        v3 = u53.MouseButton1Click:Connect(function() -- Line: 7621
            _G.deploything(true)
        end)

        table.insert(shared.turretConns, v3)

        v3 = (u12:GetAttributeChangedSignal("DeployThing")):Connect(refresh)
        table.insert(shared.turretConns, v3)
        debug.profileend()
    end

    function u0.createSmokeGui(a1, a2, a3)
        -- Line: 7632
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        local v1, v2
        debug.profilebegin("createSmokeGui")

        local v3 = Instance.new("ImageButton", a1)
        v3.MouseButton1Down:Connect(playSelectSound)

        local v4 = squareButton(v3)
        v4.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v4.Size = UDim2.new(0.9, 0, 0.9, 0)
        v4.Name = "Smoke"
        v4.BackgroundTransparency = 0.7
        v4.BorderSizePixel = 0
        v4.BackgroundColor3 = Color3.new(0, 0, 0)
        v4.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v4.Image = "rbxassetid://9723595735"
        v4.ImageTransparency = 1
        v4.ClipsDescendants = false
        v3 = Instance.new("ImageLabel", v4)
        v3.ImageColor3 = Color3.new(1, 1, 1)
        v3.Image = "rbxassetid://9723595735"
        v3.Size = UDim2.new(0.8, 0, 0.8, 0)
        v3.AnchorPoint = Vector2.one * 0.5
        v3.Position = UDim2.new(0.5, 0, 0.45, 0)
        v3.BackgroundTransparency = 1
        v3.Name = "img"
        local v5 = Instance.new("ImageLabel", v3)
        v5.Name = "AimImg"
        v5.BackgroundTransparency = 1
        v5.Size = UDim2.new(2, 0, 2, 0)
        v5.Image = "rbxassetid://9208751916"
        v5.ImageColor3 = Color3.fromRGB(200, 200, 200)
        v5.ImageTransparency = 1
        v5.AnchorPoint = Vector2.new(0.5, 0.5)
        v5.Position = UDim2.new(0.5, 0, 0.5, 0)
        v5 = Instance.new("UIStroke", v4)
        v5.Thickness = 0
        v5.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v5 = Instance.new("TextLabel", v4)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v4.Selectable = false
        end

        bindKeyLabel(v5, "smoke")

        v5.AnchorPoint = Vector2.new(0, 1)
        v5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v5.RichText = true
        v5.TextStrokeTransparency = 1
        v3 = Instance.new("UIStroke", v5)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v5.TextColor3 = Color3.new(1, 1, 1)
        v5.BorderSizePixel = 0
        v5.BackgroundTransparency = 0.4
        v5.TextXAlignment = Enum.TextXAlignment.Left
        v5.TextYAlignment = Enum.TextYAlignment.Center
        v5.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v5.TextScaled = true
        v5.Size = UDim2.new(1, 0, 0.28, 0)
        v5.Name = "key"
        v5.ZIndex = 3
        v5 = Instance.new("TextLabel", v4)
        v5.Size = UDim2.new(1, 0, 0.2, 0)
        v5.AnchorPoint = Vector2.new(1, 1)
        v5.Position = UDim2.new(1, 0, 1, 0)
        v5.TextXAlignment = Enum.TextXAlignment.Center
        v5.TextYAlignment = Enum.TextYAlignment.Center
        v5.Text = "Smoke"
        v5.BackgroundTransparency = 1
        v5.TextStrokeTransparency = 1
        v3 = Instance.new("UIStroke", v5)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v5.TextColor3 = Color3.new(1, 1, 1)
        v5.BorderSizePixel = 0
        v5.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v5.TextScaled = true
        v5.Name = "textshell"
        v5.Parent = v4
        v5 = Instance.new("TextLabel", v4)
        v5.Size = UDim2.new(1, 0, 0.2, 0)
        v5.Name = "Qty"
        v5.AnchorPoint = Vector2.new(1, 0)
        v5.Position = UDim2.new(1, 0, 0.1, 0)
        v5.TextXAlignment = Enum.TextXAlignment.Right
        v5.TextYAlignment = Enum.TextYAlignment.Top
        v5.Text = " " .. a2 .. "/" .. a2 .. " "
        v5.RichText = true
        v5.BackgroundTransparency = 1
        v5.TextStrokeTransparency = 1
        v3 = Instance.new("UIStroke", v5)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v5.TextColor3 = Color3.new(1, 1, 1)
        v5.BorderSizePixel = 0
        v5.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v5.TextScaled = true
        v5 = Instance.new("Frame", v4)
        v5.Name = "LoadingBar"
        v5.Size = UDim2.new(1, 0, 0, 0)
        v5.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v5.BackgroundTransparency = 0.5
        v5.BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v5.AnchorPoint = Vector2.new(0, 1)
        v5.Position = UDim2.new(0, 0, 1, 0)
        v5.BorderSizePixel = 0
        v5 = Instance.new("Frame", v4)
        v5.Size = UDim2.new(0.15, 0, 1, -10)
        v5.Position = UDim2.new(0, 3, 0.5, 0)
        v5.AnchorPoint = Vector2.new(0, 0.5)
        v5.BackgroundTransparency = 1
        v3 = Instance.new("UIListLayout", v5)
        v3.FillDirection = Enum.FillDirection.Vertical
        v3.VerticalAlignment = Enum.VerticalAlignment.Bottom
        v3.Padding = UDim.new(0, 5)
        v3 = {}

        for k, v in pairs(a3) do
            for k2, i in pairs(v) do
                if i:GetAttribute("Countermeasure") then
                    table.insert(v3, k)
                    break
                end
            end
        end

        v4 = {}

        for k3, j in pairs(v3) do
            v1 = Instance.new("Frame", v5)
            v1.SizeConstraint = Enum.SizeConstraint.RelativeXX
            v1.Size = UDim2.new(0.75, 0, 0.75, 0)
            v1.BackgroundColor3 = Color3.fromRGB(90, 119, 189)
            v1.BackgroundTransparency = 0.1
            v1.BorderSizePixel = 0
            v2 = Instance.new("UICorner", v1)
            v2.CornerRadius = UDim.new(1, 0)

            v1:SetAttribute("group", (tostring(j)))
            table.insert(v4, v1)
        end

        debug.profileend()

        return v4
    end

    function u0.createFlareGui(a1, a2, a3)
        -- Line: 7802
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        debug.profilebegin("createFlareGui")

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = "Flare"
        v2.BackgroundTransparency = 0.7
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = Color3.new(0, 0, 0)
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = "rbxassetid://9723595735"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", v2)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://9723595735"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        local v3 = Instance.new("ImageLabel", v1)
        v3.Name = "AimImg"
        v3.BackgroundTransparency = 1
        v3.Size = UDim2.new(2, 0, 2, 0)
        v3.Image = "rbxassetid://9208751916"
        v3.ImageColor3 = Color3.fromRGB(200, 200, 200)
        v3.ImageTransparency = 1
        v3.AnchorPoint = Vector2.new(0.5, 0.5)
        v3.Position = UDim2.new(0.5, 0, 0.5, 0)
        v3 = Instance.new("UIStroke", v2)
        v3.Thickness = 0
        v3.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v3 = Instance.new("TextLabel", v2)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        bindKeyLabel(v3, "flare")

        v3.AnchorPoint = Vector2.new(0, 1)
        v3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v3.RichText = true
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.BackgroundTransparency = 0.4
        v3.TextXAlignment = Enum.TextXAlignment.Left
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Size = UDim2.new(1, 0, 0.28, 0)
        v3.Name = "key"
        v3.ZIndex = 3
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "Flare"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = v2
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.Name = "Qty"
        v3.AnchorPoint = Vector2.new(1, 0)
        v3.Position = UDim2.new(1, 0, 0.1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Right
        v3.TextYAlignment = Enum.TextYAlignment.Top
        v3.Text = " " .. a2 .. "/" .. a2
        v3.RichText = true
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3 = Instance.new("Frame", v2)
        v3.Name = "LoadingBar"
        v3.Size = UDim2.new(1, 0, 0, 0)
        v3.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v3.BackgroundTransparency = 0.5
        v3.BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v3.AnchorPoint = Vector2.new(0, 1)
        v3.Position = UDim2.new(0, 0, 1, 0)
        v3.BorderSizePixel = 0
        v3 = Instance.new("Frame", v2)
        v3.Size = UDim2.new(0.15, 0, 1, -10)
        v3.Position = UDim2.new(0, 3, 0.5, 0)
        v3.AnchorPoint = Vector2.new(0, 0.5)
        v3.BackgroundTransparency = 1
        v1 = Instance.new("UIListLayout", v3)
        v1.FillDirection = Enum.FillDirection.Vertical
        v1.VerticalAlignment = Enum.VerticalAlignment.Bottom
        v1.Padding = UDim.new(0, 5)

        debug.profileend()
    end

    function u0.createXRayGui(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 7942
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: Inputs (val)
        debug.profilebegin("createXRayGui")

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local u20 = squareButton(v1)
        u20.SizeConstraint = Enum.SizeConstraint.RelativeYY
        u20.Size = UDim2.new(0.9, 0, 0.9, 0)
        u20.Name = "XRay"
        u20.BackgroundTransparency = 0.7
        u20.BorderSizePixel = 0
        u20.BackgroundColor3 = Color3.new(0, 0, 0)
        u20.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        u20.Image = "rbxassetid://9440432300"
        u20.ImageTransparency = 1
        u20.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", u20)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://9440432300"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", u20)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("TextLabel", u20)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            u20.Selectable = false
        end

        bindKeyLabel(v1, "xray")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 2
        v2.Color = u38
        v2.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v2 = Instance.new("TextLabel", u20)
        v2.Size = UDim2.new(1, 0, 0.2, 0)
        v2.AnchorPoint = Vector2.new(1, 1)
        v2.Position = UDim2.new(1, 0, 1, 0)
        v2.TextXAlignment = Enum.TextXAlignment.Center
        v2.TextYAlignment = Enum.TextYAlignment.Center
        v2.Text = "X-Ray"
        v2.BackgroundTransparency = 1
        v2.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v2.TextColor3 = Color3.new(1, 1, 1)
        v2.BorderSizePixel = 0
        v2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v2.TextScaled = true
        v2.Name = "textshell"
        v2.Parent = u20
        v2 = u20.MouseButton1Down:Connect(function()
            -- Line: 8023
            -- upvalues: Inputs (upval), a2 (val), a3 (val), a4 (val), u20 (val)
            Inputs.xRayEnable(a2, a3, a4)

            ;(game:GetService("TweenService")):Create(
                u20,
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value}
            ):Play()

            ;(game:GetService("TweenService")):Create(
                u20,
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.5}
            ):Play()
        end)

        table.insert(a7 and shared.heliConns or shared.turretConns, v2)

        v2 = u20.MouseLeave:Connect(function()
            -- Line: 8030
            -- upvalues: Inputs (upval), a2 (val), a5 (val), a3 (val), a6 (val), a4 (val), u20 (val)
            Inputs.xRayDisable(a2, a5, a3, a6, a4)

            ;(game:GetService("TweenService")):Create(
                u20,
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
            ):Play()

            ;(game:GetService("TweenService")):Create(
                u20,
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.8}
            ):Play()
        end)
        table.insert(a7 and shared.heliConns or shared.turretConns, v2)

        v2 = u20.MouseButton1Up:Connect(function()
            -- Line: 8037
            -- upvalues: Inputs (upval), a2 (val), a5 (val), a3 (val), a6 (val), a4 (val), u20 (val)
            Inputs.xRayDisable(a2, a5, a3, a6, a4)

            ;(game:GetService("TweenService")):Create(
                u20,
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
            ):Play()

            ;(game:GetService("TweenService")):Create(
                u20,
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.8}
            ):Play()
        end)
        table.insert(a7 and shared.heliConns or shared.turretConns, v2)
        debug.profileend()
    end

    function u0.createHoverGui(a1)
        -- Line: 8046
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        debug.profilebegin("createHoverGui")

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local u14 = squareButton(v1)
        u14.SizeConstraint = Enum.SizeConstraint.RelativeYY
        u14.Size = UDim2.new(0.9, 0, 0.9, 0)
        u14.Name = "Hover"
        u14.BackgroundTransparency = 0.7
        u14.BorderSizePixel = 0
        u14.BackgroundColor3 = Color3.new(0, 0, 0)
        u14.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        u14.ImageTransparency = 1
        u14.ClipsDescendants = false

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            u14.Selectable = false
        end

        v1 = Instance.new("ImageLabel", u14)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://133079558235026"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", u14)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("TextLabel", u14)

        bindKeyLabel(v1, "helihover")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 2
        v2.Color = u38
        v2.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        local u136 = Instance.new("TextLabel", u14)
        u136.Size = UDim2.new(1, 0, 0.2, 0)
        u136.AnchorPoint = Vector2.new(1, 1)
        u136.Position = UDim2.new(1, 0, 1, 0)
        u136.TextXAlignment = Enum.TextXAlignment.Center
        u136.TextYAlignment = Enum.TextYAlignment.Center
        u136.Text = "HVR Mode"
        u136.BackgroundTransparency = 1
        u136.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", u136)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        u136.TextColor3 = Color3.new(1, 1, 1)
        u136.BorderSizePixel = 0
        u136.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        u136.TextScaled = true
        u136.Name = "textshell"
        local v3 = u14.MouseButton1Down:Connect(function() -- Line: 8124
            if shared.cycleHeliHover then
                shared.cycleHeliHover()
            end
        end)

        table.insert(shared.heliConns, v3)

        local u195 = game:GetService("TweenService")
        local u200 = TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
        local u201 = nil
        local u202 = nil
        u202 = ((game:GetService("RunService")).Heartbeat:Connect(function()
            -- Line: 8135
            -- upvalues: u14 (val), u202 (ref), u201 (ref), u136 (val), u195 (val), u200 (val)
            if not u14.Parent then
                u202:Disconnect()
                return
            end

            local v1 = shared.heliHoverMode or 0

            if v1 == u201 then
                return
            end

            u201 = v1
            u136.Text = if v1 ~= 2 then if v1 ~= 1 then "HVR Mode" else "Alt Hold" else "Auto HVR"

            if v1 == 0 then
                u195:Create(
                    u14,
                    u200,
                    {BackgroundTransparency = 0.7, BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                ):Play()
                return
            end

            u195:Create(
                u14,
                u200,
                {
                    BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value,
                    BackgroundTransparency = if v1 ~= 2 then 0.5 else 0.15,
                }
            ):Play()
        end))

        table.insert(shared.heliConns, u202)
        debug.profileend()
    end

    function u0.createLawGui(a1)
        -- Line: 8159
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), u38 (val), keyTab (val)
        debug.profilebegin("createLawGui")

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local u14 = squareButton(v1)
        u14.SizeConstraint = Enum.SizeConstraint.RelativeYY
        u14.Size = UDim2.new(0.9, 0, 0.9, 0)
        u14.Name = "FlightLaw"
        u14.BackgroundTransparency = 0.7
        u14.BorderSizePixel = 0
        u14.BackgroundColor3 = Color3.new(0, 0, 0)
        u14.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        u14.ImageTransparency = 1
        u14.ClipsDescendants = false

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            u14.Selectable = false
        end

        local u49 = Instance.new("TextLabel", u14)
        u49.Name = "img"
        u49.AnchorPoint = Vector2.one * 0.5
        u49.Position = UDim2.new(0.5, 0, 0.47, 0)
        u49.Size = UDim2.new(0.8, 0, 0.36, 0)
        u49.BackgroundTransparency = 1
        u49.Text = "FBW"
        u49.TextColor3 = Color3.new(1, 1, 1)
        u49.TextScaled = true
        u49.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
        u49.TextStrokeTransparency = 1
        local v2 = Instance.new("UIStroke", u49)
        v2.Thickness = 2
        v2.Color = u38
        v2.Transparency = 0.7
        v2 = Instance.new("UIStroke", u14)
        v2.Thickness = 0
        v2.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2 = Instance.new("TextLabel", u14)
        v2.Text = "M"

        task.defer(keyTab, v2)

        v2.AnchorPoint = Vector2.new(0, 1)
        v2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v2.RichText = true
        v2.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v2)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v2.TextColor3 = Color3.new(1, 1, 1)
        v2.BorderSizePixel = 0
        v2.BackgroundTransparency = 0.4
        v2.TextXAlignment = Enum.TextXAlignment.Left
        v2.TextYAlignment = Enum.TextYAlignment.Center
        v2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v2.TextScaled = true
        v2.Size = UDim2.new(1, 0, 0.28, 0)
        v2.Name = "key"
        v2.ZIndex = 3
        local u151 = Instance.new("TextLabel", u14)
        u151.Size = UDim2.new(1, 0, 0.2, 0)
        u151.AnchorPoint = Vector2.new(1, 1)
        u151.Position = UDim2.new(1, 0, 1, 0)
        u151.TextXAlignment = Enum.TextXAlignment.Center
        u151.TextYAlignment = Enum.TextYAlignment.Center
        u151.Text = "Law"
        u151.BackgroundTransparency = 1
        u151.TextStrokeTransparency = 1
        v2 = Instance.new("UIStroke", u151)
        v2.Thickness = 2
        v2.Color = u38
        v2.Transparency = 0.7
        u151.TextColor3 = Color3.new(1, 1, 1)
        u151.BorderSizePixel = 0
        u151.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        u151.TextScaled = true
        u151.Name = "textshell"
        local v4 = u14.MouseButton1Down:Connect(function() -- Line: 8249
            if shared.cyclePlaneLaw then
                shared.cyclePlaneLaw()
            end
        end)

        table.insert(shared.heliConns, v4)

        local u210 = game:GetService("TweenService")
        local u215 = TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
        local u216 = {[0] = "Manual", "Envelope", "Normal"}
        local u221 = nil
        local u222 = nil
        u222 = ((game:GetService("RunService")).Heartbeat:Connect(function()
            -- Line: 8261
            -- upvalues: u14 (val), u222 (ref), u221 (ref), u151 (val), u216 (val), u49 (val), u210 (val), u215 (val)
            if not u14.Parent then
                u222:Disconnect()
                return
            end

            local v1 = shared.planeLaw or 0

            if v1 == u221 then
                return
            end

            u221 = v1
            u151.Text = u216[v1] or "Law"
            u49.TextTransparency = if v1 ~= 0 then 0 else 0.5

            if v1 == 0 then
                u210:Create(
                    u14,
                    u215,
                    {BackgroundTransparency = 0.7, BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                ):Play()
                return
            end

            u210:Create(
                u14,
                u215,
                {
                    BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value,
                    BackgroundTransparency = if v1 ~= 2 then 0.5 else 0.15,
                }
            ):Play()
        end))

        table.insert(shared.heliConns, u222)
        debug.profileend()
    end

    function u0.createBinoGui(a1)
        -- Line: 8284
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: Inputs (val)
        debug.profilebegin("createBinoGui")

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = "Binos"
        v2.BackgroundTransparency = 0.7
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = Color3.new(0, 0, 0)
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = "rbxassetid://9452346323"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", v2)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://9452346323"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("TextLabel", v2)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        bindKeyLabel(v1, "binos")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v1)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "Binos"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = v2
        v3 = v2.MouseButton1Click:Connect(function() -- Line: 8365; upvalues: Inputs (upval)
            if _G.controllingdrone then
                shared.BToggle = false
                Inputs.toggleBinoFX()

                return
            end

            shared.BToggle = not shared.BToggle
            Inputs.toggleBinoFX()
        end)

        table.insert(shared.turretConns, v3)
        debug.profileend()
    end

    function u0.createTeamPing(a1)
        -- Line: 8379
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: Inputs (val)
        debug.profilebegin("createTeamPing")

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = "Ping"
        v2.BackgroundTransparency = 0.7
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = Color3.new(0, 0, 0)
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = "rbxassetid://15549670726"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", v2)
        v1.ImageColor3 = game.ReplicatedStorage.pingcolor.Value
        v1.Image = "rbxassetid://4400700924"
        v1.Rotation = 180
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("TextLabel", v2)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        bindKeyLabel(v1, "teamping")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v1)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "Ping"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = v2
        v3 = Instance.new("Frame", v2)
        v3.Name = "LoadingBar"
        v3.Size = UDim2.new(1, 0, 0, 0)
        v3.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v3.BackgroundTransparency = 0.5
        v3.BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v3.AnchorPoint = Vector2.new(0, 1)
        v3.Position = UDim2.new(0, 0, 1, 0)
        v3.BorderSizePixel = 0
        v3 = v2.MouseButton1Click:Connect(function() -- Line: 8471; upvalues: Inputs (upval)
            Inputs.teamping()
        end)
        local __G = _G

        function __G.teamping() -- Line: 8475; upvalues: Inputs (upval)
            Inputs.teamping()
        end

        table.insert(shared.turretConns, v3)
        debug.profileend()
    end

    function u0.createScoutingGui(a1)
        -- Line: 8483
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: Inputs (val)
        debug.profilebegin("createScoutingGui")

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = "Scout"
        v2.BackgroundTransparency = 0.7
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = Color3.new(0, 0, 0)
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = "rbxassetid://15549670726"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", v2)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://15549670726"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("TextLabel", v2)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        bindKeyLabel(v1, "scout")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v1)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "Scout"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = v2
        v3 = Instance.new("Frame", v2)
        v3.Name = "LoadingBar"
        v3.Size = UDim2.new(1, 0, 0, 0)
        v3.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v3.BackgroundTransparency = 0.5
        v3.BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v3.AnchorPoint = Vector2.new(0, 1)
        v3.Position = UDim2.new(0, 0, 1, 0)
        v3.BorderSizePixel = 0
        v3 = v2.MouseButton1Click:Connect(function() -- Line: 8574; upvalues: Inputs (upval)
            Inputs.scoutTarget()
        end)

        table.insert(shared.turretConns, v3)
        debug.profileend()
    end

    function u0.createTrackBtn(a1)
        -- Line: 8581
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: dockRadarTile (val)
        debug.profilebegin("createTrackBtn")

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = "Track"
        v2.BackgroundTransparency = 0.7
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = Color3.new(0, 0, 0)
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = "rbxassetid://11294546264"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", v2)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://11294546264"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("TextLabel", v2)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        bindKeyLabel(v1, "radarlock")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v1)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "Compute"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = v2
        v3 = Instance.new("Frame", v2)
        v3.Name = "LoadingBar"
        v3.Size = UDim2.new(1, 0, 0, 0)
        v3.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v3.BackgroundTransparency = 0.5
        v3.BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v3.AnchorPoint = Vector2.new(0, 1)
        v3.Position = UDim2.new(0, 0, 1, 0)
        v3.BorderSizePixel = 0

        dockRadarTile(a1, v2)
        debug.profileend()

        return v2
    end

    function u0.createCycleTargetBtn(a1)
        -- Line: 8678
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: dockRadarTile (val)
        debug.profilebegin("createCycleTargetBtn")

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = "CycleTarget"
        v2.BackgroundTransparency = 0.7
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = Color3.new(0, 0, 0)
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = "rbxassetid://99463777414534"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", v2)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://99463777414534"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("TextLabel", v2)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        bindKeyLabel(v1, "cycleradarlock")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v1)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "Cycle"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = v2
        v3 = v2.MouseButton1Click:Connect(function() -- Line: 8761
            if _G.cycleradarlock then
                _G.cycleradarlock()
            end
        end)

        table.insert(shared.turretConns, v3)
        dockRadarTile(a1, v2)
        debug.profileend()

        return v2
    end

    local function getNiceNumbers(a1, a2) -- Line: 8772
        local v1, v2
        debug.profilebegin("getNiceNumbers")

        local v3 = {0.1, 0.2, 0.25, 0.5, 1, 2, 2.5, 5, 10, 20, 25, 50, 100, 200}
        local v4 = 10 ^ math.floor((math.log10(a1)))
        local v5 = a1 / a2
        local v6 = a2
        local v7 = a1

        for i, v in ipairs(v3) do
            v1 = v * v4

            while v1 * v8 < v7 do
                v1 = v1 * 10
            end

            while v7 < v1 * 3 do
                v1 = v1 / 10
            end

            v2 = math.floor(v7 / v1)

            if v2 >= 3 and v2 <= v8 then
                v5 = v1
                v6 = v2
                break
            end
        end

        v4 = {}

        for i2 = 0, v6 do
            v3 = i2 * v5

            if v3 <= v7 then
                table.insert(v4, (math.floor(v3 * 100 + 0.5)) / 100)
            end
        end

        debug.profileend()

        return v4
    end

    local function updatePenetrationLabels(a1, a2) -- Line: 8813; upvalues: getNiceNumbers (val)
        local v1
        debug.profilebegin("updatePenetrationLabels")

        for i, v in ipairs(a2:GetChildren()) do
            if v:IsA("TextLabel") and v.Name == "PenetrationLabel" then
                v:Destroy()
            end
        end

        for i2, i3 in ipairs((getNiceNumbers(a1, 5))) do
            v1 = Instance.new("TextLabel", a2)
            v1.AnchorPoint = Vector2.new(0, 0.5)
            v1.Name = "PenetrationLabel"
            v1.Size = UDim2.new(0.3, 0, 0.15, 0)
            v1.Position = UDim2.new(-0.35, 0, 1 - i3 / a1, 0)
            v1.BackgroundTransparency = 1
            v1.TextStrokeTransparency = 0.8
            v1.TextColor3 = Color3.fromRGB(200, 200, 200)
            v1.TextXAlignment = Enum.TextXAlignment.Right
            v1.Text = i3 .. "mm"
            v1.TextScaled = true
            v1 = Instance.new("Frame", a2)
            v1.Name = "PenetrationLabel"
            v1.Size = UDim2.new(1, 0, 0, 1)
            v1.Position = UDim2.new(0, 0, 1 - i3 / a1, 0)
            v1.BorderSizePixel = 0
            v1.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
            v1.BackgroundTransparency = 0.5
        end

        debug.profileend()
    end

    function getPenAtDist(a1, a2, a3, a4) -- Line: 8848
        debug.profilebegin("getPenAtDist")

        local v1 = a1
        local v2 = 0

        while v2 < a2 * 3.57 do
            v2 = v2 + a4 * 3.57 * 0.016666666666666666
            v1 = v1 - v1 * v2 / (12000 * a3)
        end

        debug.profileend()

        return v1
    end

    local function createShellInfo(a1, a2) -- Line: 8861; upvalues: updatePenetrationLabels (val)
        local Value_16, Value_17, _getPenAtDist, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
        debug.profilebegin("createShellInfo")

        local function U(a1) -- Line: 8864
            return "<font color=\"rgb(120,120,120)\">" .. a1 .. "</font>"
        end

        local v14 = workspace.CurrentCamera.ViewportSize.Y / 6 + 50
        local v15 = v14 * 0.2
        local v16 = v14 * 0.02
        local u1082 = Instance.new("Frame", a1)
        u1082.SizeConstraint = Enum.SizeConstraint.RelativeXY
        u1082.Visible = false
        u1082.AutomaticSize = Enum.AutomaticSize.Y
        u1082.Size = UDim2.new(0, v14, 0, 0)
        u1082.AnchorPoint = Vector2.new(0.5, 1)
        u1082.Position = UDim2.new(0.5, 0, -0.5, 0)
        u1082.BackgroundTransparency = 0.3
        u1082.Name = "ShellInfo"
        u1082.BackgroundColor3 = Color3.new(0, 0, 0)
        local u1116 = Instance.new("UIScale", u1082)
        u1116.Scale = 0
        local v17 = Instance.new("UICorner", u1082)
        v17.CornerRadius = UDim.new(0, workspace.CurrentCamera.ViewportSize.Y / 120)
        v17 = Instance.new("UIListLayout", u1082)
        v17.FillDirection = Enum.FillDirection.Vertical
        v17.HorizontalAlignment = Enum.HorizontalAlignment.Center
        v17.Padding = UDim.new(0, v16)
        v17.SortOrder = Enum.SortOrder.LayoutOrder
        v17 = Instance.new("TextLabel", u1082)
        v17.BackgroundTransparency = 1
        v17.TextScaled = true
        v17.FontFace = Font.fromId(11702779517, Enum.FontWeight.ExtraBold)
        v17.Size = UDim2.new(1, 0, 0, v15)
        v17.TextColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v17.Text = a2:GetAttribute("ShellName")

        if a2:GetAttribute("Tandem") == true then
            v17.Text = v17.Text .. " (Tandem)"
            a1.Image = "rbxassetid://10691880319"
        end

        if a2:GetAttribute("AntiERA") == true then
            v17.Text = v17.Text .. " (Anti ERA)"
            a1.Image = "rbxassetid://17286365814"
        end

        if a2:GetAttribute("Kinetic") == true then
            v17.Text = v17.Text .. " (KE)"
            a1.Image = "rbxassetid://130418624202093"
        end

        if a2:GetAttribute("HEATFS") == true then
            a1.Image = "rbxassetid://10578040533"
        end

        if a2:GetAttribute("FuseRadius") then
            if a2:GetAttribute("TopAttack") ~= true then
                v17.Text = v17.Text .. " (PF)"
            else
                v17.Text = v17.Text .. " (OTA)"
            end
        end

        v17.LayoutOrder = 1
        v17 = Instance.new("Frame", u1082)
        v17.Size = UDim2.new(0.9, 0, 0, 1)
        v17.BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v17.LayoutOrder = 3
        v17 = Instance.new("Frame", u1082)
        v17.BackgroundTransparency = 1
        v17.Size = UDim2.new(0.9, 0, 0, v14 * 0.08)
        v17.LayoutOrder = 4
        v16 = Instance.new("TextLabel", v17)
        v16.BackgroundTransparency = 1
        v16.TextScaled = true
        v16.Font = Enum.Font.Gotham
        v16.Size = UDim2.new(1, 0, 1, 0)
        v16.TextColor3 = Color3.fromRGB(200, 200, 200)
        v16.RichText = true
        v16.Text = a2.Penetration.Value .. "<font color=\"rgb(120,120,120)\">mm</font>"
        v16.TextXAlignment = Enum.TextXAlignment.Right
        v16.Name = "val"
        local v18 = v16:Clone()
        v18.Parent = v17
        v18.TextXAlignment = Enum.TextXAlignment.Left
        v18.Text = "Penetration: "
        v18.Name = "name"
        local Parent = a2.Parent
            and a2.Parent.Parent and a2.Parent.Parent:FindFirstChild("GunCaliber")

        if Parent then
            v18 = v17:Clone()
            v18.Parent = u1082
            v18.LayoutOrder = 2
            local name = v18:FindFirstChild("name")
            name.Text = "Caliber: "
            local val = v18:FindFirstChild("val")
            val.Text = Parent.Value .. "<font color=\"rgb(120,120,120)\">mm</font>"
        end

        v16 = v17:Clone()
        v16.Parent = u1082
        v16.LayoutOrder = 5
        local name_2 = v16:FindFirstChild("name")
        name_2.Text = "Pen@30°: "
        v15 = v17:Clone()
        v15.Parent = u1082
        v15.LayoutOrder = 6
        local name_3 = v15:FindFirstChild("name")
        name_3.Text = "Pen@60°: "

        if a2.Name == "AP" or a2.Name == "APHE" or a2.Name == "APDS" then
            local val_8 = v16:FindFirstChild("val")
            val_8.Text = (math.floor(a2.Penetration.Value * (math.cos((math.asin((math.sin((math.rad(a2.RicochetAngle.Value)))) ^ -1 * 0.49999999999999994)))) + 0.5))
                .. "<font color=\"rgb(120,120,120)\">mm</font>"
            local val_9 = v15:FindFirstChild("val")
            val_9.Text = (math.floor(a2.Penetration.Value * (math.cos((math.asin((math.sin((math.rad(a2.RicochetAngle.Value)))) ^ -1 * 0.8660254037844386)))) + 0.5))
                .. "<font color=\"rgb(120,120,120)\">mm</font>"
        elseif a2.Name == "HEAT" or a2.Name == "ATGM" then
            local val_6 = v16:FindFirstChild("val")
            val_6.Text = (math.floor(a2.Penetration.Value * 0.8660254037844387 + 0.5))
                .. "<font color=\"rgb(120,120,120)\">mm</font>"
            local val_7 = v15:FindFirstChild("val")
            val_7.Text = (math.floor(a2.Penetration.Value * 0.5000000000000001 + 0.5))
                .. "<font color=\"rgb(120,120,120)\">mm</font>"
        elseif a2.Name == "HE" or a2.Name == "HESH" then
            local val_4 = v16:FindFirstChild("val")
            val_4.Text = a2.Penetration.Value .. "<font color=\"rgb(120,120,120)\">mm</font>"
            local val_5 = v15:FindFirstChild("val")
            val_5.Text = a2.Penetration.Value .. "<font color=\"rgb(120,120,120)\">mm</font>"
        elseif a2.Name ~= "APFSDS" then
            print("not supported shell type")
        else
            local val_2 = v16:FindFirstChild("val")
            val_2.Text = (math.floor(a2.Penetration.Value * (math.cos((math.asin(a2.Penetration.Value / a2.Penetration60.Value / 2 * 0.49999999999999994)))) + 0.5))
                .. "<font color=\"rgb(120,120,120)\">mm</font>"
            local val_3 = v15:FindFirstChild("val")
            val_3.Text = a2.Penetration60.Value .. "<font color=\"rgb(120,120,120)\">mm</font>"
        end

        if a2.Name == "ATGM" then
            v16 = v17:Clone()
            v16.Parent = u1082
            v16.LayoutOrder = 7
            local name_4 = v16:FindFirstChild("name")
            name_4.Text = "Range: "
            local val_10 = v16:FindFirstChild("val")
            val_10.Text = a2.MaxRange.Value .. "<font color=\"rgb(120,120,120)\">km</font>"
        end

        v15 = v17:Clone()
        v15.Parent = u1082
        v15.LayoutOrder = 8
        local val_11 = v15:FindFirstChild("val")
        val_11.Text = a2.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1)
            .. "<font color=\"rgb(120,120,120)\">m/s</font>"
        local name_5 = v15:FindFirstChild("name")
        name_5.Text = "Velocity: "
        v15 = v17:Clone()
        v15.Parent = u1082
        v15.LayoutOrder = 9
        local val_12 = v15:FindFirstChild("val")
        val_12.Text = a2.RicochetAngle.Value .. "<font color=\"rgb(120,120,120)\">°</font>"
        local name_6 = v15:FindFirstChild("name")
        name_6.Text = "Ricochet Angle: "

        if a2.Name == "HE" or a2.Name == "HESH" or a2.Name == "APHE" then
            v15 = v17:Clone()
            v15.Parent = u1082
            v15.LayoutOrder = 10
            local name_7 = v15:FindFirstChild("name")
            name_7.Text = "Explosive Mass: "

            if a2.Name ~= "APHE" then
                local val_17 = v15:FindFirstChild("val")
                val_17.Text = (string.format("%.2f", (tostring((a2.Parent.Parent.GunCaliber.Value / 40) ^ 3 * a2.ExplosiveMult.Value / 12))))
                    .. "<font color=\"rgb(120,120,120)\">kg</font>"

                if not (1
                    <= (a2.Parent.Parent.GunCaliber.Value / 40) ^ 3
                        * a2.ExplosiveMult.Value
                        / 12) then
                    local val_19 = v15:FindFirstChild("val")
                    val_19.Text = (math.floor((a2.Parent.Parent.GunCaliber.Value / 40) ^ 3 * a2.ExplosiveMult.Value / 0.012 + 0.5))
                        .. "<font color=\"rgb(120,120,120)\">g</font>"
                else
                    local val_18 = v15:FindFirstChild("val")
                    val_18.Text = (string.format("%.2f", (tostring((a2.Parent.Parent.GunCaliber.Value / 40) ^ 3 * a2.ExplosiveMult.Value / 12))))
                        .. "<font color=\"rgb(120,120,120)\">kg</font>"
                end
            else
                if not (1
                    <= (a2.Parent.Parent.GunCaliber.Value / 40) ^ 3
                        * a2.ExplosiveMult.Value
                        / 150) then
                    local val_14 = v15:FindFirstChild("val")
                    val_14.Text = (math.floor((a2.Parent.Parent.GunCaliber.Value / 40) ^ 3 * a2.ExplosiveMult.Value / 0.15 + 0.5))
                        .. "<font color=\"rgb(120,120,120)\">g</font>"
                else
                    local val_13 = v15:FindFirstChild("val")
                    val_13.Text = (string.format("%.2f", (tostring((a2.Parent.Parent.GunCaliber.Value / 40) ^ 3 * a2.ExplosiveMult.Value / 150))))
                        .. "<font color=\"rgb(120,120,120)\">kg</font>"
                end

                v13 = v17:Clone()
                v13.Parent = u1082
                v13.LayoutOrder = 11
                local val_15 = v13:FindFirstChild("val")
                val_15.Text = a2.FuseSensitivity.Value .. "<font color=\"rgb(120,120,120)\">mm</font>"
                local name_8 = v13:FindFirstChild("name")
                name_8.Text = "Fuse Sensitivity: "
                v13 = v17:Clone()
                v13.Parent = u1082
                v13.LayoutOrder = 12
                local val_16 = v13:FindFirstChild("val")
                val_16.Text = a2.FuseDelay.Value .. "<font color=\"rgb(120,120,120)\">m</font>"
                local name_9 = v13:FindFirstChild("name")
                name_9.Text = "Fuse Delay: "
            end
        end

        if a2:GetAttribute("FuseRadius") then
            v13 = v17:Clone()
            v13.Parent = u1082
            v13.LayoutOrder = 13
            local val_20 = v13:FindFirstChild("val")
            val_20.Text = (a2:GetAttribute("FuseRadius")) .. "<font color=\"rgb(120,120,120)\">m</font>"
            local name_10 = v13:FindFirstChild("name")
            name_10.Text = "Fuse Radius: "
        end

        if a2:GetAttribute("ArmDistance") then
            v13 = v17:Clone()
            v13.Parent = u1082
            v13.LayoutOrder = 14
            local val_21 = v13:FindFirstChild("val")
            val_21.Text = (a2:GetAttribute("ArmDistance")) .. "<font color=\"rgb(120,120,120)\">m</font>"
            local name_11 = v13:FindFirstChild("name")
            name_11.Text = "Arming Distance: "
        end

        local u1090 = nil

        if a2.Name == "AP" then
            u1090 = Instance.new("Frame", a1)
            u1090.Visible = false
            u1090.AnchorPoint = Vector2.new(0.5, 1)
            u1090.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            u1090.BackgroundTransparency = 0.3
            u1090.Size = UDim2.new(0, 0, 0, 0)
            u1090.Position = UDim2.new(0.5, 0, -0.5, -(workspace.CurrentCamera.ViewportSize.Y / 5 + 50))
            v17 = Instance.new("UICorner", u1090)
            v17.CornerRadius = UDim.new(0, workspace.CurrentCamera.ViewportSize.Y / 120)
            v17 = Instance.new("Frame", u1090)
            v17.AnchorPoint = Vector2.new(0.5, 0.5)
            v17.Position = UDim2.new(0.5, 0, 0.5, 0)
            v17.Size = UDim2.new(0.95, 0, 0.9, 0)
            v17.BackgroundTransparency = 1

            updatePenetrationLabels(a2.Penetration.Value, v17)

            Value_16 = a2.Parent.Parent.GunCaliber.Value
            Value_17 = a2.Penetration.Value
            v4 = 0
            v5 = Instance.new("Path2D", v17)
            v5.ZIndex = 5
            v5.Thickness = 2
            v5.Color3 = game.ReplicatedStorage:WaitForChild("THEME").Value

            for i = 0, 2000, 250 do
                v4 = v4 + 1
                v7 = Instance.new("Frame", v17)
                v7.Size = UDim2.new(0, 1, 1, 0)
                v7.Position = UDim2.new(i / 2000, 0, 0, 0)
                v7.BorderSizePixel = 0
                v7.BackgroundColor3 = Color3.fromRGB(100, 100, 100)

                if v4 % 4 == 1 then
                    v8 = Instance.new("TextLabel", v17)
                    v7.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
                    v8.AnchorPoint = Vector2.new(0.5, 0)
                    v8.Size = UDim2.new(0.3, 0, 0.15, 0)
                    v8.Position = UDim2.new(i / 2000, 0, 1.1, 0)
                    v8.BackgroundTransparency = 1
                    v8.TextStrokeTransparency = 0.8
                    v8.TextColor3 = Color3.fromRGB(200, 200, 200)
                    v8.TextXAlignment = Enum.TextXAlignment.Center
                    v8.Rotation = 0
                    v8.RichText = true
                    v8.Text = i .. "<font color=\"rgb(120,120,120)\">m</font>"
                    v8.TextScaled = true
                end
            end

            v4 = {}

            for j = 0, 2000, 250 do
                v17 = j / 2000
                _getPenAtDist = getPenAtDist
                v12 = v19.ShellSpeed.Value * ((workspace:GetAttribute("shellspeedmult")) or 1)

                table.insert(
                    v4,
                    {
                        x = v17,
                        y = 1 - (_getPenAtDist(Value_17, j, Value_16, v12)) / Value_17,
                    }
                )
            end

            v6 = #v4

            for k = 1, v6 do
                v3 = v4[k]
                v2 = UDim2.new(0, 0, 0, 0)
                v7 = UDim2.new(0, 0, 0, 0)

                if k > 1 and k < #v4 then
                    v8 = v4[k - 1]
                    v9 = v4[k + 1]
                    v10 = (v9.x - v8.x) * 0.25
                    v11 = (v9.y - v8.y) * 0.25
                    v2 = UDim2.new(-v10, 0, -v11, 0)
                    v7 = UDim2.new(v10, 0, v11, 0)
                end

                v8 = Path2DControlPoint.new(UDim2.new(v3.x, 0, v3.y, 0), v2, v7)
                v5:InsertControlPoint(k, v8)
            end
        elseif a2.Name == "APHE" then
            u1090 = Instance.new("Frame", a1)
            u1090.Visible = false
            u1090.AnchorPoint = Vector2.new(0.5, 1)
            u1090.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            u1090.BackgroundTransparency = 0.3
            u1090.Size = UDim2.new(0, 0, 0, 0)
            u1090.Position = UDim2.new(0.5, 0, -0.5, -(workspace.CurrentCamera.ViewportSize.Y / 5 + 50))
            v17 = Instance.new("UICorner", u1090)
            v17.CornerRadius = UDim.new(0, workspace.CurrentCamera.ViewportSize.Y / 120)
            v17 = Instance.new("Frame", u1090)
            v17.AnchorPoint = Vector2.new(0.5, 0.5)
            v17.Position = UDim2.new(0.5, 0, 0.5, 0)
            v17.Size = UDim2.new(0.95, 0, 0.9, 0)
            v17.BackgroundTransparency = 1

            updatePenetrationLabels(a2.Penetration.Value, v17)

            Value_16 = a2.Parent.Parent.GunCaliber.Value
            Value_17 = a2.Penetration.Value
            v4 = 0
            v5 = Instance.new("Path2D", v17)
            v5.ZIndex = 5
            v5.Thickness = 2
            v5.Color3 = game.ReplicatedStorage:WaitForChild("THEME").Value

            for n = 0, 2000, 250 do
                v4 = v4 + 1
                v7 = Instance.new("Frame", v17)
                v7.Size = UDim2.new(0, 1, 1, 0)
                v7.Position = UDim2.new(n / 2000, 0, 0, 0)
                v7.BorderSizePixel = 0
                v7.BackgroundColor3 = Color3.fromRGB(100, 100, 100)

                if v4 % 4 == 1 then
                    v8 = Instance.new("TextLabel", v17)
                    v7.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
                    v8.AnchorPoint = Vector2.new(0.5, 0)
                    v8.Size = UDim2.new(0.3, 0, 0.15, 0)
                    v8.Position = UDim2.new(n / 2000, 0, 1.1, 0)
                    v8.BackgroundTransparency = 1
                    v8.TextStrokeTransparency = 0.8
                    v8.TextColor3 = Color3.fromRGB(200, 200, 200)
                    v8.TextXAlignment = Enum.TextXAlignment.Center
                    v8.Rotation = 0
                    v8.RichText = true
                    v8.Text = n .. "<font color=\"rgb(120,120,120)\">m</font>"
                    v8.TextScaled = true
                end
            end

            v4 = {}

            for m = 0, 2000, 250 do
                v17 = m / 2000
                _getPenAtDist = getPenAtDist
                v12 = v19.ShellSpeed.Value * ((workspace:GetAttribute("shellspeedmult")) or 1)

                table.insert(
                    v4,
                    {
                        x = v17,
                        y = 1 - (_getPenAtDist(Value_17, m, Value_16, v12)) / Value_17,
                    }
                )
            end

            v6 = #v4

            for i5 = 1, v6 do
                v3 = v4[i5]
                v2 = UDim2.new(0, 0, 0, 0)
                v7 = UDim2.new(0, 0, 0, 0)

                if i5 > 1 and i5 < #v4 then
                    v8 = v4[i5 - 1]
                    v9 = v4[i5 + 1]
                    v10 = (v9.x - v8.x) * 0.25
                    v11 = (v9.y - v8.y) * 0.25
                    v2 = UDim2.new(-v10, 0, -v11, 0)
                    v7 = UDim2.new(v10, 0, v11, 0)
                end

                v8 = Path2DControlPoint.new(UDim2.new(v3.x, 0, v3.y, 0), v2, v7)
                v5:InsertControlPoint(i5, v8)
            end
        elseif a2.Name == "APFSDS" then
            u1090 = Instance.new("Frame", a1)
            u1090.Visible = false
            u1090.AnchorPoint = Vector2.new(0.5, 1)
            u1090.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            u1090.BackgroundTransparency = 0.3
            u1090.Size = UDim2.new(0, 0, 0, 0)
            u1090.Position = UDim2.new(0.5, 0, -0.5, -(workspace.CurrentCamera.ViewportSize.Y / 5 + 50))
            v17 = Instance.new("UICorner", u1090)
            v17.CornerRadius = UDim.new(0, workspace.CurrentCamera.ViewportSize.Y / 120)
            v17 = Instance.new("Frame", u1090)
            v17.AnchorPoint = Vector2.new(0.5, 0.5)
            v17.Position = UDim2.new(0.5, 0, 0.5, 0)
            v17.Size = UDim2.new(0.95, 0, 0.9, 0)
            v17.BackgroundTransparency = 1

            updatePenetrationLabels(a2.Penetration.Value, v17)

            Value_16 = a2.Parent.Parent.GunCaliber.Value
            Value_17 = a2.Penetration.Value
            v4 = 0
            v5 = Instance.new("Path2D", v17)
            v5.ZIndex = 5
            v5.Thickness = 2
            v5.Color3 = game.ReplicatedStorage:WaitForChild("THEME").Value

            for i6 = 0, 2000, 250 do
                v4 = v4 + 1
                v7 = Instance.new("Frame", v17)
                v7.Size = UDim2.new(0, 1, 1, 0)
                v7.Position = UDim2.new(i6 / 2000, 0, 0, 0)
                v7.BorderSizePixel = 0
                v7.BackgroundColor3 = Color3.fromRGB(100, 100, 100)

                if v4 % 4 == 1 then
                    v8 = Instance.new("TextLabel", v17)
                    v7.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
                    v8.AnchorPoint = Vector2.new(0.5, 0)
                    v8.Size = UDim2.new(0.3, 0, 0.15, 0)
                    v8.Position = UDim2.new(i6 / 2000, 0, 1.1, 0)
                    v8.BackgroundTransparency = 1
                    v8.TextStrokeTransparency = 0.8
                    v8.TextColor3 = Color3.fromRGB(200, 200, 200)
                    v8.TextXAlignment = Enum.TextXAlignment.Center
                    v8.Rotation = 0
                    v8.RichText = true
                    v8.Text = i6 .. "<font color=\"rgb(120,120,120)\">m</font>"
                    v8.TextScaled = true
                end
            end

            v4 = {}

            for i7 = 0, 2000, 250 do
                v17 = i7 / 2000
                _getPenAtDist = getPenAtDist
                v12 = v19.ShellSpeed.Value * ((workspace:GetAttribute("shellspeedmult")) or 1)

                table.insert(
                    v4,
                    {
                        x = v17,
                        y = 1 - (_getPenAtDist(Value_17, i7, Value_16, v12)) / Value_17,
                    }
                )
            end

            v6 = #v4

            for i8 = 1, v6 do
                v3 = v4[i8]
                v2 = UDim2.new(0, 0, 0, 0)
                v7 = UDim2.new(0, 0, 0, 0)

                if i8 > 1 and i8 < #v4 then
                    v8 = v4[i8 - 1]
                    v9 = v4[i8 + 1]
                    v10 = (v9.x - v8.x) * 0.25
                    v11 = (v9.y - v8.y) * 0.25
                    v2 = UDim2.new(-v10, 0, -v11, 0)
                    v7 = UDim2.new(v10, 0, v11, 0)
                end

                v8 = Path2DControlPoint.new(UDim2.new(v3.x, 0, v3.y, 0), v2, v7)
                v5:InsertControlPoint(i8, v8)
            end
        elseif a2.Name ~= "APDS" then
            v1 = a1
        else
            u1090 = Instance.new("Frame", a1)
            u1090.Visible = false
            u1090.AnchorPoint = Vector2.new(0.5, 1)
            u1090.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            u1090.BackgroundTransparency = 0.3
            u1090.Size = UDim2.new(0, 0, 0, 0)
            u1090.Position = UDim2.new(0.5, 0, -0.5, -(workspace.CurrentCamera.ViewportSize.Y / 5 + 50))
            v17 = Instance.new("UICorner", u1090)
            v17.CornerRadius = UDim.new(0, workspace.CurrentCamera.ViewportSize.Y / 120)
            v17 = Instance.new("Frame", u1090)
            v17.AnchorPoint = Vector2.new(0.5, 0.5)
            v17.Position = UDim2.new(0.5, 0, 0.5, 0)
            v17.Size = UDim2.new(0.95, 0, 0.9, 0)
            v17.BackgroundTransparency = 1

            updatePenetrationLabels(a2.Penetration.Value, v17)

            Value_16 = a2.Parent.Parent.GunCaliber.Value
            Value_17 = a2.Penetration.Value
            v4 = 0
            v5 = Instance.new("Path2D", v17)
            v5.ZIndex = 5
            v5.Thickness = 2
            v5.Color3 = game.ReplicatedStorage:WaitForChild("THEME").Value

            for i9 = 0, 2000, 250 do
                v4 = v4 + 1
                v7 = Instance.new("Frame", v17)
                v7.Size = UDim2.new(0, 1, 1, 0)
                v7.Position = UDim2.new(i9 / 2000, 0, 0, 0)
                v7.BorderSizePixel = 0
                v7.BackgroundColor3 = Color3.fromRGB(100, 100, 100)

                if v4 % 4 == 1 then
                    v8 = Instance.new("TextLabel", v17)
                    v7.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
                    v8.AnchorPoint = Vector2.new(0.5, 0)
                    v8.Size = UDim2.new(0.3, 0, 0.15, 0)
                    v8.Position = UDim2.new(i9 / 2000, 0, 1.1, 0)
                    v8.BackgroundTransparency = 1
                    v8.TextStrokeTransparency = 0.8
                    v8.TextColor3 = Color3.fromRGB(200, 200, 200)
                    v8.TextXAlignment = Enum.TextXAlignment.Center
                    v8.Rotation = 0
                    v8.RichText = true
                    v8.Text = i9 .. "<font color=\"rgb(120,120,120)\">m</font>"
                    v8.TextScaled = true
                end
            end

            v4 = {}

            for i10 = 0, 2000, 250 do
                v17 = i10 / 2000
                _getPenAtDist = getPenAtDist
                v12 = v19.ShellSpeed.Value * ((workspace:GetAttribute("shellspeedmult")) or 1)

                table.insert(
                    v4,
                    {
                        x = v17,
                        y = 1 - (_getPenAtDist(Value_17, i10, Value_16, v12)) / Value_17,
                    }
                )
            end

            v6 = #v4

            for i11 = 1, v6 do
                v3 = v4[i11]
                v2 = UDim2.new(0, 0, 0, 0)
                v7 = UDim2.new(0, 0, 0, 0)

                if i11 > 1 and i11 < #v4 then
                    v8 = v4[i11 - 1]
                    v9 = v4[i11 + 1]
                    v10 = (v9.x - v8.x) * 0.25
                    v11 = (v9.y - v8.y) * 0.25
                    v2 = UDim2.new(-v10, 0, -v11, 0)
                    v7 = UDim2.new(v10, 0, v11, 0)
                end

                v8 = Path2DControlPoint.new(UDim2.new(v3.x, 0, v3.y, 0), v2, v7)
                v5:InsertControlPoint(i11, v8)
            end
        end

        v2, v3 = require(game.ReplicatedStorage.MouseModule).MouseEnterLeaveEvent(v1)
        local u1070 = nil
        local u1071 = nil
        v6 = v2:Connect(function() -- Line: 9135; upvalues: u1082 (val), u1090 (ref), u1070 (ref), u1116 (val)
            u1082.Visible = true

            if u1090 then
                u1090.Visible = true
                ;(game:GetService("TweenService")):Create(
                    u1090,
                    TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, 0),
                    {
                        Size = UDim2.new(0, workspace.CurrentCamera.ViewportSize.Y / 6 + 50, 0, workspace.CurrentCamera.ViewportSize.Y / 12 + 25),
                    }
                ):Play()
            end

            u1070 = (game:GetService("TweenService")):Create(
                u1116,
                TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, 0),
                {Scale = 1}
            )
            u1070:Play()
        end)

        table.insert(shared.connTblShell, v6)

        v6 = v3:Connect(function()
            -- Line: 9145
            -- upvalues: u1071 (ref), u1116 (val), u1090 (ref), u1082 (val), u1070 (ref)
            u1071 = (game:GetService("TweenService")):Create(
                u1116,
                TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0),
                {Scale = 0}
            )

            if u1090 then
                (game:GetService("TweenService")):Create(
                    u1090,
                    TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0),
                    {Size = UDim2.new(0, 0, 0, 0)}
                ):Play()
            end

            u1071:Play()

            local v1 = u1071.Completed:Connect(function()
                -- Line: 9149
                -- upvalues: u1082 (upval), u1070 (upval), u1090 (upval)
                if u1082 and u1070.PlaybackState ~= Enum.PlaybackState.Playing then
                    if u1090 then
                        u1090.Visible = false
                    end

                    u1082.Visible = false
                end
            end)
            table.insert(shared.connTblShell, v1)
        end)
        table.insert(shared.connTblShell, v6)
        debug.profileend()
    end

    function u0.createShellGui(a1, a2, a3, a4, a5)
        -- Line: 9161
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), keyTab (val), u38 (val)
        -- upvalues: createShellInfo (val)
        local v1, v2
        debug.profilebegin("createShellGui")

        if a1 == 1 then
            v1 = Instance.new("Frame", a3)
            v1.Name = "ShellDivider"
            v1.AnchorPoint = Vector2.new(0.5, 0)
            v1.Size = UDim2.new(0, 3, 0.9, 0)
            v1.BorderSizePixel = 0
            v1.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
            v2 = Instance.new("UIFlexItem", v1)
            v2.FlexMode = Enum.UIFlexMode.None
            v2 = Instance.new("UIGradient", v1)
            v2.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.5, 0),
                (NumberSequenceKeypoint.new(1, 1)),
            })
        end

        v2 = Instance.new("ImageButton", a3)
        v2.MouseButton1Down:Connect(playSelectSound)

        v1 = squareButton(v2)
        v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v1.Size = UDim2.new(0.9, 0, 0.9, 0)
        v1.Name = a2.Name

        v1:SetAttribute("crewshell", true)

        v1.BackgroundTransparency = 0.7
        v1.BorderSizePixel = 0
        v1.BackgroundColor3 = Color3.new(0, 0, 0)
        v1.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1.Image = game.ReplicatedStorage.VehicleModuleScripts:FindFirstChild(a2.Name).Icon.Value
        v1.ImageTransparency = 1
        v1.ClipsDescendants = false

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v1.Selectable = false
        end

        v2 = Instance.new("UIStroke", v1)
        v2.Thickness = 0
        v2.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2 = Instance.new("ImageLabel", v1)
        v2.ImageColor3 = Color3.new(1, 1, 1)
        v2.Image = game.ReplicatedStorage.VehicleModuleScripts:FindFirstChild(a2.Name).Icon.Value
        v2.Size = UDim2.new(0.8, 0, 0.8, 0)
        v2.AnchorPoint = Vector2.one * 0.5
        v2.Position = UDim2.new(0.5, 0, 0.45, 0)
        v2.BackgroundTransparency = 1
        v2.Name = "img"
        v2 = Instance.new("TextLabel", v1)
        v2.Text = tostring(a1)
        local v3 = {"One", "Two", "Three", "Four", "Five"}

        v2:SetAttribute("kbKeys", v3[a1])
        task.defer(keyTab, v2)

        v2.AnchorPoint = Vector2.new(0, 1)
        v2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v2.RichText = true
        v2.TextStrokeTransparency = 1
        local v4 = Instance.new("UIStroke", v2)
        v4.Thickness = 2
        v4.Color = u38
        v4.Transparency = 0.7
        v2.TextColor3 = Color3.new(1, 1, 1)
        v2.BorderSizePixel = 0
        v2.BackgroundTransparency = 0.4
        v2.TextXAlignment = Enum.TextXAlignment.Left
        v2.TextYAlignment = Enum.TextYAlignment.Center
        v2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v2.TextScaled = true
        v2.Size = UDim2.new(1, 0, 0.28, 0)
        v2.Name = "key"
        v2.ZIndex = 3
        v4 = Instance.new("TextLabel", v1)
        v4.Size = UDim2.new(1, 0, 0.2, 0)
        v4.AnchorPoint = Vector2.new(1, 1)
        v4.Position = UDim2.new(1, 0, 1, 0)
        v4.TextXAlignment = Enum.TextXAlignment.Center
        v4.TextYAlignment = Enum.TextYAlignment.Center
        v4.Text = tostring(a2)
        v4.BackgroundTransparency = 1
        v4.TextStrokeTransparency = 1
        v2 = Instance.new("UIStroke", v4)
        v2.Thickness = 2
        v2.Color = u38
        v2.Transparency = 0.7
        v4.TextColor3 = Color3.new(1, 1, 1)
        v4.BorderSizePixel = 0
        v4.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v4.TextScaled = true
        v4.Name = "textshell"
        v4.Parent = v1

        table.insert(a4, a2)
        table.insert(a5, v1)
        createShellInfo(v1, a2)
        debug.profileend()

        return v1
    end

    function u0.createMissileGui(a1, a2)
        -- Line: 9270
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: createShellInfo (val)
        debug.profilebegin("createMissileGui")

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = "RKT"
        v2.BackgroundTransparency = 0.7
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = Color3.new(0, 0, 0)
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = "rbxassetid://13518375921"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false
        v1 = Instance.new("ImageLabel", v2)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://13518375921"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("TextLabel", v2)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        bindKeyLabel(v1, "firerockets")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v1)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "RKT"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = v2

        createShellInfo(v2, a2)

        v3 = Instance.new("Frame", v2)
        v3.Name = "LoadingBar"
        v3.Size = UDim2.new(1, 0, 0, 0)
        v3.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v3.BackgroundTransparency = 0.5
        v3.BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v3.AnchorPoint = Vector2.new(0, 1)
        v3.Position = UDim2.new(0, 0, 1, 0)
        v3.BorderSizePixel = 0

        debug.profileend()

        return v2
    end

    function u0.createSecondaryGui(a1)
        -- Line: 9367
        -- upvalues: squareButton (val), playSelectSound (val), UserInputService (val), bindKeyLabel (val), u38 (val)
        -- upvalues: mgRow (ref)
        debug.profilebegin("createSecondaryGui")

        local v1 = Instance.new("ImageButton", a1)
        v1.MouseButton1Down:Connect(playSelectSound)

        local v2 = squareButton(v1)
        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v2.Size = UDim2.new(0.9, 0, 0.9, 0)
        v2.Name = "MG"
        v2.BackgroundTransparency = 0.7
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = Color3.new(0, 0, 0)
        v2.BorderColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v2.Image = "rbxassetid://14211632428"
        v2.ImageTransparency = 1
        v2.ClipsDescendants = false

        if not game:GetService("GuiService"):IsTenFootInterface() then
            v2.Visible = false
        else
            v2.Visible = true
        end

        v1 = Instance.new("ImageLabel", v2)
        v1.ImageColor3 = Color3.new(1, 1, 1)
        v1.Image = "rbxassetid://14211632428"
        v1.Size = UDim2.new(0.8, 0, 0.8, 0)
        v1.AnchorPoint = Vector2.one * 0.5
        v1.Position = UDim2.new(0.5, 0, 0.45, 0)
        v1.BackgroundTransparency = 1
        v1.Name = "img"
        v1 = Instance.new("UIStroke", v2)
        v1.Thickness = 0
        v1.Color = game.ReplicatedStorage:WaitForChild("THEME").Value
        v1 = Instance.new("TextLabel", v2)

        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            v2.Selectable = false
        end

        bindKeyLabel(v1, "firesecondary")

        v1.AnchorPoint = Vector2.new(0, 1)
        v1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v1.RichText = true
        v1.TextStrokeTransparency = 1
        local v3 = Instance.new("UIStroke", v1)
        v3.Thickness = 2
        v3.Color = u38
        v3.Transparency = 0.7
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.BorderSizePixel = 0
        v1.BackgroundTransparency = 0.4
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v1.TextScaled = true
        v1.Size = UDim2.new(1, 0, 0.28, 0)
        v1.Name = "key"
        v1.ZIndex = 3
        v3 = Instance.new("TextLabel", v2)
        v3.Size = UDim2.new(1, 0, 0.2, 0)
        v3.AnchorPoint = Vector2.new(1, 1)
        v3.Position = UDim2.new(1, 0, 1, 0)
        v3.TextXAlignment = Enum.TextXAlignment.Center
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v3.Text = "MG"
        v3.BackgroundTransparency = 1
        v3.TextStrokeTransparency = 1
        v1 = Instance.new("UIStroke", v3)
        v1.Thickness = 2
        v1.Color = u38
        v1.Transparency = 0.7
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        v3.TextScaled = true
        v3.Name = "textshell"
        v3.Parent = v2
        v3 = Instance.new("Frame", v2)
        v3.Name = "LoadingBar"
        v3.Size = UDim2.new(1, 0, 0, 0)
        v3.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v3.BackgroundTransparency = 0.5
        v3.BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
        v3.AnchorPoint = Vector2.new(0, 1)
        v3.Position = UDim2.new(0, 0, 1, 0)
        v3.BorderSizePixel = 0

        mgRow(a1)
        debug.profileend()

        return v2
    end

    local u555 = Color3.fromRGB(240, 242, 245)
    local u560 = Color3.fromRGB(126, 133, 148)
    local u565 = Color3.fromRGB(255, 196, 92)
    local u570 = Color3.fromRGB(255, 96, 92)
    local u574 = setmetatable(
        {},
        {__mode = "k"}
    )

    function u0.mgHeat(a1, a2) -- Line: 9478; upvalues: u574 (val)
        local v1 = u574[a1]

        if v1 then
            v1(a2)
        end
    end

    local function mgTitle(a1) -- Line: 9485
        local v1, v2 = string.match(a1, "^(%a+)%.?%s+([%d%.]+)%s*mm$")

        if v1 then
            return (("%* <font color=\"#7E8594\">%*</font>"):format(string.upper(v1), v2))
        end

        v2 = string.match(a1, "^([%d%.]+)%s*mm$")

        if v2 then
            return (("MG <font color=\"#7E8594\">%*</font>"):format(v2))
        end

        return string.upper(a1)
    end

    local function v23(a1, a2) -- Line: 9497
        if a2 and not (a2 <= 0) then
            return math.ceil((math.clamp((a1 or 0) / a2, 0, 1)) * 20) / 20
        end

        return 1
    end

    function u0.createIndividualMGGui(a1, a2, a3, a4)
        -- Line: 9504
        -- upvalues: mgTitle (val), u555 (val), u560 (val), u570 (val), u574 (val), u565 (val), LocalPlayer (val)
        -- upvalues: UserInputService (val), onCommonChange (val), createShellInfo (val)
        -- types: a1: userdata, a2: userdata
        local v1
        debug.profilebegin("createIndividualMGGui")

        local u10 = Instance.new("Frame", a1)
        u10.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        u10.BackgroundTransparency = 0.45
        u10.BorderSizePixel = 0
        u10.Name = "Container"
        u10.ZIndex = -2
        local v2 = Instance.new("UICorner", u10)
        v2.CornerRadius = UDim.new(0, 3)
        local u31 = Instance.new("Frame", u10)
        u31.AnchorPoint = Vector2.new(0.5, 0)
        u31.Position = UDim2.new(0.5, 0, 0, 0)
        u31.BackgroundTransparency = 1
        u31.Name = "AmmoContainerFrame"
        u31.ZIndex = -1
        local u48 = Instance.new("TextLabel", u31)
        u48.Name = "MGName"
        u48.RichText = true
        u48.BackgroundTransparency = 1
        u48.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        u48.TextColor3 = Color3.fromRGB(226, 229, 235)
        u48.TextStrokeTransparency = 1
        u48.TextXAlignment = Enum.TextXAlignment.Left
        u48.TextYAlignment = Enum.TextYAlignment.Bottom
        u48.TextTruncate = Enum.TextTruncate.AtEnd
        u48.Text = mgTitle(a3)
        u48.ZIndex = 0
        local u73 = Instance.new("Frame", u31)
        u73.Name = "Readout"
        u73.AnchorPoint = Vector2.new(1, 0)
        u73.Position = UDim2.new(1, 0, 0, 0)
        u73.BackgroundTransparency = 1
        u73.ZIndex = 0
        local u90 = Instance.new("UIListLayout", u73)
        u90.FillDirection = Enum.FillDirection.Horizontal
        u90.HorizontalAlignment = Enum.HorizontalAlignment.Right
        u90.VerticalAlignment = Enum.VerticalAlignment.Bottom
        u90.SortOrder = Enum.SortOrder.LayoutOrder
        u90.Padding = UDim.new(0, 3)
        local u102 = Instance.new("TextLabel", u73)
        u102.Name = "MGAmmoLeftTxt"
        u102.LayoutOrder = 1
        u102.RichText = true
        u102.AutomaticSize = Enum.AutomaticSize.X
        u102.Size = UDim2.new(0, 0, 1, 0)
        u102.BackgroundTransparency = 1
        u102.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        u102.TextColor3 = u555
        u102.TextStrokeTransparency = 1
        u102.TextYAlignment = Enum.TextYAlignment.Bottom
        u102.ZIndex = 0
        local u126 = Instance.new("TextLabel", u73)
        u126.Name = "clip"
        u126.LayoutOrder = 2
        u126.AutomaticSize = Enum.AutomaticSize.X
        u126.Size = UDim2.new(0, 0, 1, 0)
        u126.BackgroundTransparency = 1
        u126.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
        u126.TextColor3 = u560
        u126.TextStrokeTransparency = 1
        u126.TextYAlignment = Enum.TextYAlignment.Bottom
        u126.ZIndex = 0
        local u149 = Instance.new("Frame", u31)
        u149.Name = "AmmoTrack"
        u149.AnchorPoint = Vector2.new(0, 1)
        u149.Position = UDim2.new(0, 0, 1, 0)
        u149.BackgroundColor3 = Color3.new(1, 1, 1)
        u149.BackgroundTransparency = 0.86
        u149.BorderSizePixel = 0
        u149.ZIndex = -1
        local u172 = Instance.new("Frame", u149)
        u172.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
        u172.BorderSizePixel = 0
        local new = UDim2.new
        local Attribute = a2:GetAttribute("Ammo")
        local Attribute_2 = a2:GetAttribute("MaxAmmo")
        u172.Size = new(if not Attribute_2 then 1 else if not (Attribute_2 <= 0) then math.ceil((math.clamp((Attribute or 0) / Attribute_2, 0, 1)) * 20) / 20 else 1, 0, 1, 0)
        u172.Name = "AmmoProgressFrame"
        u172.ZIndex = -1
        local v3 = Instance.new("Frame", u149)
        v3.Name = "Notches"
        v3.BackgroundTransparency = 1
        v3.Size = UDim2.new(1, 0, 1, 0)
        v3.ZIndex = -1

        for i = 1, 19 do
            v1 = Instance.new("Frame", v3)
            v1.AnchorPoint = Vector2.new(0.5, 0)
            v1.Position = UDim2.new(i / 20, 0, 0, 0)
            v1.Size = UDim2.new(0, 2, 1, 0)
            v1.BackgroundColor3 = Color3.fromRGB(10, 11, 14)
            v1.BorderSizePixel = 0
            v1.ZIndex = -1
        end

        local u264 = 15
        local u265 = 10
        local u266 = false
        local u267 = false
        local u268 = 0
        local u269 = u555

        local function clipText(a1) -- Line: 9624; upvalues: a2 (val)
            local v1 = tonumber((a2:GetAttribute("MaxAmmo")))
            return "/ " .. tostring(((tonumber(a1)) or 0) * (v1 or 0))
        end

        local function reloadText() -- Line: 9629; upvalues: u265 (ref)
            return (("<font size=\"%*\">RELOAD</font>"):format(u265 + 1))
        end

        local function paintAmmo()
            -- Line: 9633
            -- upvalues: u102 (val), u267 (ref), u269 (ref), u570 (upval), u268 (ref)
            u102.TextColor3 = if not u267 then u269 else u269:Lerp(u570, u268)
        end

        u574[u102] = function(a1)
            -- Line: 9637
            -- upvalues: u268 (ref), u267 (ref), u102 (val), u269 (ref), u570 (upval)
            local v1 = math.clamp((tonumber(a1) or 0) / 360, 0, 1)

            if v1 ~= u268 and u267 then
                u102.TextColor3 = if not u267 then u269 else u269:Lerp(u570, v1)
            end
        end

        u102.Destroying:Once(function() -- Line: 9646; upvalues: u574 (upval), u102 (val)
            u574[u102] = nil
        end)

        local function showAmmo()
            -- Line: 9650
            -- upvalues: u267 (ref), u266 (ref), u126 (val), u90 (val), u102 (val), u265 (ref), u269 (ref), u565 (upval)
            -- upvalues: u570 (upval), u268 (ref), a2 (val), u555 (upval)
            local v1 = u267 and u266
            u126.AutomaticSize = if not v1 then
                Enum.AutomaticSize.X
            else
                Enum.AutomaticSize.None
            u90.Padding = UDim.new(0, if not v1 then 3 else 0)

            if u266 then
                u102.Text = ("<font size=\"%*\">RELOAD</font>"):format(u265 + 1)
                u269 = u565
                u126.TextTransparency = 1
                u102.TextColor3 = if not u267 then u269 else u269:Lerp(u570, u268)

                return
            end

            v1 = tonumber((a2:GetAttribute("Ammo"))) or 0
            local v2 = tonumber((a2:GetAttribute("MaxAmmo"))) or 0
            u102.Text = tostring(v1)
            u126.TextTransparency = 0
            u269 = if not (v1 <= 0) then
                if not (v2 > 0) then u555 else if not (v1 / v2 <= 0.25) then u555 else u565
            else
                u570
            u102.TextColor3 = if not u267 then u269 else u269:Lerp(u570, u268)
        end

        local u299 = u102:Clone()
        u299.Name = "DigitProbe"
        u299.Visible = false
        u299.Parent = u73
        local u308 = u299:Clone()
        u308.Name = "ReloadProbe"
        u308.Parent = u73

        local function sizeContainer()
            -- Line: 9688
            -- upvalues: u267 (ref), LocalPlayer (upval), UserInputService (upval), u31 (val), u149 (val), u264 (ref)
            -- upvalues: u265 (ref), u48 (val), u102 (val), u126 (val), showAmmo (val), u10 (val), u73 (val), u299 (val)
            -- upvalues: a2 (val), u308 (val)
            local v1
            local Attribute = LocalPlayer:GetAttribute("HideCommonFunctions")

            if Attribute == nil then
                Attribute = shared.HideCommonFunctions
            end

            local v2 = false

            if Attribute == true then
                local UserInputService_2 = game:GetService("UserInputService")
                local TouchEnabled = UserInputService_2.TouchEnabled
                    and (not UserInputService_2.MouseEnabled
                        or game:GetService("RunService"):IsStudio())

                if TouchEnabled then
                    v2 = false
                elseif not shared.isMobile then
                    v1 = rawget(_G, "keybindSystem")

                    if not v1 or not v1.getCurrentPlatform then
                        v2 = UserInputService.PreferredInput
                            == Enum.PreferredInput.KeyboardAndMouse
                    else
                        local success, err = pcall(v1.getCurrentPlatform, v1)
                        v2 = if not success then
                            UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                        else
                            if not err then
                                UserInputService.PreferredInput
                                    == Enum.PreferredInput.KeyboardAndMouse
                            else
                                err == "pc"
                    end
                else
                    v2 = false
                end
            end

            u267 = v2
            local CurrentCamera = workspace.CurrentCamera
            local Y = CurrentCamera and CurrentCamera.ViewportSize.Y or 1080
            v2 = math.round(0.018 * Y + 11)
            v1 = math.max(2, (math.round(v2 * 0.12)))
            local v3 = math.max(3, (math.round(v2 * 0.16)))
            local v4 = math.max(3, (math.round(v2 * 0.15)))
            local v5 = v2 - v1 - v3 - v4 - 2
            local v6 = math.round(v2 * 0.5)
            u31.Position = UDim2.new(0.5, 0, 0, v1)
            u31.Size = UDim2.new(1, -v6, 0, v2 - v1 - v3)
            u149.Size = UDim2.new(1, 0, 0, v4)
            u149.Visible = not u267
            u264 = math.max(10, v5)
            u265 = math.max(8, (math.round(v5 * 0.68)))
            u48.TextSize = math.max(8, (math.round(v5 * 0.76)))
            u48.TextTruncate = if not u267 then
                Enum.TextTruncate.AtEnd
            else
                Enum.TextTruncate.None
            u102.TextSize = u264
            u126.TextSize = u265

            showAmmo()

            if not u267 then
                u10.Size = UDim2.new(0, math.round(0.14 * Y) + 70, 1, 0)
                u48.Size = UDim2.new(0.55, 0, 0, v5)
                u48.Position = UDim2.new()
                u73.Size = UDim2.new(0.45, 0, 0, v5)
                u73.Position = UDim2.fromScale(1, 0)

                return
            end

            u299.TextSize = u264
            u299.Text = string.rep("0", #tostring((tonumber((a2:GetAttribute("MaxAmmo")))) or 0))
            u308.TextSize = u264
            u308.Text = ("<font size=\"%*\">RELOAD</font>"):format(u265 + 1)
            local X = u299.TextBounds.X

            if u126.Visible then
                X = X + (3 + u126.TextBounds.X)
            end

            v3 = math.ceil((math.max(X, u308.TextBounds.X)))
            v4 = math.ceil(u48.TextBounds.X)
            local v7 = math.round(v2 * 0.35)
            local v8 = math.floor((v2 - v5) / 2) - v1
            u10.Size = UDim2.new(0, v6 + v4 + v7 + v3, 1, 0)
            u48.Size = UDim2.new(0, v4, 0, v5)
            u48.Position = UDim2.fromOffset(0, v8)
            u73.Size = UDim2.new(0, v3, 0, v5)
            u73.Position = UDim2.new(1, 0, 0, v8)
        end

        sizeContainer()

        local u327 = false

        local function refit() -- Line: 9740; upvalues: u327 (ref), u10 (val), sizeContainer (val)
            if u327 then
                return
            end

            u327 = true
            task.defer(function() -- Line: 9745; upvalues: u327 (upval), u10 (upval), sizeContainer (upval)
                u327 = false

                if u10.Parent then
                    sizeContainer()
                end
            end)
        end

        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            table.insert(shared.connTblShell, ((CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(sizeContainer)))
        end

        onCommonChange(refit)

        for i2, v in ipairs({
            u126:GetPropertyChangedSignal("Text"),
            u126:GetPropertyChangedSignal("Visible"),
            u48:GetPropertyChangedSignal("TextBounds"),
            u299:GetPropertyChangedSignal("TextBounds"),
            (u308:GetPropertyChangedSignal("TextBounds")),
        }) do
            table.insert(shared.connTblShell, (v:Connect(refit)))
        end

        local v4 = a2:GetAttribute("Clips") or 0
        local v5 = tonumber((a2:GetAttribute("MaxAmmo"))) or 0
        u126.Text = "/ " .. tostring(((tonumber(v4)) or 0) * v5)
        local TextColor3 = u126.TextColor3

        pcall(function() -- Line: 9772; upvalues: a2 (val), u126 (val)
            (a2:GetAttributeChangedSignal("Clips")):Connect(function()
                -- Line: 9773
                -- upvalues: a2 (upval), u126 (upval)
                local v1 = a2:GetAttribute("Clips") or 0
                local v2 = u126
                local v3 = tonumber((a2:GetAttribute("MaxAmmo"))) or 0
                v2.Text = "/ " .. tostring(((tonumber(v1)) or 0) * v3)

                if shared.clips and shared.clips[a2] then
                    shared.clips[a2][1] = v1

                    if shared.clips[a2][2] then
                        v2 = shared.clips[a2][2]
                        v3 = tonumber((a2:GetAttribute("MaxAmmo"))) or 0
                        v2.Text = "/ " .. tostring(((tonumber(v1)) or 0) * v3)
                    end
                end
            end)
        end)

        if tostring(v4) == "0" then
            (game:GetService("TweenService")):Create(
                u126,
                TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut),
                {TextColor3 = Color3.fromRGB(213, 82, 78)}
            ):Play()

            u126.Visible = false
        end

        createShellInfo(u10, (((a2:WaitForChild("Config", 5)):FindFirstChildWhichIsA("Folder")):FindFirstChildWhichIsA("Folder")))

        local function tryClipReload(a1)
            -- Line: 9793
            -- upvalues: a2 (val), a4 (val), u266 (ref), showAmmo (val), u172 (val)
            if (tonumber((a2:GetAttribute("Ammo"))) or 0) ~= 0 then
                return
            end

            if shared.clips and shared.clips[a2] then
                local v1 = shared.clips[a2][1]

                if v1 > 0 and not shared.clips[a2][3] and not a4[a2] then
                    v1 = shared.clips[a2]
                    v1[3] = true
                    a4[a2] = true
                    v1 = shared.clips[a2]
                    v1[1] = v1[1] - 1
                    v1 = shared.clips[a2][2]
                    local v2 = shared.clips[a2][1]
                    local v3 = tonumber((a2:GetAttribute("MaxAmmo"))) or 0
                    v1.Text = "/ " .. tostring(((tonumber(v2)) or 0) * v3)

                    if a1 then
                        a1:Cancel()
                    end

                    if shared.clips[a2][1] == 0 then
                        (game:GetService("TweenService")):Create(
                            shared.clips[a2][2],
                            TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut),
                            {TextColor3 = Color3.fromRGB(213, 82, 78)}
                        ):Play()
                    end

                    u266 = true
                    showAmmo()

                    v1 = (game:GetService("TweenService")):Create(
                        u172,
                        TweenInfo.new(7, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
                        {Size = UDim2.new(1, 0, 1, 0)}
                    )
                    v1:Play()
                    v1.Completed:Wait()

                    u266 = false

                    if shared.clips and shared.clips[a2] then
                        local v4 = shared.clips[a2]
                        v4[3] = false
                        a4[a2] = false

                        a2:SetAttribute("Ammo", (a2:GetAttribute("MaxAmmo")))

                        return
                    end

                    a4[a2] = false
                end
            end
        end

        local v6 = (a2:GetAttributeChangedSignal("Ammo")):Connect(function()
            -- Line: 9837
            -- upvalues: a2 (val), showAmmo (val), u172 (val), tryClipReload (val)
            local v1 = a2:GetAttribute("Ammo")
            local Attribute = a2:GetAttribute("MaxAmmo")

            showAmmo()

            local v2 = (game:GetService("TweenService")):Create(
                u172,
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
                {
                    Size = UDim2.new(if not Attribute then 1 else if not (Attribute <= 0) then math.ceil((math.clamp((v1 or 0) / Attribute, 0, 1)) * 20) / 20 else 1, 0, 1, 0),
                }
            )
            v2:Play()
            v2.Completed:Wait()

            if a2:GetAttribute("Ammo") == 0 then
                tryClipReload(v2)
            end
        end)

        table.insert(shared.gunConns, v6)

        v6 = (a2:GetAttributeChangedSignal("SecondaryFeed")):Connect(function()
            -- Line: 9850
            -- upvalues: a4 (val), a2 (val)
            if a4[a2] then
                return
            end

            if shared.clips and shared.clips[a2] and shared.clips[a2][3] then
                return
            end

            local v1 = tonumber((a2:GetAttribute("Ammo"))) or 0
            local v2 = tonumber((a2:GetAttribute("MaxAmmo"))) or 0

            if not (v2 <= 0) and not (v2 <= v1) then
                a2:SetAttribute("Ammo", (math.floor((math.clamp(v1 + math.max(v2 / 60, 1), 0, v2)) + 0.5)))
            end
        end)
        table.insert(shared.gunConns, v6)

        local u499 = tonumber((a2:GetAttribute("ClipGrant"))) or 0
        local v7 = (a2:GetAttributeChangedSignal("ClipGrant")):Connect(function()
            -- Line: 9865
            -- upvalues: a2 (val), u499 (ref), TextColor3 (val)
            if shared.clips and shared.clips[a2] then
                local v1 = tonumber((a2:GetAttribute("ClipGrant"))) or 0
                local v2 = v1 - u499
                u499 = v1

                if v2 <= 0 then
                    return
                end

                local v3 = shared.clips[a2][1]
                local v4 = shared.clips[a2]
                v4[1] = (math.min(v3 + v2, tonumber((a2:GetAttribute("Clips"))) or 0))

                if v3 < shared.clips[a2][1] then
                    v4 = shared.clips[a2][2]
                    local v5 = shared.clips[a2][1]
                    v2 = tonumber((a2:GetAttribute("MaxAmmo"))) or 0
                    v4.Text = "/ " .. tostring(((tonumber(v5)) or 0) * v2)
                    v4 = shared.clips[a2][2]
                    v4.Visible = true

                    ;(game:GetService("TweenService")):Create(
                        shared.clips[a2][2],
                        TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut),
                        {TextColor3 = TextColor3}
                    ):Play()
                end
            end
        end)

        table.insert(shared.gunConns, v7)
        debug.profileend()

        return u172, u48, u102, u126
    end

    function u0.createBatteryGui(a1) -- Line: 9891; upvalues: u374 (ref), keysHidden (ref), u376 (ref), u377 (ref)
        local v1, v2, v3
        debug.profilebegin("createBatteryGui")

        local BatteryBar = a1.Parent:FindFirstChild("BatteryBar")

        if BatteryBar then
            BatteryBar:Destroy()
        end

        local v4 = Instance.new("Frame", a1.Parent)
        v4.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v4.AnchorPoint = Vector2.new(0.5, 1)
        local structureRowShift = shared.structureRowShift
        local v5 = tonumber(shared.BottomBarScale)
        v5 = 0.025 * (if v5 then math.clamp(v5, 0.5, 2) else 1)
        local v6 = 40 * v3

        if not u374 then
            v1 = v5
            v2 = v6
        else
            local CurrentCamera = workspace.CurrentCamera
            local v7 = v5 * (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) + v6

            if not (u374 < v7) then
                v1 = v5
                v2 = v6
            else
                v1 = 0
                v2 = u374
            end
        end

        v3 = 1 + ((if not keysHidden() then 0.38 else 0) - 0.28) * 0.9
        v4.Position = UDim2.new(0.5, u376, 0.99 - v1 * v3, -(v2 * v3 + 35) - (structureRowShift or 0) + u377)
        v4.Size = UDim2.new(0.5, 0, 0.01, 9)
        v4.Name = "BatteryBar"
        v4.BackgroundTransparency = 1
        v4.BorderSizePixel = 0
        v4.Visible = false

        v4:AddTag("dronehide")

        local v8 = Instance.new("UIListLayout", v4)
        v8.Padding = UDim.new(0, 10)
        v8.FillDirection = Enum.FillDirection.Horizontal
        v8.HorizontalAlignment = Enum.HorizontalAlignment.Center
        v8.VerticalAlignment = Enum.VerticalAlignment.Center
        v8 = Instance.new("Frame", v4)
        v8.Size = UDim2.new(0.2, 70, 1, 0)
        v8.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v8.BackgroundTransparency = 0.85
        v8.Name = "Container"
        v8.ZIndex = -2
        local v9 = Instance.new("UICorner", v8)
        v9.CornerRadius = UDim.new(0, 8)
        v9 = Instance.new("Frame", v8)
        v9.AnchorPoint = Vector2.new(0.5, 0.5)
        v9.Position = UDim2.new(0.5, 0, 0.5, 0)
        v9.Size = UDim2.new(1, -6, 1, -6)
        v9.BackgroundTransparency = 1
        v9.Name = "PowerContainerFrame"
        v9.ZIndex = -1
        v8 = Instance.new("Frame", v9)
        v8.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
        v8.Size = UDim2.new(1, 0, 1, 0)
        v8.Name = "PowerProgressFrame"
        v8.ZIndex = -1
        v1 = Instance.new("UICorner", v8)
        v1.CornerRadius = UDim.new(0, 6)
        v1 = Instance.new("TextLabel", v9)
        v1.RichText = true
        v1.Name = "BatteryName"
        v1.ZIndex = 0
        v1.TextScaled = true
        v1.BackgroundTransparency = 1
        v1.Size = UDim2.new(1, 0, 1, 0)
        v1.Font = Enum.Font.Gotham
        v1.TextStrokeTransparency = 0
        v1.TextStrokeColor3 = Color3.fromRGB(200, 200, 200)
        v1.Text = "Battery"
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v2 = v1:Clone()
        v2.Name = "BatteryPowerTxt"
        v2.TextXAlignment = Enum.TextXAlignment.Right
        v2.Text = "<b>100%</b>"
        v2.Parent = v9

        debug.profileend()

        return v4, v8, v2
    end
end

local function v24(a1) -- Line: 9967
    local ReloadCircle = a1 and a1:FindFirstChild("ReloadCircle")
    return ReloadCircle and ReloadCircle:FindFirstChild("ReloadCircleFrame")
end

function u0.createAPSBlock(a1) -- Line: 9972; upvalues: Debris (val)
    local v1
    debug.profilebegin("createAPSBlock")

    local ReloadCircle = a1 and a1:FindFirstChild("ReloadCircle")
    local v2 = ReloadCircle and ReloadCircle:FindFirstChild("ReloadCircleFrame")

    if v2 then
        v1 = game.ReplicatedStorage.APSBlock:Clone()
        v1.Parent = v2

        ;(game:GetService("TweenService")):Create(
            v1,
            TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {ImageTransparency = 1}
        ):Play()

        Debris:AddItem(v1, 1)
    end

    local APSImpactSound = game.ReplicatedStorage.VehicleModuleScripts.APSImpactSound
    v1 = APSImpactSound:Clone()
    v1.SoundGroup = game.SoundService.Unaffected
    v1.Parent = workspace.Projectiles

    v1:Play()
    Debris:AddItem(v1, APSImpactSound.TimeLength / APSImpactSound.PlaybackSpeed)
    debug.profileend()
end

function u0.createSpawnProtecBlock(a1) -- Line: 9990; upvalues: Debris (val)
    local v1
    debug.profilebegin("createSpawnProtecBlock")

    local ReloadCircle = a1 and a1:FindFirstChild("ReloadCircle")
    local v2 = ReloadCircle and ReloadCircle:FindFirstChild("ReloadCircleFrame")

    if v2 then
        v1 = game.ReplicatedStorage.SpawnBlock:Clone()
        v1.Parent = v2

        ;(game:GetService("TweenService")):Create(
            v1,
            TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {ImageTransparency = 1}
        ):Play()

        Debris:AddItem(v1, 1)
    end

    local APSImpactSound = game.ReplicatedStorage.VehicleModuleScripts.APSImpactSound
    v1 = APSImpactSound:Clone()
    v1.SoundGroup = game.SoundService.Unaffected
    v1.Parent = workspace.Projectiles

    v1:Play()
    Debris:AddItem(v1, APSImpactSound.TimeLength / APSImpactSound.PlaybackSpeed)
    debug.profileend()
end

function u0.createInterceptBlock(a1) -- Line: 10010; upvalues: Debris (val)
    debug.profilebegin("createInterceptBlock")

    local ReloadCircle = a1 and a1:FindFirstChild("ReloadCircle")
    local v1 = ReloadCircle and ReloadCircle:FindFirstChild("ReloadCircleFrame")

    if v1 then
        local InterceptBlock = game.ReplicatedStorage:FindFirstChild("InterceptBlock")
        local v2 = (InterceptBlock or game.ReplicatedStorage.APSBlock):Clone()

        if not InterceptBlock then
            v2.Image = "rbxassetid://124700394279694"
        end

        v2.Parent = v1
        ;(game:GetService("TweenService")):Create(
            v2,
            TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {ImageTransparency = 1}
        ):Play()

        Debris:AddItem(v2, 1)
    end

    local APSImpactSound = game.ReplicatedStorage.VehicleModuleScripts.APSImpactSound
    local v3 = APSImpactSound:Clone()
    v3.SoundGroup = game.SoundService.Unaffected
    v3.Parent = workspace.Projectiles

    v3:Play()
    Debris:AddItem(v3, APSImpactSound.TimeLength / APSImpactSound.PlaybackSpeed)
    debug.profileend()
end

return u0