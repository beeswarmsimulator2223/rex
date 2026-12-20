-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.Map
-- Decompile time: 232.98 ms

local LocalPlayer = game.Players.LocalPlayer
local GameGui = LocalPlayer.PlayerGui:WaitForChild("GameGui")
local SpawnGui = LocalPlayer.PlayerGui:WaitForChild("SpawnGui")
local Debris = game:GetService("Debris")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local GamepadService = game:GetService("GamepadService")
local u33 = false
local u34 = {}
local u35 = {}
local Players = game:GetService("Players")
local u45 = Color3.fromRGB(220, 140, 0)
local MapBG = GameGui:WaitForChild("MapBG")
local MapBGDetail = GameGui:WaitForChild("MapBGDetail")
local UICorner = MapBG:WaitForChild("UICorner")
local LineContainer = GameGui:WaitForChild("LineContainer")
local LineBG = GameGui:WaitForChild("LineBG")
local mapexpand = GameGui:WaitForChild("mapexpand")
local u78 = require(game.ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (LocalPlayer.PlayerGui:WaitForChild("Notifications")):WaitForChild("Notifications")
UICorner.CornerRadius = UDim.new(0.01, 0)
local u114 = nil
local LightMode = game.ReplicatedStorage:FindFirstChild("LightMode")

if LightMode and LightMode:IsA("ModuleScript") then
    local success, err = pcall(require, LightMode)

    if success and type(err) == "table" and type(err.tone) == "function" then
        u114 = err
    end
end

local u115 = {alpha = 0.4}
u115.colour = Color3.new(0, 0, 0)
local GameGui_2 = (game:GetService("StarterGui")):FindFirstChild("GameGui")
local v1 = GameGui_2 and GameGui_2:FindFirstChild("LineBG")

if v1 and v1:IsA("GuiObject") then
    u115.colour = v1.BackgroundColor3
    u115.alpha = v1.BackgroundTransparency
end

local u144 = {}

local function lightTone(a1, a2) -- Line: 51; upvalues: u114 (ref)
    if not u114 then
        return a1
    end

    local success, err = pcall(u114.tone, a1, a2)

    if success and err ~= nil then
        return err
    end

    return a1
end

local function optOut(a1) -- Line: 62; upvalues: u114 (ref)
    if a1:GetAttribute("theme") ~= false then
        a1:SetAttribute("theme", false)
    end

    if u114.retone then
        pcall(u114.retone, a1)
    end
end

local function paintMinimap()
    -- Line: 71
    -- upvalues: u144 (val), LineBG (val), LineContainer (val), u114 (ref), u115 (val)
    local err_3, err_4, success_5, success_6, v1, v2, v3, v4

    if not u144[LineBG] then
        u144[LineBG] = true
        LineContainer:SetAttribute("theme", false)

        local v5 = LineBG

        if v5:GetAttribute("theme") ~= false then
            v5:SetAttribute("theme", false)
        end

        if u114.retone then
            pcall(u114.retone, v5)
        end
    end

    local colour = u115.colour

    if u114 then
        local success_2, err = pcall(u114.tone, colour, "surface")
        v1 = if not success_2 then colour else if err == nil then colour else err
    else
        v1 = colour
    end

    LineBG.BackgroundColor3 = v1
    local alpha = u115.alpha

    if u114 then
        local success_3, err_2 = pcall(u114.tone, alpha, "solid")
        v1 = if not success_3 then alpha else if err_2 == nil then alpha else err_2
    else
        v1 = alpha
    end

    LineBG.BackgroundTransparency = v1
    local _next = next
    local Children, Children_2 = LineContainer:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v:IsA("TextLabel") then
            v2 = u144[v]

            if not v2 then
                if v:GetAttribute("theme") ~= false then
                    v:SetAttribute("theme", false)
                end

                if u114.retone then
                    pcall(u114.retone, v)
                end

                v2 = {v.TextColor3, v.TextStrokeColor3}
                u144[v] = v2
            end

            v4 = v2[1]

            if u114 then
                success_5, err_3 = pcall(u114.tone, v4, "ink")
                v3 = if not success_5 then v4 else if err_3 == nil then v4 else err_3
            else
                v3 = v4
            end

            v.TextColor3 = v3
            v4 = v2[2]

            if u114 then
                success_6, err_4 = pcall(u114.tone, v4, "surface")
                v3 = if not success_6 then v4 else if err_4 == nil then v4 else err_4
            else
                v3 = v4
            end

            v.TextStrokeColor3 = v3
        end
    end
end

if u114 and typeof(u114.changed) == "RBXScriptSignal" then
    u114.changed:Connect(paintMinimap)
    paintMinimap()
end

local Frame = Instance.new("Frame")
Frame.Name = "ZoomLayer"
Frame.BackgroundTransparency = 1
Frame.BorderSizePixel = 0
Frame.AnchorPoint = Vector2.new(0, 0)
Frame.Position = UDim2.new(0, 0, 0, 0)
Frame.Size = UDim2.new(1, 0, 1, 0)
Frame.ClipsDescendants = false
Frame.ZIndex = 1
Frame.Visible = false
Frame.Parent = MapBG
local ImageLabel = Instance.new("ImageLabel")
ImageLabel.Name = "ZoomImage"
ImageLabel.BackgroundTransparency = 1
ImageLabel.BorderSizePixel = 0
ImageLabel.AnchorPoint = Vector2.new(0, 0)
ImageLabel.Position = UDim2.new(0, 0, 0, 0)
ImageLabel.Size = UDim2.new(1, 0, 1, 0)
ImageLabel.ZIndex = 1
ImageLabel.Parent = Frame
local UICorner_2 = Instance.new("UICorner")
UICorner_2.CornerRadius = UICorner.CornerRadius
UICorner_2.Parent = ImageLabel

;(UICorner:GetPropertyChangedSignal("CornerRadius")):Connect(function()
    -- Line: 123
    -- upvalues: UICorner_2 (val), UICorner (val)
    UICorner_2.CornerRadius = UICorner.CornerRadius
end)

local function syncZoomImage() -- Line: 127; upvalues: ImageLabel (val), MapBG (val)
    ImageLabel.Image = MapBG.Image
    ImageLabel.ImageColor3 = MapBG.ImageColor3
    ImageLabel.ImageTransparency = MapBG.ImageTransparency
    ImageLabel.ScaleType = MapBG.ScaleType
end

ImageLabel.Image = MapBG.Image
ImageLabel.ImageColor3 = MapBG.ImageColor3
ImageLabel.ImageTransparency = MapBG.ImageTransparency
ImageLabel.ScaleType = MapBG.ScaleType

;(MapBG:GetPropertyChangedSignal("Image")):Connect(syncZoomImage)
;(MapBG:GetPropertyChangedSignal("ImageColor3")):Connect(syncZoomImage)
;(MapBG:GetPropertyChangedSignal("ImageTransparency")):Connect(syncZoomImage)

local u265 = 1
local zero = Vector2.zero
local ClipsDescendants = MapBG.ClipsDescendants
local u268 = false

local function onFoot() -- Line: 150; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local v1 = false

    if Character ~= nil then
        v1 = false

        if Character.Parent ~= nil then
            v1 = Character:GetAttribute("OnFoot") == true
        end
    end

    return v1
end

local function isSpawned() -- Line: 155; upvalues: LocalPlayer (val)
    local v1 = true

    if workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) == nil then
        local Character = LocalPlayer.Character
        v1 = false

        if Character ~= nil then
            v1 = false

            if Character.Parent ~= nil then
                v1 = Character:GetAttribute("OnFoot") == true
            end
        end
    end

    return v1
end

local function clampOffset(a1, a2) -- Line: 159
    return Vector2.new(math.clamp(a1.X, 1 - a2, 0), (math.clamp(a1.Y, 1 - a2, 0)))
end

local function overlayParent() -- Line: 166; upvalues: u268 (ref), Frame (val), MapBG (val)
    return u268 and Frame or MapBG
end

local function reparentOverlays(a1, a2) -- Line: 170; upvalues: Frame (val), ImageLabel (val)
    local _next = next
    local Children, Children_2 = a1:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v ~= Frame
            and v ~= ImageLabel
            and not v:IsA("UICorner")
            and not v:IsA("UIStroke")
            and not v:IsA("UIGradient")
            and not v:IsA("UIScale") then
            v.Parent = a2
        end
    end
end

local function setZoomedState(a1) -- Line: 178; upvalues: u268 (ref), reparentOverlays (val), MapBG (val), Frame (val)
    if a1 == u268 then
        return
    end

    u268 = a1

    if a1 then
        reparentOverlays(MapBG, Frame)

        Frame.Visible = true

        return
    end

    reparentOverlays(Frame, MapBG)

    Frame.Visible = false
end

local function applyZoomTransform()
    -- Line: 190
    -- upvalues: Frame (val), u265 (ref), zero (ref), MapBG (val), ClipsDescendants (val)
    Frame.Size = UDim2.new(u265, 0, u265, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    local v1 = true

    if not (u265 > 1) then
        v1 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v1
end

local function viewportToContent(a1) -- Line: 196; upvalues: zero (ref), u265 (ref)
    local v1 = Vector2.new((a1.X - zero.X) / u265, (a1.Y - zero.Y) / u265)
    return Vector2.new(math.clamp(v1.X, 0, 1), (math.clamp(v1.Y, 0, 1)))
end

local function viewCentreVisible(a1) -- Line: 204; upvalues: u265 (ref), zero (ref)
    if u265 <= 1 then
        return true
    end

    local v1 = zero.X + a1.Position.X.Scale * u265
    local v2 = zero.Y + a1.Position.Y.Scale * u265
    local v3 = false

    if v1 >= 0 then
        v3 = false

        if v1 <= 1 then
            v3 = false

            if v2 >= 0 then
                v3 = v2 <= 1
            end
        end
    end

    return v3
end

local u282 = nil

local function snapshotGrid() -- Line: 212; upvalues: u282 (ref), LineContainer (val)
    local v1, v2, v3, v4, v5, v6
    u282 = {}
    local v7 = {}
    local _next = next
    local Children, Children_2 = LineContainer:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v:IsA("GuiObject") then
            v3 = {axis = "x", inst = v, pos = v.Position, vis = v.Visible}
            u282[#u282 + 1] = v3
            v4 = v.Name:gsub("%d+$", "")
            v5 = v7[v4] or {}
            v7[v4] = v5

            table.insert(v7[v4], v3)
        end
    end

    local _next_2 = next
    local v8 = nil

    for k2, i in _next_2, v7, v8 do
        v3 = (1 / 0)
        v4 = (-1 / 0)
        v5 = (1 / 0)
        v6 = (-1 / 0)

        for k3, j in next, i do
            v3 = math.min(v3, j.pos.X.Scale)
            v4 = math.max(v4, j.pos.X.Scale)
            v5 = math.min(v5, j.pos.Y.Scale)
            v6 = math.max(v6, j.pos.Y.Scale)
        end

        v2 = v4 - v3
        v1 = if not (v6 - v5 <= v2) then "y" else "x"

        for k4, k5 in next, i do
            k5.axis = v1
        end
    end
end

local function updateGrid() -- Line: 235; upvalues: u282 (ref), snapshotGrid (val), u265 (ref), zero (ref)
    local inst, inst_2, pos, v1, vis, vis_2

    if not u282 then
        snapshotGrid()
    end

    local v2 = u265
    local v3 = zero
    local _next = next
    local v4 = nil

    for k, v in _next, u282, v4 do
        pos = v.pos

        if v2 <= 1 then
            v.inst.Position = pos
            v.inst.Visible = v.vis
        elseif v.axis ~= "x" then
            v1 = v3.Y + pos.Y.Scale * v2
            v.inst.Position = UDim2.new(pos.X.Scale, pos.X.Offset, v1, pos.Y.Offset)
            inst_2 = v.inst
            vis_2 = v.vis

            if vis_2 then
                vis_2 = false

                if v1 >= 0 then
                    vis_2 = v1 <= 1
                end
            end

            inst_2.Visible = vis_2
        else
            v1 = v3.X + pos.X.Scale * v2
            v.inst.Position = UDim2.new(v1, pos.X.Offset, pos.Y.Scale, pos.Y.Offset)
            inst = v.inst
            vis = v.vis

            if vis then
                vis = false

                if v1 >= 0 then
                    vis = v1 <= 1
                end
            end

            inst.Visible = vis
        end
    end
end

local function resetZoom()
    -- Line: 255
    -- upvalues: u265 (ref), zero (ref), u268 (ref), reparentOverlays (val), Frame (val), MapBG (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val)
    u265 = 1
    zero = Vector2.zero

    if u268 ~= false then
        u268 = false
        reparentOverlays(Frame, MapBG)

        Frame.Visible = false
    end

    Frame.Size = UDim2.new(u265, 0, u265, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    local v1 = true

    if not (u265 > 1) then
        v1 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v1
    updateGrid()
end

MapBG.Selectable = false

MapBG.SelectionGained:Connect(function() -- Line: 265; upvalues: GuiService (val), GamepadService (val)
    GuiService.SelectedObject = nil
    GamepadService:DisableGamepadCursor()
end)

shared.mapScale = 1000
shared.mapCentre = Vector3.new(0, 0, 0)
local u305 = 1000
local u306 = Vector3.new(0, 0, 0)
local ImageLabel_2 = Instance.new("ImageLabel")
ImageLabel_2.Name = "ResupIcon"
ImageLabel_2.BackgroundTransparency = 1
ImageLabel_2.BorderSizePixel = 0
ImageLabel_2.AnchorPoint = Vector2.new(0.5, 0.5)
ImageLabel_2.SizeConstraint = Enum.SizeConstraint.RelativeXX
ImageLabel_2.Size = UDim2.new(0.05, 0, 0.05, 0)
ImageLabel_2.Image = "rbxassetid://6011908706"
local u325 = {}

local function isResup(a1) -- Line: 290
    return if a1:IsA("BasePart") then
        a1.Name:sub(1, 5):lower() == "resup"
    else
        a1:IsA("Model") and a1.Name:sub(1, 5):lower() == "resup"
end

local function scanResupPoints() -- Line: 294; upvalues: u325 (val)
    table.clear(u325)

    local _next = next
    local Descendants, Descendants_2 = workspace.Map:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if if v:IsA("BasePart") then
            v.Name:sub(1, 5):lower() == "resup"
        else
            v:IsA("Model") and v.Name:sub(1, 5):lower() == "resup" then
            table.insert(u325, v)
        end
    end
end

workspace.Map.DescendantAdded:Connect(function(a1) -- Line: 303; upvalues: u325 (val)
    if (if a1:IsA("BasePart") then
            a1.Name:sub(1, 5):lower() == "resup"
        else
            a1:IsA("Model") and a1.Name:sub(1, 5):lower() == "resup")
        and not table.find(u325, a1) then
        table.insert(u325, a1)
    end
end)

scanResupPoints()

local u337 = {}
u337.mortars = {"rbxassetid://98504423321519", Color3.fromRGB(255, 206, 137)}
u337.defusal = {"rbxassetid://98504423321519", Color3.fromRGB(255, 82, 52)}

SpawnGui.Summary.Changed:Connect(function(a1) -- Line: 319; upvalues: MapBG (val), SpawnGui (val), MapBGDetail (val)
    if a1 == "Visible" then
        MapBG.Visible = not SpawnGui.Summary.Visible
        local Visible = false

        if shared.mapdocked ~= true then
            Visible = MapBG.Visible and shared.mapPrespawn ~= false
        end

        MapBGDetail.Visible = Visible

        if not MapBG.Visible then
            shared.overMap = false
        end
    end
end)

local function markspawns() -- Line: 327; upvalues: MapBG (val)
    local part, selected, v1
    local _next = next
    local Descendants, Descendants_2 = MapBG:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if v.Name == "Spawn" then
            selected = v:FindFirstChild("selected")
            part = v:FindFirstChild("part")

            if selected then
                v1 = false

                if part ~= nil then
                    v1 = false

                    if part.Value ~= nil then
                        v1 = part.Value == shared.selspawn
                    end
                end

                selected.Visible = v1
            end
        end
    end
end

shared.markspawns = markspawns
local _shared = shared

function _shared.selectspawn(a1) -- Line: 341; upvalues: markspawns (val)
    shared.selspawn = a1
    markspawns()
end

local function btnFunc(a1, a2) -- Line: 346
    _G.lastclicked = a1
    shared.selectspawn(a2)
end

local function createSpawnFrame(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 352
    -- upvalues: u34 (val), u268 (ref), Frame (val), MapBG (val)
    local u45

    if not a6:GetAttribute("ID") then
        a6:SetAttribute("ID", (math.random()))
    end

    if a5 ~= "friendly" then
        u45 = Instance.new("Frame", u268 and Frame or MapBG)
    else
        u45 = Instance.new("TextButton")
        u45.Text = ""

        table.insert(
            u34,
            (u45.MouseButton1Down:Connect(function() -- Line: 363; upvalues: u45 (ref), a6 (val)
                local v1 = u45
                _G.lastclicked = v1

                shared.selectspawn(a6)
            end))
        )
    end

    if a6:GetAttribute("spawntype") == "air" then
        if not a7 then
            u45.Visible = false
        else
            u45.Visible = true
        end
    end

    local ObjectValue = Instance.new("ObjectValue")
    ObjectValue.Name = "part"
    ObjectValue.Value = a6
    ObjectValue.Parent = u45

    if a5 == "friendly" then
        local ImageLabel = Instance.new("ImageLabel")
        ImageLabel.Name = "selected"
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.BorderSizePixel = 0
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
        ImageLabel.Size = UDim2.new(1.5, 0, 1.5, 0)
        ImageLabel.Image = "rbxassetid://126003623114665"
        ImageLabel.ImageColor3 = _G.allycolor

        ImageLabel:AddTag("allycolor")

        ImageLabel.ScaleType = Enum.ScaleType.Fit
        ImageLabel.ZIndex = u45.ZIndex + 1
        ImageLabel.Visible = a6 == shared.selspawn
        ImageLabel.Parent = u45
    end

    local mapCentre_2 = not (typeof(shared.mapCentre) ~= "Vector3") and shared.mapCentre
        or Vector3.new(0, 0, 0)
    local mapScale_2 = not (type(shared.mapScale) ~= "number")
        and 0 < shared.mapScale and shared.mapScale
        or 1000
    u45.AnchorPoint = Vector2.new(0.5, 0.5)
    local new_2 = UDim2.new
    local v1 = math.max(a3.X / mapScale_2 * 1.4142135623730951, 0.05)
    local v2 = math.max(a3.X / mapScale_2 * 1.4142135623730951, 0.05)
    u45.Size = new_2(v1, 0, v2, 0)
    u45.SizeConstraint = Enum.SizeConstraint.RelativeXX
    u45.BorderSizePixel = 0
    u45.BackgroundTransparency = 0.25
    local new_3 = UDim2.new
    v1 = 0.5 + (a1.X - mapCentre_2.X) / mapScale_2
    v2 = 0.5 + (a1.Z - mapCentre_2.Z) / mapScale_2
    u45.Position = new_3(v1, 0, v2, 0)
    u45.Rotation = a2.Y
    u45.Name = "Spawn"
    u45.Parent = u268 and Frame or MapBG

    if a5 ~= "friendly" then
        u45:AddTag("enemycolor")

        u45.BackgroundColor3 = _G.enemycolor
    else
        u45:AddTag("allycolor")

        u45.BackgroundColor3 = _G.allycolor
    end
end

local u376 = nil

local function spawnLayoutSignature() -- Line: 426
    local v1 = {}
    local _next = next
    local Children, Children_2 = workspace.Spawns:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v:IsA("BasePart") then
            v1[#v1 + 1] = (string.format("%s@%d,%d,%d", v.Name, math.round(v.Position.X), math.round(v.Position.Y), (math.round(v.Position.Z))))
        end
    end

    table.sort(v1)

    return table.concat(v1, "|")
end

local function clientSetSpawn()
    -- Line: 437
    -- upvalues: u34 (val), MapBG (val), LocalPlayer (val), createSpawnFrame (val), u376 (ref)
    -- upvalues: spawnLayoutSignature (val)
    local v1 = game.ReplicatedStorage:WaitForChild("getspawnlevel"):InvokeServer()

    for k, v in next, u34 do
        if v then
            v:Disconnect()
        end
    end

    table.clear(u34)

    local _next_2 = next
    local Descendants, Descendants_2 = MapBG:GetDescendants()

    for k2, i in _next_2, Descendants, Descendants_2 do
        if i.Name == "Spawn" then
            i:Destroy()
        end
    end

    local _next_3 = next
    local Children, Children_2 = workspace.Spawns:GetChildren()

    for k3, j in _next_3, Children, Children_2 do
        if j.Name ~= "Team1Spawn" then
            if j.Name ~= "Team2Spawn" or LocalPlayer.Team ~= game.Teams["Team 2"] then
                createSpawnFrame(j.Position, j.Orientation, j.Size, _G.enemycolor, "enemy", j, true)
            else
                createSpawnFrame(j.Position, j.Orientation, j.Size, _G.allycolor, "friendly", j, v1)
            end
        elseif LocalPlayer.Team == game.Teams["Team 1"] then
            createSpawnFrame(j.Position, j.Orientation, j.Size, _G.allycolor, "friendly", j, v1)
        elseif j.Name ~= "Team2Spawn" or LocalPlayer.Team ~= game.Teams["Team 2"] then
            createSpawnFrame(j.Position, j.Orientation, j.Size, _G.enemycolor, "enemy", j, true)
        else
            createSpawnFrame(j.Position, j.Orientation, j.Size, _G.allycolor, "friendly", j, v1)
        end
    end

    u376 = spawnLayoutSignature()
end

local u379 = nil
local u380 = nil
local u381 = nil
local u382 = false
local u392 = false
local applyMapData = nil

local function currentMapContainer() -- Line: 469
    local Map = workspace:FindFirstChild("Map")

    if not Map then
        return nil
    end

    local v1 = nil
    local _next = next
    local Children, Children_2 = Map:GetChildren()

    for k, v in _next, Children, Children_2 do
        if not v:IsA("Folder") and not v:IsA("Model") then
            continue
        end

        if v:GetAttribute("MapImage") then
            return v
        end

        v1 = v1 or v
    end

    return v1
end

local function watchAttributes(a1) -- Line: 485; upvalues: u380 (ref), u379 (ref), applyMapData (ref)
    if a1 == u380 then
        return
    end

    if u379 then
        u379:Disconnect()

        u379 = nil
    end

    u380 = a1

    if a1 then
        u379 = a1.AttributeChanged:Connect(function(a1) -- Line: 496; upvalues: applyMapData (upval)
            if a1 == "MapImage" or a1 == "MapScale" or a1 == "MapCentre" then
                applyMapData()
            end
        end)
    end
end

function applyMapData()
    -- Line: 504
    -- upvalues: currentMapContainer (val), u380 (ref), u379 (ref), applyMapData (ref), u381 (ref), MapBG (val)
    -- upvalues: u382 (ref)
    local v1 = currentMapContainer()

    if v1 ~= u380 then
        if u379 then
            u379:Disconnect()

            u379 = nil
        end

        u380 = v1

        if v1 then
            u379 = v1.AttributeChanged:Connect(function(a1) -- Line: 496; upvalues: applyMapData (upval)
                if a1 == "MapImage" or a1 == "MapScale" or a1 == "MapCentre" then
                    applyMapData()
                end
            end)
        end
    end

    if not v1 then
        if u381 then
            u381 = nil
            MapBG.Image = ""
        end

        u382 = false

        return false
    end

    local Attribute = v1:GetAttribute("MapImage")
    local Attribute_2 = v1:GetAttribute("MapScale")
    local Attribute_3 = v1:GetAttribute("MapCentre")

    if Attribute then
        MapBG.Image = Attribute
        u381 = v1
    end

    if type(Attribute_2) == "number" and Attribute_2 > 0 then
        shared.mapScale = Attribute_2
    end

    if typeof(Attribute_3) == "Vector3" then
        shared.mapCentre = Attribute_3
    end

    local v2 = false

    if Attribute ~= nil then
        v2 = false

        if type(Attribute_2) == "number" then
            v2 = false

            if Attribute_2 > 0 then
                v2 = typeof(Attribute_3) == "Vector3"
            end
        end
    end

    return v2
end

local function ensureMapData() -- Line: 537; upvalues: applyMapData (ref), u392 (ref)
    if not applyMapData() and not u392 then
        u392 = true
        task.spawn(function() -- Line: 541; upvalues: applyMapData (upval), u392 (upval)
            while not applyMapData() do
                task.wait(1)
            end

            u392 = false
        end)
    end
end

local function watchMapContainer() -- Line: 549; upvalues: applyMapData (ref), u392 (ref)
    if not applyMapData() then
        if u392 then
            return
        end

        u392 = true
        task.spawn(function() -- Line: 541; upvalues: applyMapData (upval), u392 (upval)
            while not applyMapData() do
                task.wait(1)
            end

            u392 = false
        end)
    end
end

if not applyMapData() and not u392 then
    u392 = true
    task.spawn(function() -- Line: 541; upvalues: applyMapData (ref), u392 (ref)
        while not applyMapData() do
            task.wait(1)
        end

        u392 = false
    end)
end

task.delay(
    3.5,
    function() -- Line: 555; upvalues: clientSetSpawn (val)
        clientSetSpawn()
    end
)

local function updateOrInitMap() -- Line: 559; upvalues: applyMapData (ref), u392 (ref)
    if not applyMapData() then
        if u392 then
            return
        end

        u392 = true
        task.spawn(function() -- Line: 541; upvalues: applyMapData (upval), u392 (upval)
            while not applyMapData() do
                task.wait(1)
            end

            u392 = false
        end)
    end
end

workspace.Map.ChildAdded:Connect(function(a1)
    -- Line: 563
    -- upvalues: applyMapData (ref), u392 (ref), scanResupPoints (val), MapBG (val), clientSetSpawn (val)
    if not applyMapData() and not u392 then
        u392 = true
        task.spawn(function() -- Line: 541; upvalues: applyMapData (upval), u392 (upval)
            while not applyMapData() do
                task.wait(1)
            end

            u392 = false
        end)
    end

    scanResupPoints()

    local _next = next
    local Descendants, Descendants_2 = MapBG:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if v.Name == "Spawn" then
            v:Destroy()
        end
    end

    clientSetSpawn()
end)

workspace.Map.ChildRemoved:Connect(function() -- Line: 575; upvalues: applyMapData (ref), u392 (ref)
    if not applyMapData() then
        if u392 then
            return
        end

        u392 = true
        task.spawn(function() -- Line: 541; upvalues: applyMapData (upval), u392 (upval)
            while not applyMapData() do
                task.wait(1)
            end

            u392 = false
        end)
    end
end)

game.ReplicatedStorage.Intermission.Changed:Connect(function(a1)
    -- Line: 579
    -- upvalues: u265 (ref), zero (ref), u268 (ref), reparentOverlays (val), Frame (val), MapBG (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val), u35 (ref), u34 (val)
    if a1 == true then
        u265 = 1
        zero = Vector2.zero

        if u268 ~= false then
            u268 = false
            reparentOverlays(Frame, MapBG)

            Frame.Visible = false
        end

        Frame.Size = UDim2.new(u265, 0, u265, 0)
        Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
        local v1 = true

        if not (u265 > 1) then
            v1 = ClipsDescendants
        end

        MapBG.ClipsDescendants = v1
        updateGrid()

        for k, v in next, u35 do
            if v.highlight and v.highlight.Parent then
                v.highlight:Destroy()
            end
        end

        u35 = {}
        local _next_2 = next
        local Descendants, Descendants_2 = MapBG:GetDescendants()

        for k2, i in _next_2, Descendants, Descendants_2 do
            if i.Name == "Spawn" then
                i:Destroy()
            end
        end

        for k3, j in next, u34 do
            if j then
                j:Disconnect()
            end
        end
    end
end)

game.ReplicatedStorage.SetSpawn.OnClientEvent:Connect(function(a1) -- Line: 601; upvalues: clientSetSpawn (val)
    shared.tixMultLocal = a1
    clientSetSpawn()

    return nil
end)

;(game.ReplicatedStorage:WaitForChild("updatemap")).OnClientEvent:Connect(function()
    -- Line: 607
    -- upvalues: clientSetSpawn (val)
    clientSetSpawn()
end)

workspace.Spawns.ChildAdded:Connect(function(a1) -- Line: 611; upvalues: clientSetSpawn (val)
    clientSetSpawn()
end)

workspace.Spawns.ChildRemoved:Connect(function(a1) -- Line: 615
    if a1:IsA("Part") and shared.selspawn == a1 then
        shared.selectspawn(nil)
    end
end)

local u474 = {}
task.spawn(function()
    -- Line: 623
    -- upvalues: MapBG (val), spawnLayoutSignature (val), u376 (ref), clientSetSpawn (val)
    while task.wait(1) do
        if game.ReplicatedStorage.Intermission.Value ~= true then
            pcall(function()
                -- Line: 627
                -- upvalues: MapBG (upval), spawnLayoutSignature (upval), u376 (upval), clientSetSpawn (upval)
                local v1 = 0
                local _next = next
                local Descendants, Descendants_2 = MapBG:GetDescendants()

                for k, v in _next, Descendants, Descendants_2 do
                    if v.Name == "Spawn" then
                        v1 = v1 + 1
                    end
                end

                if v1 ~= #workspace.Spawns:GetChildren() or spawnLayoutSignature() ~= u376 then
                    clientSetSpawn()
                end
            end)
        end
    end
end)

local function createAlert(a1, a2) -- Line: 639; upvalues: Debris (val), u268 (ref), Frame (val), MapBG (val)
    local ImageLabel = Instance.new("ImageLabel")
    Debris:AddItem(ImageLabel, 3.5)

    ImageLabel.Size = UDim2.new(0.14, 0, 0.14, 0)
    ImageLabel.Parent = u268 and Frame or MapBG
    ImageLabel.AnchorPoint = Vector2.new(0.5, 1)
    ImageLabel.Position = UDim2.new(a1, 0, a2, 0)

    ;(game:GetService("TweenService")):Create(
        ImageLabel,
        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, 0, false, 0),
        {Size = UDim2.new(0.07, 0, 0.07, 0)}
    ):Play()

    ImageLabel.BackgroundTransparency = 1
    ImageLabel.BorderSizePixel = 0
    ImageLabel.Image = "rbxassetid://9625048386"
    ImageLabel.ImageTransparency = 0.25
    ImageLabel.ImageColor3 = Color3.fromRGB(255, 227, 89)
    ImageLabel.Name = "Alert"

    task.delay(
        3,
        function() -- Line: 654; upvalues: ImageLabel (val)
            (game:GetService("TweenService")):Create(
                ImageLabel,
                TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, 0, false, 0),
                {ImageTransparency = 1}
            ):Play()
        end
    )
end

local function createAlert2(a1, a2) -- Line: 659; upvalues: Debris (val), u268 (ref), Frame (val), MapBG (val)
    local u9 = script:WaitForChild("Alert"):Clone()
    Debris:AddItem(u9, 3.5)

    u9.Size = UDim2.new(0.08, 0, 0.08, 0)
    u9.Parent = u268 and Frame or MapBG
    u9.AnchorPoint = Vector2.new(0.5, 1)
    u9.Position = UDim2.new(a1, 0, a2, 0)
    u9.BackgroundTransparency = 1
    u9.BorderSizePixel = 0
    u9.Image = "rbxassetid://4400700924"
    u9.ImageTransparency = 0.25
    u9.Rotation = 180
    u9.ImageColor3 = game.ReplicatedStorage.pingcolor.Value
    u9.Name = "Alert"

    task.delay(
        4,
        function() -- Line: 674; upvalues: u9 (val)
            (game:GetService("TweenService")):Create(
                u9,
                TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, 0, false, 0),
                {ImageTransparency = 1}
            ):Play()
        end
    )

    return u9
end

local MapRemote = game.ReplicatedStorage.MapRemote
local u490 = true

local function getNormalizedClickOffset(a1, a2) -- Line: 684
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = (a2.X - AbsolutePosition.X) / AbsoluteSize.X
    local v2 = (a2.Y - AbsolutePosition.Y) / AbsoluteSize.Y
    v1 = math.clamp(v1, 0, 1)
    v2 = math.clamp(v2, 0, 1)

    return Vector2.new(v1, v2)
end

UserInputService.InputChanged:Connect(function(a1, a2)
    -- Line: 697
    -- upvalues: u265 (ref), MapBG (val), zero (ref), u268 (ref), reparentOverlays (val), Frame (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val)
    if a2 or a1.UserInputType ~= Enum.UserInputType.MouseWheel or not shared.overMap then
        return
    end

    local Z = a1.Position.Z

    if Z == 0 then
        return
    end

    local v1 = u265
    local v2 = math.clamp(v1 * (if not (Z > 0) then 0.8695652173913044 else 1.15), 1, 4)

    if v2 == v1 then
        return
    end

    u265 = v2
    local Position = a1.Position
    local AbsolutePosition = MapBG.AbsolutePosition
    local AbsoluteSize = MapBG.AbsoluteSize
    local v3 = (Position.X - AbsolutePosition.X) / AbsoluteSize.X
    local v4 = (Position.Y - AbsolutePosition.Y) / AbsoluteSize.Y
    v3 = math.clamp(v3, 0, 1)
    v4 = math.clamp(v4, 0, 1)
    local v5 = Vector2.new(v3, v4)
    local v6 = Vector2.new(v5.X - (v5.X - zero.X) * v2 / v1, v5.Y - (v5.Y - zero.Y) * v2 / v1)
    zero = Vector2.new(math.clamp(v6.X, 1 - v2, 0), (math.clamp(v6.Y, 1 - v2, 0)))
    v6 = zero
    zero = Vector2.new(math.clamp(v6.X, 1 - v2, 0), (math.clamp(v6.Y, 1 - v2, 0)))
    local v7 = v2 > 1

    if v7 ~= u268 then
        u268 = v7

        if not v7 then
            reparentOverlays(Frame, MapBG)

            Frame.Visible = false
        else
            reparentOverlays(MapBG, Frame)

            Frame.Visible = true
        end
    end

    Frame.Size = UDim2.new(u265, 0, u265, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    v6 = true

    if not (u265 > 1) then
        v6 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v6
    updateGrid()
end)

local u502 = false

local function v2(a1) -- Line: 724; upvalues: MapBG (val)
    if not MapBG.Visible then
        return false
    end

    local AbsolutePosition = MapBG.AbsolutePosition
    local AbsoluteSize = MapBG.AbsoluteSize
    local v1 = false

    if AbsolutePosition.X <= a1.X then
        v1 = false

        if a1.X <= AbsolutePosition.X + AbsoluteSize.X then
            v1 = false

            if AbsolutePosition.Y <= a1.Y then
                v1 = a1.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v1
end

UserInputService.InputEnded:Connect(function(a1) -- Line: 730; upvalues: u502 (ref)
    local UserInputType = a1.UserInputType

    if UserInputType == Enum.UserInputType.MouseButton1
        or UserInputType == Enum.UserInputType.MouseButton2 then
        u502 = false
        shared.mapDragging = false
    end
end)

UserInputService.InputChanged:Connect(function(a1)
    -- Line: 738
    -- upvalues: u265 (ref), u502 (ref), UserInputService (val), MapBG (val), LocalPlayer (val), zero (ref), Frame (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val)
    if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
        return
    end

    if u265 <= 1 then
        u502 = false
        shared.mapDragging = false

        return
    end

    local v1 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
    local v2 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)

    if not u502 then
        local v3
        local Position = a1.Position

        if MapBG.Visible then
            local AbsolutePosition = MapBG.AbsolutePosition
            local AbsoluteSize = MapBG.AbsoluteSize
            v3 = false

            if AbsolutePosition.X <= Position.X then
                v3 = false

                if Position.X <= AbsolutePosition.X + AbsoluteSize.X then
                    v3 = false

                    if AbsolutePosition.Y <= Position.Y then
                        v3 = Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                    end
                end
            end
        else
            v3 = false
        end

        if v3 then
            if v1 then
                u502 = true
            elseif v2 then
                v3 = true

                if workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) == nil then
                    local Character = LocalPlayer.Character
                    v3 = false

                    if Character ~= nil then
                        v3 = false

                        if Character.Parent ~= nil then
                            v3 = Character:GetAttribute("OnFoot") == true
                        end
                    end
                end

                if not v3 then
                    u502 = true
                end
            end
        end
    end

    if not u502 then
        return
    end

    if not v1 and not v2 then
        u502 = false
        shared.mapDragging = false

        return
    end

    shared.mapDragging = true
    local AbsoluteSize_2 = MapBG.AbsoluteSize

    if not (AbsoluteSize_2.X <= 0) and not (AbsoluteSize_2.Y <= 0) then
        local v4 = Vector2.new(zero.X + a1.Delta.X / AbsoluteSize_2.X * 2, zero.Y + a1.Delta.Y / AbsoluteSize_2.Y * 2)
        local v5 = u265
        zero = Vector2.new(math.clamp(v4.X, 1 - v5, 0), (math.clamp(v4.Y, 1 - v5, 0)))
        Frame.Size = UDim2.new(u265, 0, u265, 0)
        Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
        v4 = true

        if not (u265 > 1) then
            v4 = ClipsDescendants
        end

        MapBG.ClipsDescendants = v4
        updateGrid()
    end
end)

;(game:GetService("RunService")).Heartbeat:Connect(function()
    -- Line: 771
    -- upvalues: u265 (ref), reparentOverlays (val), MapBG (val), Frame (val), zero (ref), ClipsDescendants (val)
    -- upvalues: updateGrid (val)
    if u265 <= 1 then
        return
    end

    reparentOverlays(MapBG, Frame)

    Frame.Size = UDim2.new(u265, 0, u265, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    local v1 = true

    if not (u265 > 1) then
        v1 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v1
    updateGrid()
end)

local u525 = nil
MapBG.InputBegan:Connect(function(a1, a2)
    -- Line: 780
    -- upvalues: LocalPlayer (val), u490 (ref), MapBG (val), zero (ref), u265 (ref), MapRemote (val), u525 (ref)
    local v1, v2

    if not workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
        or a2
        or a1.UserInputState ~= Enum.UserInputState.Begin then
        return
    end

    if a1.UserInputType == Enum.UserInputType.MouseButton1 and u490 then
        u490 = false
        local Position = a1.Position
        local AbsolutePosition = MapBG.AbsolutePosition
        local AbsoluteSize = MapBG.AbsoluteSize
        v1 = (Position.X - AbsolutePosition.X) / AbsoluteSize.X
        v2 = (Position.Y - AbsolutePosition.Y) / AbsoluteSize.Y
        v1 = math.clamp(v1, 0, 1)
        v2 = math.clamp(v2, 0, 1)
        local v3 = Vector2.new(v1, v2)
        local v4 = Vector2.new((v3.X - zero.X) / u265, (v3.Y - zero.Y) / u265)
        local v5 = Vector2.new(math.clamp(v4.X, 0, 1), (math.clamp(v4.Y, 0, 1)))

        MapRemote:FireServer(math.random(), v5.X, v5.Y)
        task.wait(2.1)

        u490 = true

        return
    end

    if a1.UserInputType == Enum.UserInputType.Touch then
        local Position_2 = a1.Position
        local AbsolutePosition_2 = MapBG.AbsolutePosition
        local AbsoluteSize_2 = MapBG.AbsoluteSize
        v1 = (Position_2.X - AbsolutePosition_2.X) / AbsoluteSize_2.X
        v2 = (Position_2.Y - AbsolutePosition_2.Y) / AbsoluteSize_2.Y
        v1 = math.clamp(v1, 0, 1)
        v2 = math.clamp(v2, 0, 1)
        u525 = Vector2.new(v1, v2)
    end
end)

MapBG.InputEnded:Connect(function(a1, a2)
    -- Line: 797
    -- upvalues: LocalPlayer (val), u525 (ref), u490 (ref), MapBG (val), zero (ref), u265 (ref), MapRemote (val)
    if not workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
        or a2
        or a1.UserInputType ~= Enum.UserInputType.Touch
        or a1.UserInputState ~= Enum.UserInputState.End
        or not u525
        or not u490 then
        return
    end

    local Position = a1.Position
    local AbsolutePosition = MapBG.AbsolutePosition
    local AbsoluteSize = MapBG.AbsoluteSize
    local v1 = (Position.X - AbsolutePosition.X) / AbsoluteSize.X
    local v2 = (Position.Y - AbsolutePosition.Y) / AbsoluteSize.Y
    v1 = math.clamp(v1, 0, 1)
    v2 = math.clamp(v2, 0, 1)
    local v3 = Vector2.new(v1, v2)
    local v4 = math.abs(u525.X - v3.X)

    if v4 < 0.05 then
        v4 = math.abs(u525.Y - v3.Y)

        if v4 < 0.05 then
            u490 = false
            local v5 = Vector2.new((v3.X - zero.X) / u265, (v3.Y - zero.Y) / u265)
            v4 = Vector2.new(math.clamp(v5.X, 0, 1), (math.clamp(v5.Y, 0, 1)))

            MapRemote:FireServer(math.random(), v4.X, v4.Y)
            task.wait(2.1)

            u490 = true
        end
    end

    u525 = nil
end)

MapBG.MouseEnter:Connect(function() -- Line: 816
    shared.overMap = true
end)

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 820
    if Enum.KeyCode.Escape == a1.KeyCode then
        shared.overMap = false
    end
end)

MapBG.MouseLeave:Connect(function() -- Line: 826
    shared.overMap = false
end)

MapRemote.OnClientEvent:Connect(function(a1, a2) -- Line: 830; upvalues: Debris (val), createAlert (val)
    local MapAlert = game.ReplicatedStorage.MapAlert
    local v1 = MapAlert:Clone()
    v1.Parent = workspace.Projectiles
    v1.Playing = true

    Debris:AddItem(v1, MapAlert.TimeLength)
    createAlert(a1, a2)
end)

;(game.ReplicatedStorage:WaitForChild("teamping")).OnClientEvent:Connect(function(a1, a2)
    -- Line: 839
    -- upvalues: Debris (val), applyMapData (ref), u392 (ref), createAlert2 (val)
    local MapAlert2 = game.ReplicatedStorage.MapAlert2
    local v1 = MapAlert2:Clone()
    v1.Parent = workspace.Projectiles
    v1.Playing = true

    Debris:AddItem(v1, MapAlert2.TimeLength)

    local mapCentre = shared.mapCentre
    local mapScale = shared.mapScale

    if typeof(mapCentre) == "Vector3" and type(mapScale) == "number" and not (mapScale <= 0) then
        local v2 = 0.5 + (a2.X - mapCentre.X) / mapScale
        local v3 = 0.5 + (a2.Z - mapCentre.Z) / mapScale

        createAlert2(math.clamp(v2, 0, 1), (math.clamp(v3, 0, 1)))

        v3 = Instance.new("Attachment", workspace.Terrain)
        v2 = Instance.new("BillboardGui", v3)
        v2.AlwaysOnTop = true
        v2.Size = UDim2.new(0, 35, 0, 70)
        v2.ClipsDescendants = false
        v1 = script:WaitForChild("pingtl"):Clone()
        v1.Parent = v2
        v1.TextColor3 = game.ReplicatedStorage.pingcolor.Value
        v1.Text = a1.DisplayName
        v1 = script.Alert:Clone()
        v1.SizeConstraint = Enum.SizeConstraint.RelativeXX
        v1.Size = UDim2.new(1, 0, 1, 0)
        v1.Name = "yoohonkV"
        v1.ImageColor3 = game.ReplicatedStorage.pingcolor.Value
        v3.WorldPosition = a2

        v1:SetAttribute("OrigColor", v1.ImageColor3)

        v1.Name = "ping"
        v1.Parent = v2
        v1.Position = UDim2.new(0.5, 0, 0.5, 0)
        v1.ImageTransparency = 0.1

        Debris:AddItem(v3, 4.5)

        return
    end

    if not applyMapData() then
        if u392 then
            return
        end

        u392 = true
        task.spawn(function() -- Line: 541; upvalues: applyMapData (upval), u392 (upval)
            while not applyMapData() do
                task.wait(1)
            end

            u392 = false
        end)
    end
end)

local u567 = {}

local function v3() -- Line: 891; upvalues: u567 (val)
    for k, v in next, u567 do
        v.used = false
    end
end

local function acquireMarker(a1, a2) -- Line: 897; upvalues: u567 (val), u268 (ref), Frame (val), MapBG (val)
    local v1 = u567[a1]

    if v1 then
        if v1.template == a2 and v1.inst.Parent then
            v1.used = true
            return v1.inst
        end

        if v1.inst.Parent then
            v1.inst:Destroy()
        end
    end

    v1 = a2:Clone()
    v1.Parent = u268 and Frame or MapBG
    u567[a1] = {used = true, inst = v1, template = a2}

    return v1
end

local function endFrame() -- Line: 915; upvalues: u567 (val)
    local _next = next
    local v1 = nil

    for k, v in _next, u567, v1 do
        if not v.used then
            if v.inst.Parent then
                v.inst:Destroy()
            end

            u567[k] = nil
        end
    end
end

local function createMarker(a1, a2) -- Line: 926; upvalues: acquireMarker (val)
    return (acquireMarker(a1, a2 and game.ReplicatedStorage.LastRemainingIcon or not (a1:GetAttribute("Dead") ~= true) and game.ReplicatedStorage.DeadIcon or game.ReplicatedStorage.NormalIcon))
end

local function createOwnDroneMarker(a1) -- Line: 931; upvalues: acquireMarker (val)
    return (acquireMarker(a1, game.ReplicatedStorage.OwnDroneIcon))
end

local function createFriendlyDroneMarker(a1) -- Line: 935; upvalues: acquireMarker (val)
    return (acquireMarker(a1, game.ReplicatedStorage.FriendlyDroneIcon))
end

local function createView() -- Line: 939; upvalues: u268 (ref), Frame (val), MapBG (val)
    local v1 = Instance.new("Frame", u268 and Frame or MapBG)
    v1.Name = "ViewThing"

    v1:SetAttribute("tone", "skip")

    v1.Size = UDim2.new(0.3, 0, 0.3, 0)
    v1.Position = UDim2.new(0.5, 0, 0.5, 0)
    v1.BackgroundTransparency = 1
    v1.BorderSizePixel = 0
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    local v2 = Instance.new("CanvasGroup", v1)
    v2.Name = "Left"
    v2.Size = UDim2.new(0.5, 0, 1, 0)
    v2.BackgroundTransparency = 1
    v2.ClipsDescendants = true
    local v3 = Instance.new("ImageLabel", v2)
    v3.ImageTransparency = 0
    v3.BackgroundTransparency = 1
    v3.Size = UDim2.new(2, 0, 1, 0)
    v3.Image = "rbxassetid://14641538102"
    v2 = Instance.new("UIGradient", v3)
    v2.Rotation = 180
    v2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.4999, 0),
        NumberSequenceKeypoint.new(0.5001, 1),
        (NumberSequenceKeypoint.new(1, 1)),
    })

    return v1, v2
end

function generateUniqueIdentifierMinMax(a1) -- Line: 969
    local v1 = (#a1.Name) ^ 1.742
    local v2 = v1 * (tick() - 10)
    local v3 = v1 * (tick() + 10)

    return v1 * tick(), v2, v3
end

function generateUniqueIdentifier(a1) -- Line: 977
    return (#a1.Name) ^ 1.742 * tick()
end

local CollectionService = game:GetService("CollectionService")
local TextLabel = Instance.new("TextLabel")
TextLabel.Name = "RefuelIcon"
TextLabel.BackgroundTransparency = 1
TextLabel.BorderSizePixel = 0
TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
TextLabel.SizeConstraint = Enum.SizeConstraint.RelativeXX
TextLabel.Size = UDim2.new(0.05, 0, 0.05, 0)
TextLabel.Text = "H"
TextLabel.TextScaled = true
TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
TextLabel.TextStrokeTransparency = 0.7
TextLabel.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
local u619 = nil
local u620 = 1
local u621 = false
local u622 = false
local u623 = {}

local function botOwner(a1) -- Line: 1019; upvalues: u623 (val)
    local Attribute = a1:GetAttribute("team")
    local v1 = Attribute and game.Teams:FindFirstChild(Attribute)

    if not v1 then
        return nil
    end

    local v2 = u623[v1]

    if not v2 then
        u623[v1] = {Team = v1}
    end

    return v2
end

task.defer(function()
    -- Line: 1032
    -- upvalues: createView (val), u619 (ref), LocalPlayer (val), u567 (val), u306 (ref), u305 (ref), applyMapData (ref)
    -- upvalues: u392 (ref), u325 (val), acquireMarker (val), ImageLabel_2 (val), CollectionService (val)
    -- upvalues: TextLabel (val), u337 (val), u620 (ref), u621 (ref), u622 (ref), botOwner (val), u474 (ref), u78 (val)
    -- upvalues: Notifications (val), u45 (val), u265 (ref), zero (ref), u35 (ref), Players (val), endFrame (val)
    local u1, u2 = createView()

    while task.wait(0.03333333333333333) do
        debug.profilebegin("Minimap")

        task.defer(function()
            -- Line: 1036
            -- upvalues: u619 (upval), LocalPlayer (upval), u1 (val), u567 (upval), u306 (upval), u305 (upval)
            -- upvalues: applyMapData (upval), u392 (upval), u325 (upval), acquireMarker (upval), ImageLabel_2 (upval)
            -- upvalues: CollectionService (upval), TextLabel (upval), u337 (upval), u620 (upval), u621 (upval)
            -- upvalues: u622 (upval), botOwner (upval), u474 (upval), u78 (upval), Notifications (upval), u45 (upval)
            -- upvalues: u265 (upval), zero (upval), u2 (val), u35 (upval), Players (upval), endFrame (upval)
            local Children_5, Children_6, DeadIcon, DeadIcon_2, DeadIcon_3, DeadIcon_4, Highlight, HullNode,
                HullNode_2, LastRemainingIcon, Magnitude, Magnitude_2, New, Position_5, Position_6, Vehicles_2,
                _next_7, highlight, spawn_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15

            if not u619 or 1 < tick() - u619 then
                u619 = tick()

                if workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) then
                    u1.Visible = true
                else
                    u1.Visible = false
                end
            end

            for k, v in next, u567 do
                v.used = false
            end

            local mapCentre = shared.mapCentre
            local mapScale = shared.mapScale

            if typeof(mapCentre) ~= "Vector3" or type(mapScale) ~= "number" then
                mapCentre = u306
                mapScale = u305

                if not applyMapData() and not u392 then
                    u392 = true
                    task.spawn(function() -- Line: 541; upvalues: applyMapData (upval), u392 (upval)
                        while not applyMapData() do
                            task.wait(1)
                        end

                        u392 = false
                    end)
                end
            elseif not (mapScale <= 0) then
                u306 = mapCentre
                u305 = mapScale
            else
                mapCentre = u306
                mapScale = u305

                if not applyMapData() and not u392 then
                    u392 = true
                    task.spawn(function() -- Line: 541; upvalues: applyMapData (upval), u392 (upval)
                        while not applyMapData() do
                            task.wait(1)
                        end

                        u392 = false
                    end)
                end
            end

            local _next_2 = next
            local v16 = nil

            for k2, i in _next_2, u325, v16 do
                if i.Parent then
                    Position_6 = i:IsA("BasePart") and i.Position or i:GetPivot().Position
                    v14 = acquireMarker(i, ImageLabel_2)
                    v15 = 0.5 + (Position_6.X - mapCentre.X) / mapScale
                    v1 = 0.5 + (Position_6.Z - mapCentre.Z) / mapScale
                    v14.Position = UDim2.new(math.clamp(v15, 0, 1), 0, math.clamp(v1, 0, 1), 0)
                end
            end

            local _next_3 = next
            local Tagged, Tagged_2 = CollectionService:GetTagged("refuel")

            for k3, j in _next_3, Tagged, Tagged_2 do
                if j.Parent then
                    if j:IsA("BasePart") or j:IsA("Model") then
                        Position_5 = j:IsA("BasePart") and j.Position or j:GetPivot().Position
                        v14 = acquireMarker(j, TextLabel)
                        v15 = 0.5 + (Position_5.X - mapCentre.X) / mapScale
                        v1 = 0.5 + (Position_5.Z - mapCentre.Z) / mapScale
                        v14.Position = UDim2.new(math.clamp(v15, 0, 1), 0, math.clamp(v1, 0, 1), 0)
                    end
                end
            end

            local v17 = {}

            for k4, k5 in pairs(workspace.Challenges:GetChildren()) do
                if u337[k5.Name] then
                    if k5.Name == "mortars" then
                        for k8, i5 in pairs(k5:GetChildren()) do
                            if i5:IsA("Model") and i5.PrimaryPart then
                                table.insert(
                                    v17,
                                    {
                                        obj = i5,
                                        img = u337[k5.Name][1],
                                        col = u337[k5.Name][2],
                                    }
                                )
                            end
                        end
                    elseif k5.Name == "defusal" then
                        for k6, n in pairs(k5:GetChildren()) do
                            for k7, m in pairs(n:GetChildren()) do
                                if m:IsA("Model") and m.PrimaryPart then
                                    table.insert(
                                        v17,
                                        {
                                            obj = m,
                                            img = u337[k5.Name][1],
                                            col = u337[k5.Name][2],
                                        }
                                    )
                                end
                            end
                        end
                    end
                end
            end

            for k9, i6 in pairs(v17) do
                if i6.img then
                    v14 = acquireMarker(i6.obj, game.ReplicatedStorage.NormalIcon)
                    v14.Image = i6.img
                    v14.ImageColor3 = i6.col
                    v14.Size = UDim2.new(0.125, 0, 0.125, 0)
                    v14.ZIndex = 2
                    v15 = 0.5
                        + (i6.obj.PrimaryPart.Position.X - mapCentre.X) / mapScale
                    v1 = 0.5
                        + (i6.obj.PrimaryPart.Position.Z - mapCentre.Z) / mapScale
                    v14.Position = UDim2.new(math.clamp(v15, 0, 1), 0, math.clamp(v1, 0, 1), 0)
                end
            end

            local v18 = 0
            local Attribute = workspace:GetAttribute("wave_abs")
            v16 = (workspace:GetAttribute("waves_total") or (1 / 0)) <= Attribute

            if (workspace:GetAttribute("wave_abs")) ~= u620 then
                u621 = false
                u620 = workspace:GetAttribute("wave_abs")
                u622 = false
            end

            local v19 = 0
            local _next_4 = next
            local Children, Children_2 = workspace.Vehicles:GetChildren()

            for k10, i7 in _next_4, Children, Children_2 do
                if i7:FindFirstChild("HullNode")
                    and i7:GetAttribute("BOT")
                    and not i7:GetAttribute("Dead")
                    and (i7:GetAttribute("spawned_wave")) == workspace:GetAttribute("wave_abs")
                    and game.Teams[i7:GetAttribute("team")] ~= LocalPlayer.Team then
                    v19 = v19 + 1
                end
            end

            local v20 = math.min(if (workspace:GetAttribute("challenge_mode") or ""):lower() ~= "insane" then 4 else 2, v19)
            local Team = LocalPlayer.Team
                and (string.gsub(LocalPlayer.Team.Name, " ", "")) .. "Spawn"
            local _next_5 = next
            local Children_3, Children_4 = workspace.Vehicles:GetChildren()

            for k11, i8 in _next_5, Children_3, Children_4 do
                HullNode_2 = i8:FindFirstChild("HullNode")

                if HullNode_2 then
                    if (if not i8:GetAttribute("BOT") then game.Players:FindFirstChild((HullNode_2:GetAttribute("Owner"))) else botOwner(i8)).Team
                            ~= LocalPlayer.Team
                        and _G.current_timer
                        and _G.current_timer <= 15
                        and i8:GetAttribute("BOT")
                        and not i8:GetAttribute("Dead") then
                        if v16 then
                            v18 = v18 + 1
                            LastRemainingIcon = game.ReplicatedStorage.LastRemainingIcon
                                or not (i8:GetAttribute("Dead") ~= true)
                                    and game.ReplicatedStorage.DeadIcon
                                    or game.ReplicatedStorage.NormalIcon
                            v4 = acquireMarker(i8, LastRemainingIcon)
                            v5 = 0.5 + (HullNode_2.Position.X - mapCentre.X) / mapScale
                            v6 = 0.5 + (HullNode_2.Position.Z - mapCentre.Z) / mapScale
                            v4.Position = UDim2.new(math.clamp(v5, 0, 1), 0, math.clamp(v6, 0, 1), 0)
                            v4.ImageColor3 = Color3.fromRGB(255, 74, 74)

                            if not u622 then
                                for k12, i9 in pairs(u474) do
                                    i9:Destroy()
                                end

                                u474 = {}
                                u622 = true

                                if v20 > 0 and not v16 then
                                    New = u78.New
                                    v8 = ("%* enemy force%* from this wave have been revealed on the map!"):format(v20, if not (v20 > 1) then "" else "s")
                                    v10 = {TextColor3 = Color3.fromRGB(255, 74, 74)}

                                    New(Notifications, v8, true, v10)
                                end
                            end

                            if not v16
                                and not i8:FindFirstChild("lrh")
                                and not workspace:GetAttribute("dont_highlight") then
                                Highlight = Instance.new("Highlight")
                                Highlight.Name = "lrh"
                                Highlight.Parent = i8
                                Highlight.FillColor = Color3.fromRGB(140, 41, 41)
                                Highlight.OutlineColor = Color3.fromRGB(74, 0, 0)
                                Highlight.OutlineTransparency = 0.5
                                Highlight.FillTransparency = 0.8

                                table.insert(u474, Highlight)
                            end

                            v4.ZIndex = 3
                        elseif (i8:GetAttribute("spawned_wave")) == workspace:GetAttribute("wave_abs")
                            and v18 < v17 then
                            v18 = v18 + 1
                            LastRemainingIcon = game.ReplicatedStorage.LastRemainingIcon
                                or not (i8:GetAttribute("Dead") ~= true)
                                    and game.ReplicatedStorage.DeadIcon
                                    or game.ReplicatedStorage.NormalIcon
                            v4 = acquireMarker(i8, LastRemainingIcon)
                            v5 = 0.5 + (HullNode_2.Position.X - mapCentre.X) / mapScale
                            v6 = 0.5 + (HullNode_2.Position.Z - mapCentre.Z) / mapScale
                            v4.Position = UDim2.new(math.clamp(v5, 0, 1), 0, math.clamp(v6, 0, 1), 0)
                            v4.ImageColor3 = Color3.fromRGB(255, 74, 74)

                            if not u622 then
                                for k13, i10 in pairs(u474) do
                                    i10:Destroy()
                                end

                                u474 = {}
                                u622 = true

                                if v20 > 0 and not v16 then
                                    New = u78.New
                                    v8 = ("%* enemy force%* from this wave have been revealed on the map!"):format(v20, if not (v20 > 1) then "" else "s")
                                    v10 = {TextColor3 = Color3.fromRGB(255, 74, 74)}

                                    New(Notifications, v8, true, v10)
                                end
                            end

                            if not v16
                                and not i8:FindFirstChild("lrh")
                                and not workspace:GetAttribute("dont_highlight") then
                                Highlight = Instance.new("Highlight")
                                Highlight.Name = "lrh"
                                Highlight.Parent = i8
                                Highlight.FillColor = Color3.fromRGB(140, 41, 41)
                                Highlight.OutlineColor = Color3.fromRGB(74, 0, 0)
                                Highlight.OutlineTransparency = 0.5
                                Highlight.FillTransparency = 0.8

                                table.insert(u474, Highlight)
                            end

                            v4.ZIndex = 3
                        end
                    end

                    if not v3 then
                        v4 = u35[i8]

                        if not v4 then
                            _next_7 = next
                            Children_5, Children_6 = workspace.Spawns:GetChildren()

                            for k14, i11 in _next_7, Children_5, Children_6 do
                                if i11.Name == Team then
                                    Magnitude_2 = (i11.Position - i8.HullNode.Position).Magnitude
                                    v11 = math.max(i11.Size.X, i11.Size.Y) * 6

                                    if Magnitude_2 < math.clamp(v11, 0, 600)
                                        and not workspace:GetAttribute("tm")
                                        and not workspace:GetAttribute("dont_highlight") then
                                        v11 = Instance.new("Highlight", i8)
                                        v11.FillTransparency = 0.8
                                        v11.OutlineTransparency = 1

                                        if i8:GetAttribute("Dead") then
                                            v11.FillColor = Color3.fromRGB(50, 50, 50)
                                        end

                                        v11.Name = "hl_"
                                        v11.DepthMode = Enum.HighlightDepthMode.Occluded
                                        u35[i8] = {spawn = i11, highlight = v11}
                                        DeadIcon_4 = not (i8:GetAttribute("Dead") ~= true)
                                            and game.ReplicatedStorage.DeadIcon
                                            or game.ReplicatedStorage.NormalIcon
                                        v11 = acquireMarker(i8, DeadIcon_4)
                                        v12 = 0.5
                                            + (HullNode_2.Position.X - mapCentre.X) / mapScale
                                        v13 = 0.5
                                            + (HullNode_2.Position.Z - mapCentre.Z) / mapScale
                                        v11.Position = UDim2.new(math.clamp(v12, 0, 1), 0, math.clamp(v13, 0, 1), 0)

                                        if i8:GetAttribute("Dead") ~= true then
                                            v11.Rotation = 180 - HullNode_2.Orientation.Y
                                        end

                                        v11.ImageColor3 = _G.enemycolor
                                        break
                                    end
                                end
                            end
                        else
                            spawn_2 = v4.spawn
                            highlight = v4.highlight
                            Magnitude = (spawn_2.Position - i8.HullNode.Position).Magnitude
                            v8 = math.max(spawn_2.Size.X, spawn_2.Size.Y) * 6

                            if math.clamp(v8, 0, 600) <= Magnitude then
                                if highlight and highlight.Parent then
                                    highlight:Destroy()
                                end

                                u35[i8] = nil
                            elseif not workspace:GetAttribute("tm") then
                                DeadIcon_3 = not (i8:GetAttribute("Dead") ~= true)
                                    and game.ReplicatedStorage.DeadIcon
                                    or game.ReplicatedStorage.NormalIcon
                                v5 = acquireMarker(i8, DeadIcon_3)
                                v8 = 0.5 + (HullNode_2.Position.X - mapCentre.X) / mapScale
                                v9 = 0.5 + (HullNode_2.Position.Z - mapCentre.Z) / mapScale
                                v5.Position = UDim2.new(math.clamp(v8, 0, 1), 0, math.clamp(v9, 0, 1), 0)

                                if i8:GetAttribute("Dead") ~= true then
                                    v5.Rotation = 180 - HullNode_2.Orientation.Y
                                end

                                v5.ImageColor3 = _G.enemycolor

                                if highlight and highlight.Parent then
                                    v10 = i8:GetAttribute("Dead") and Color3.fromRGB(50, 50, 50)
                                        or Color3.fromRGB(255, 0, 0)
                                    highlight.FillColor = v10
                                end
                            else
                                if highlight and highlight.Parent then
                                    highlight:Destroy()
                                end

                                u35[i8] = nil
                            end
                        end
                    elseif v3.Team ~= LocalPlayer.Team then
                        v4 = u35[i8]

                        if not v4 then
                            _next_7 = next
                            Children_5, Children_6 = workspace.Spawns:GetChildren()

                            for k15, i12 in _next_7, Children_5, Children_6 do
                                if i12.Name == Team then
                                    Magnitude_2 = (i12.Position - i8.HullNode.Position).Magnitude
                                    v11 = math.max(i12.Size.X, i12.Size.Y) * 6

                                    if Magnitude_2 < math.clamp(v11, 0, 600)
                                        and not workspace:GetAttribute("tm")
                                        and not workspace:GetAttribute("dont_highlight") then
                                        v11 = Instance.new("Highlight", i8)
                                        v11.FillTransparency = 0.8
                                        v11.OutlineTransparency = 1

                                        if i8:GetAttribute("Dead") then
                                            v11.FillColor = Color3.fromRGB(50, 50, 50)
                                        end

                                        v11.Name = "hl_"
                                        v11.DepthMode = Enum.HighlightDepthMode.Occluded
                                        u35[i8] = {spawn = i12, highlight = v11}
                                        DeadIcon_4 = not (i8:GetAttribute("Dead") ~= true)
                                            and game.ReplicatedStorage.DeadIcon
                                            or game.ReplicatedStorage.NormalIcon
                                        v11 = acquireMarker(i8, DeadIcon_4)
                                        v12 = 0.5
                                            + (HullNode_2.Position.X - mapCentre.X) / mapScale
                                        v13 = 0.5
                                            + (HullNode_2.Position.Z - mapCentre.Z) / mapScale
                                        v11.Position = UDim2.new(math.clamp(v12, 0, 1), 0, math.clamp(v13, 0, 1), 0)

                                        if i8:GetAttribute("Dead") ~= true then
                                            v11.Rotation = 180 - HullNode_2.Orientation.Y
                                        end

                                        v11.ImageColor3 = _G.enemycolor
                                        break
                                    end
                                end
                            end
                        else
                            spawn_2 = v4.spawn
                            highlight = v4.highlight
                            Magnitude = (spawn_2.Position - i8.HullNode.Position).Magnitude
                            v8 = math.max(spawn_2.Size.X, spawn_2.Size.Y) * 6

                            if math.clamp(v8, 0, 600) <= Magnitude then
                                if highlight and highlight.Parent then
                                    highlight:Destroy()
                                end

                                u35[i8] = nil
                            elseif not workspace:GetAttribute("tm") then
                                DeadIcon_3 = not (i8:GetAttribute("Dead") ~= true)
                                    and game.ReplicatedStorage.DeadIcon
                                    or game.ReplicatedStorage.NormalIcon
                                v5 = acquireMarker(i8, DeadIcon_3)
                                v8 = 0.5 + (HullNode_2.Position.X - mapCentre.X) / mapScale
                                v9 = 0.5 + (HullNode_2.Position.Z - mapCentre.Z) / mapScale
                                v5.Position = UDim2.new(math.clamp(v8, 0, 1), 0, math.clamp(v9, 0, 1), 0)

                                if i8:GetAttribute("Dead") ~= true then
                                    v5.Rotation = 180 - HullNode_2.Orientation.Y
                                end

                                v5.ImageColor3 = _G.enemycolor

                                if highlight and highlight.Parent then
                                    v10 = i8:GetAttribute("Dead") and Color3.fromRGB(50, 50, 50)
                                        or Color3.fromRGB(255, 0, 0)
                                    highlight.FillColor = v10
                                end
                            else
                                if highlight and highlight.Parent then
                                    highlight:Destroy()
                                end

                                u35[i8] = nil
                            end
                        end
                    else
                        DeadIcon_2 = not (i8:GetAttribute("Dead") ~= true)
                            and game.ReplicatedStorage.DeadIcon
                            or game.ReplicatedStorage.NormalIcon
                        v4 = acquireMarker(i8, DeadIcon_2)
                        v5 = 0.5 + (HullNode_2.Position.X - mapCentre.X) / mapScale
                        v6 = 0.5 + (HullNode_2.Position.Z - mapCentre.Z) / mapScale
                        v4.Position = UDim2.new(math.clamp(v5, 0, 1), 0, math.clamp(v6, 0, 1), 0)

                        if i8:GetAttribute("Dead") ~= true then
                            v4.Rotation = 180 - HullNode_2.Orientation.Y
                        end

                        if v3 ~= LocalPlayer then
                            v4.ImageColor3 = _G.allycolor
                        else
                            v4.ImageColor3 = u45
                            _, v7 = workspace.CurrentCamera.CFrame:ToOrientation()
                            v8 = math.max(workspace.CurrentCamera.FieldOfView, 5)
                            u1.Rotation = 180 - v8 - math.deg(v7)
                            v9 = 0.5 + (HullNode_2.Position.X - mapCentre.X) / mapScale
                            v10 = 0.5 + (HullNode_2.Position.Z - mapCentre.Z) / mapScale
                            u1.Position = UDim2.new(math.clamp(v9, 0, 1), 0, math.clamp(v10, 0, 1), 0)

                            if not (u265 <= 1) then
                                v10 = zero.X + u1.Position.X.Scale * u265
                                v9 = zero.Y + u1.Position.Y.Scale * u265
                                v12 = false

                                if v10 >= 0 then
                                    v12 = false

                                    if v10 <= 1 then
                                        v12 = false

                                        if v9 >= 0 then
                                            v12 = v9 <= 1
                                        end
                                    end
                                end
                            else
                                v12 = true
                            end

                            u1.Visible = v12
                            u2.Rotation = math.clamp(v8 * 2 + 180, 180, 360)
                        end
                    end
                end
            end

            if _G.drone and _G.drone.PrimaryPart then
                local drone = _G.drone
                v20 = acquireMarker(drone, game.ReplicatedStorage.OwnDroneIcon)
                v20.Position = UDim2.new(0.5 + (_G.drone.PrimaryPart.Position.X - mapCentre.X) / mapScale, 0, 0.5 + (_G.drone.PrimaryPart.Position.Z - mapCentre.Z) / mapScale, 0)

                if _G.controllingdrone then
                    u1.Position = v20.Position

                    if not (u265 <= 1) then
                        v19 = zero.X + u1.Position.X.Scale * u265
                        v16 = zero.Y + u1.Position.Y.Scale * u265
                        v14 = false

                        if v19 >= 0 then
                            v14 = false

                            if v19 <= 1 then
                                v14 = false

                                if v16 >= 0 then
                                    v14 = v16 <= 1
                                end
                            end
                        end
                    else
                        v14 = true
                    end

                    u1.Visible = v14
                end
            end

            for k16, i13 in pairs(workspace.Drones:GetChildren()) do
                if i13:IsA("Model")
                    and i13.PrimaryPart
                    and Players:FindFirstChild((i13.Name:sub(6, (i13.Name:len())))) then
                    v18 = Players:FindFirstChild((i13.Name:sub(6, (i13.Name:len()))))

                    if v18.Team == LocalPlayer.Team and v18 ~= LocalPlayer then
                        v17 = acquireMarker(i13, game.ReplicatedStorage.FriendlyDroneIcon)
                        v17.Position = UDim2.new(0.5 + (i13.PrimaryPart.Position.X - mapCentre.X) / mapScale, 0, 0.5 + (i13.PrimaryPart.Position.Z - mapCentre.Z) / mapScale, 0)
                    end
                end
            end

            local _next_6 = next
            local scoutedTanks = shared.scoutedTanks
            v15 = nil

            for k17, i14 in _next_6, scoutedTanks, v15 do
                Vehicles_2 = workspace.Vehicles

                if i14:IsDescendantOf(Vehicles_2) then
                    DeadIcon = not (i14:GetAttribute("Dead") ~= true)
                        and game.ReplicatedStorage.DeadIcon
                        or game.ReplicatedStorage.NormalIcon
                    v2 = acquireMarker(i14, DeadIcon)
                    HullNode = i14:FindFirstChild("HullNode")

                    if HullNode then
                        v2.Position = UDim2.new(0.5 + (HullNode.Position.X - mapCentre.X) / mapScale, 0, 0.5 + (HullNode.Position.Z - mapCentre.Z) / mapScale, 0)

                        if i14:GetAttribute("Dead") ~= true then
                            v2.Rotation = 180 - HullNode.Orientation.Y
                        end

                        v2.ImageColor3 = _G.enemycolor
                    end
                end
            end

            endFrame()
        end)

        debug.profileend()
    end
end)

local u653 = 0
local u654 = 0

game.ReplicatedStorage.Cap.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
    -- Line: 1320
    -- upvalues: u653 (ref), u654 (ref)
    u653 = a1
    u654 = a2
end)

local u663 = false

local function v4() -- Line: 1333
    local v1 = tonumber(shared.MinimapScale)

    if not v1 then
        return 1
    end

    return (math.clamp(v1, 0.5, 2))
end

local function sizeSmall() -- Line: 1341; upvalues: MapBG (val), LineContainer (val), LineBG (val), mapexpand (val)
    local v1 = tonumber(shared.MinimapScale)
    local v2 = 0.3 * (if v1 then math.clamp(v1, 0.5, 2) else 1)
    MapBG.Size = UDim2.new(v2, 0, v2, 0)
    LineContainer.Size = UDim2.new(v2, 0, v2, 0)
    LineBG.Size = UDim2.new(v2 + 0.012, 50, v2 + 0.012, 50)
    mapexpand.Position = UDim2.new(0.9, 0, 1 - v2 - 0.025, 0)
end

local function docked() -- Line: 1349
    return shared.mapdocked == true
end

local v5 = shared

function v5.refreshMinimap() -- Line: 1353; upvalues: u663 (ref), sizeSmall (val)
    if shared.mapdocked == true then
        return
    end

    if shared.mapPrespawn == false and not u663 then
        sizeSmall()
    end
end

local function applySmall()
    -- Line: 1360
    -- upvalues: u265 (ref), zero (ref), u268 (ref), reparentOverlays (val), Frame (val), MapBG (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val), UICorner (val), LineContainer (val), LineBG (val)
    -- upvalues: sizeSmall (val), u663 (ref)
    if shared.mapdocked == true then
        return
    end

    u265 = 1
    zero = Vector2.zero

    if u268 ~= false then
        u268 = false
        reparentOverlays(Frame, MapBG)

        Frame.Visible = false
    end

    Frame.Size = UDim2.new(u265, 0, u265, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    local v1 = true

    if not (u265 > 1) then
        v1 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v1
    updateGrid()

    MapBG.Visible = true
    MapBG.AnchorPoint = Vector2.new(1, 1)
    MapBG.Position = UDim2.new(1, 0, 1, 0)
    UICorner.CornerRadius = UDim.new(0.03, 0)
    LineContainer.AnchorPoint = Vector2.new(1, 1)
    LineContainer.Position = UDim2.new(1, 0, 1, 0)
    LineContainer.Visible = true
    LineBG.AnchorPoint = Vector2.new(1, 1)
    LineBG.Position = UDim2.new(1, 50, 1, 50)
    LineBG.Visible = true

    sizeSmall()

    if MapBG.Parent:FindFirstChild("MapBGDetail") then
        MapBG.Parent.MapBGDetail.Visible = false
    end

    shared.mapPrespawn = false
    u663 = false
    _G.minimapshowing = false
end

local function applyLarge()
    -- Line: 1386
    -- upvalues: u265 (ref), zero (ref), u268 (ref), reparentOverlays (val), Frame (val), MapBG (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val), UICorner (val), LineContainer (val), LineBG (val), u663 (ref)
    -- upvalues: UserInputService (val)
    if shared.mapdocked == true then
        return
    end

    u265 = 1
    zero = Vector2.zero

    if u268 ~= false then
        u268 = false
        reparentOverlays(Frame, MapBG)

        Frame.Visible = false
    end

    Frame.Size = UDim2.new(u265, 0, u265, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    local v1 = true

    if not (u265 > 1) then
        v1 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v1
    updateGrid()

    MapBG.Visible = true
    MapBG.Size = UDim2.new(0.6, 0, 0.6, 0)
    MapBG.AnchorPoint = Vector2.new(0.5, 0.5)
    MapBG.Position = UDim2.new(0.5, 0, 0.455, 0)
    UICorner.CornerRadius = UDim.new(0.01, 0)
    LineContainer.AnchorPoint = Vector2.new(0.5, 0.5)
    LineContainer.Size = UDim2.new(0.6, 0, 0.6, 0)
    LineContainer.Position = UDim2.new(0.5, 0, 0.455, 0)
    LineContainer.Visible = true
    LineBG.Size = UDim2.new(0.6, 50, 0.6, 50)
    LineBG.AnchorPoint = Vector2.new(0.5, 0.5)
    LineBG.Position = UDim2.new(0.5, 0, 0.455, 0)
    LineBG.Visible = true

    if MapBG.Parent:FindFirstChild("MapBGDetail") then
        MapBG.Parent.MapBGDetail.Visible = false
    end

    shared.mapPrespawn = false
    u663 = true
    _G.minimapshowing = true
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    UserInputService.MouseIconEnabled = true
end

local function applyPrespawn()
    -- Line: 1417
    -- upvalues: applySmall (val), u265 (ref), zero (ref), u268 (ref), reparentOverlays (val), Frame (val), MapBG (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val), UICorner (val), LineContainer (val), LineBG (val), u663 (ref)
    if shared.mapdocked == true then
        return
    end

    if _G.spectating then
        applySmall()
        return
    end

    u265 = 1
    zero = Vector2.zero

    if u268 ~= false then
        u268 = false
        reparentOverlays(Frame, MapBG)

        Frame.Visible = false
    end

    Frame.Size = UDim2.new(u265, 0, u265, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    local v1 = true

    if not (u265 > 1) then
        v1 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v1
    updateGrid()

    MapBG.Size = UDim2.new(0.6, 0, 0.6, 0)
    MapBG.AnchorPoint = Vector2.new(0.5, 0.5)
    MapBG.Position = UDim2.new(0.5, 0, 0.455, 0)
    UICorner.CornerRadius = UDim.new(0.01, 0)

    if MapBG.Parent:FindFirstChild("MapBGDetail") then
        MapBG.Parent.MapBGDetail.Visible = true
    end

    shared.mapPrespawn = true
    LineContainer.Visible = false
    LineBG.Visible = false
    u663 = false
    _G.minimapshowing = false
end

applyPrespawn()

local v6 = shared

function v6.restoremap() -- Line: 1446; upvalues: LocalPlayer (val), applyPrespawn (val)
    local v1 = true

    if workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) == nil then
        local Character = LocalPlayer.Character
        v1 = false

        if Character ~= nil then
            v1 = false

            if Character.Parent ~= nil then
                v1 = Character:GetAttribute("OnFoot") == true
            end
        end
    end

    if not v1 then
        applyPrespawn()
        return
    end

    if not _G.minimap then
        return
    end

    _G.minimap()
end

v6 = _G

function v6.spectateMap(a1) -- Line: 1454; upvalues: applySmall (val), LocalPlayer (val), applyPrespawn (val)
    if a1 then
        applySmall()
        return
    end

    local v1 = true

    if workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) == nil then
        local Character = LocalPlayer.Character
        v1 = false

        if Character ~= nil then
            v1 = false

            if Character.Parent ~= nil then
                v1 = Character:GetAttribute("OnFoot") == true
            end
        end
    end

    if v1 then
        _G.minimap()
        return
    end

    applyPrespawn()
end

local u687 = 0
local u688 = nil
local u689 = nil
local u690 = 0

function mapstuff()
    -- Line: 1469
    -- upvalues: LocalPlayer (val), u33 (ref), applyPrespawn (val), applyLarge (val), applySmall (val), u688 (ref)
    -- upvalues: u689 (ref), u663 (ref), u690 (ref), mapexpand (val)
    local v1
    local __G = _G

    function __G.minimap(a1)
        -- Line: 1470
        -- upvalues: LocalPlayer (upval), u33 (upval), applyPrespawn (upval), applyLarge (upval), applySmall (upval)
        -- upvalues: u688 (upval), u689 (upval), u663 (upval), u690 (upval)
        local v1 = true

        if workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) == nil then
            local Character = LocalPlayer.Character
            v1 = false

            if Character ~= nil then
                v1 = false

                if Character.Parent ~= nil then
                    v1 = Character:GetAttribute("OnFoot") == true
                end
            end
        end

        if not v1 then
            u33 = false
            applyPrespawn()

            return
        end

        u33 = true

        if type(a1) == "boolean" then
            if a1 then
                applyLarge()
                return
            end

            applySmall()

            return
        end

        local keybindSystem = _G.keybindSystem and _G.keybindSystem:isActionActive("minimap")
        local keybindSystem_2 = _G.keybindSystem
            and _G.keybindSystem.doesActionConflict
                and _G.keybindSystem:doesActionConflict("minimap")

        if keybindSystem_2 then
            if not keybindSystem then
                u690 = u690 + 1
                u688 = nil

                return
            end

            u688 = tick()
            u689 = u663
            u690 = u690 + 1
            local u64 = u690
            local u65 = u689

            task.delay(
                1,
                function()
                    -- Line: 1495
                    -- upvalues: u690 (upval), u64 (val), u688 (upval), u65 (val), applyLarge (upval)
                    -- upvalues: applySmall (upval)
                    if u690 ~= u64 then
                        return
                    end

                    if _G.keybindSystem and _G.keybindSystem:isActionActive("minimap") then
                        u688 = nil

                        if not u65 then
                            applyLarge()
                            return
                        end

                        applySmall()
                    end
                end
            )

            return
        end

        if keybindSystem then
            u688 = tick()
            u689 = u663

            applyLarge()

            return
        end

        if not u688 then
            if _G.LAST_INPUT == Enum.UserInputType.Touch and _G.mapexpand then
                applyLarge()
                return
            end

            applySmall()

            return
        end

        local v2 = tick() - u688
        u688 = nil

        if if not (v2 < 0.3) then false else not u689 then
            applyLarge()
            return
        end

        applySmall()
    end

    if _G.LAST_INPUT ~= Enum.UserInputType.Touch then
        mapexpand.Visible = false
    else
        v1 = true

        if workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) == nil then
            local Character = LocalPlayer.Character
            v1 = false

            if Character ~= nil then
                v1 = false

                if Character.Parent ~= nil then
                    v1 = Character:GetAttribute("OnFoot") == true
                end
            end
        end

        if not v1 then
            mapexpand.Visible = false
        else
            mapexpand.Visible = true
        end
    end

    if _G.map_expand_c then
        for k, v in pairs(_G.map_expand_c) do
            v:Disconnect()
        end
    end

    _G.map_expand_c = {}
    v1 = mapexpand.MouseButton1Down:Connect(function() -- Line: 1543
        _G.mapexpand = true
        _G.minimap(true)
    end)
    local v2 = mapexpand.MouseButton1Up:Connect(function() -- Line: 1548
        _G.mapexpand = false
        _G.minimap(false)
    end)
    local v3 = mapexpand.MouseLeave:Connect(function() -- Line: 1553
        if _G.mapexpand then
            _G.mapexpand = false
            _G.minimap(false)
        end
    end)

    table.insert(_G.map_expand_c, v1)
    table.insert(_G.map_expand_c, v2)
    table.insert(_G.map_expand_c, v3)
end

mapstuff()

workspace.Vehicles.ChildAdded:Connect(function(a1) -- Line: 1567; upvalues: LocalPlayer (val), u687 (ref), u33 (ref)
    if a1.Name == "Chassis" .. LocalPlayer.Name then
        u687 = u687 + 1
        mapstuff()

        u33 = true
        _G.minimap()
    end
end)

task.spawn(function() -- Line: 1580; upvalues: LocalPlayer (val), mapexpand (val)
    local Character, v1

    while task.wait(0.5) do
        if _G.LAST_INPUT ~= Enum.UserInputType.Touch then
            mapexpand.Visible = false
        else
            v1 = true

            if workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) == nil then
                Character = LocalPlayer.Character
                v1 = false

                if Character ~= nil then
                    v1 = false

                    if Character.Parent ~= nil then
                        v1 = Character:GetAttribute("OnFoot") == true
                    end
                end
            end

            if not v1 then
                mapexpand.Visible = false
            else
                mapexpand.Visible = true
            end
        end
    end
end)

workspace.Vehicles.ChildRemoved:Connect(function(a1)
    -- Line: 1590
    -- upvalues: u35 (ref), LocalPlayer (val), u33 (ref), applyPrespawn (val)
    local v1

    if u35[a1] then
        v1 = u35[a1]

        if v1.highlight and v1.highlight.Parent then
            v1.highlight:Destroy()
        end

        u35[a1] = nil
    end

    task.wait()

    v1 = true

    if workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) == nil then
        local Character = LocalPlayer.Character
        v1 = false

        if Character ~= nil then
            v1 = false

            if Character.Parent ~= nil then
                v1 = Character:GetAttribute("OnFoot") == true
            end
        end
    end

    if not v1 then
        u33 = false
        applyPrespawn()
    end
end)

game.ReplicatedStorage.SpawnClick.OnClientEvent:Connect(function(a1)
    -- Line: 1607
    -- upvalues: applyMapData (ref), u392 (ref), u33 (ref), LocalPlayer (val), applyPrespawn (val)
    if a1 == "enable" then
        if not applyMapData() and not u392 then
            u392 = true
            task.spawn(function() -- Line: 541; upvalues: applyMapData (upval), u392 (upval)
                while not applyMapData() do
                    task.wait(1)
                end

                u392 = false
            end)
        end

        u33 = true
        task.wait(3)

        return
    end

    if a1 == "disable" then
        task.wait(0.5)

        local v1 = true

        if workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) == nil then
            local Character = LocalPlayer.Character
            v1 = false

            if Character ~= nil then
                v1 = false

                if Character.Parent ~= nil then
                    v1 = Character:GetAttribute("OnFoot") == true
                end
            end
        end

        if not v1 then
            applyPrespawn()
        end
    end
end)

;(game:GetService("RunService")).Heartbeat:Connect(function()
    -- Line: 1622
    -- upvalues: u663 (ref), UserInputService (val)
    if u663 then
        UserInputService.MouseBehavior = shared.mapDragging
            and Enum.MouseBehavior.LockCurrentPosition
            or Enum.MouseBehavior.Default
        UserInputService.MouseIconEnabled = true
    end
end)