-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.Map
-- Decompile time: 381.97 ms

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
local SpawnRules = require((game:GetService("ReplicatedStorage")):WaitForChild("SpawnRules"))
local MapBG = GameGui:WaitForChild("MapBG")
local MapBGDetail = GameGui:WaitForChild("MapBGDetail")
local UICorner = MapBG:WaitForChild("UICorner")
local LineContainer = GameGui:WaitForChild("LineContainer")
local LineBG = GameGui:WaitForChild("LineBG")
local mapexpand = GameGui:WaitForChild("mapexpand")
UICorner.CornerRadius = UDim.new(0.01, 0)
local u108 = nil
local v1 = game.ReplicatedStorage:FindFirstChild("LightMode")

if v1 and v1:IsA("ModuleScript") then
    local success, err = pcall(require, v1)

    if success and type(err) == "table" and type(err.tone) == "function" then
        u108 = err
    end
end

local u109 = {alpha = 0.4}
u109.colour = Color3.new(0, 0, 0)
local GameGui_2 = (game:GetService("StarterGui")):FindFirstChild("GameGui")
local v2 = GameGui_2 and GameGui_2:FindFirstChild("LineBG")

if v2 and v2:IsA("GuiObject") then
    u109.colour = v2.BackgroundColor3
    u109.alpha = v2.BackgroundTransparency
end

local u138 = {}

local function lightTone(a1, a2) -- Line: 54; upvalues: u108 (ref)
    if not u108 then
        return a1
    end

    local success, err = pcall(u108.tone, a1, a2)

    if success and err ~= nil then
        return err
    end

    return a1
end

local function optOut(a1) -- Line: 65; upvalues: u108 (ref)
    if a1:GetAttribute("theme") ~= false then
        a1:SetAttribute("theme", false)
    end

    if u108.retone then
        pcall(u108.retone, a1)
    end
end

local function paintMinimap()
    -- Line: 74
    -- upvalues: u138 (val), LineBG (val), LineContainer (val), u108 (ref), u109 (val)
    local err_3, err_4, success_5, success_6, v1, v2, v3, v4

    if not u138[LineBG] then
        u138[LineBG] = true
        LineContainer:SetAttribute("theme", false)

        local v5 = LineBG

        if v5:GetAttribute("theme") ~= false then
            v5:SetAttribute("theme", false)
        end

        if u108.retone then
            pcall(u108.retone, v5)
        end
    end

    local colour = u109.colour

    if u108 then
        local success_2, err = pcall(u108.tone, colour, "surface")
        v1 = if not success_2 then colour else if err == nil then colour else err
    else
        v1 = colour
    end

    LineBG.BackgroundColor3 = v1
    local alpha = u109.alpha

    if u108 then
        local success_3, err_2 = pcall(u108.tone, alpha, "solid")
        v1 = if not success_3 then alpha else if err_2 == nil then alpha else err_2
    else
        v1 = alpha
    end

    LineBG.BackgroundTransparency = v1
    local _next = next
    local Children, Children_2 = LineContainer:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v:IsA("TextLabel") then
            v2 = u138[v]

            if not v2 then
                if v:GetAttribute("theme") ~= false then
                    v:SetAttribute("theme", false)
                end

                if u108.retone then
                    pcall(u108.retone, v)
                end

                v2 = {v.TextColor3, v.TextStrokeColor3}
                u138[v] = v2
            end

            v4 = v2[1]

            if u108 then
                success_5, err_3 = pcall(u108.tone, v4, "ink")
                v3 = if not success_5 then v4 else if err_3 == nil then v4 else err_3
            else
                v3 = v4
            end

            v.TextColor3 = v3
            v4 = v2[2]

            if u108 then
                success_6, err_4 = pcall(u108.tone, v4, "surface")
                v3 = if not success_6 then v4 else if err_4 == nil then v4 else err_4
            else
                v3 = v4
            end

            v.TextStrokeColor3 = v3
        end
    end
end

if u108 and typeof(u108.changed) == "RBXScriptSignal" then
    u108.changed:Connect(paintMinimap)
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
    -- Line: 126
    -- upvalues: UICorner_2 (val), UICorner (val)
    UICorner_2.CornerRadius = UICorner.CornerRadius
end)

local function syncZoomImage() -- Line: 130; upvalues: ImageLabel (val), MapBG (val)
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

local u259 = 1
local zero = Vector2.zero
local ClipsDescendants = MapBG.ClipsDescendants
local u262 = false

local function onFoot() -- Line: 153; upvalues: LocalPlayer (val)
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

local function isSpawned() -- Line: 158; upvalues: LocalPlayer (val)
    local v1 = true
    local Vehicles = workspace.Vehicles
    local Attribute = LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name)

    if Vehicles:FindFirstChild(Attribute) == nil then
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

local function clampOffset(a1, a2) -- Line: 162
    return Vector2.new(math.clamp(a1.X, 1 - a2, 0), (math.clamp(a1.Y, 1 - a2, 0)))
end

local function overlayParent() -- Line: 169; upvalues: u262 (ref), Frame (val), MapBG (val)
    return u262 and Frame or MapBG
end

local function reparentOverlays(a1, a2) -- Line: 173; upvalues: Frame (val), ImageLabel (val)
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

local function setZoomedState(a1) -- Line: 181; upvalues: u262 (ref), reparentOverlays (val), MapBG (val), Frame (val)
    if a1 == u262 then
        return
    end

    u262 = a1

    if a1 then
        reparentOverlays(MapBG, Frame)

        Frame.Visible = true

        return
    end

    reparentOverlays(Frame, MapBG)

    Frame.Visible = false
end

local function applyZoomTransform()
    -- Line: 193
    -- upvalues: Frame (val), u259 (ref), zero (ref), MapBG (val), ClipsDescendants (val)
    Frame.Size = UDim2.new(u259, 0, u259, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    local v1 = true

    if not (u259 > 1) then
        v1 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v1
end

local function viewportToContent(a1) -- Line: 199; upvalues: zero (ref), u259 (ref)
    local v1 = Vector2.new((a1.X - zero.X) / u259, (a1.Y - zero.Y) / u259)
    return Vector2.new(math.clamp(v1.X, 0, 1), (math.clamp(v1.Y, 0, 1)))
end

local function viewCentreVisible(a1) -- Line: 207; upvalues: u259 (ref), zero (ref)
    if u259 <= 1 then
        return true
    end

    local v1 = zero.X + a1.Position.X.Scale * u259
    local v2 = zero.Y + a1.Position.Y.Scale * u259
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

local u276 = nil

local function snapshotGrid() -- Line: 215; upvalues: u276 (ref), LineContainer (val)
    local v1, v2, v3, v4, v5, v6
    u276 = {}
    local v7 = {}
    local _next = next
    local Children, Children_2 = LineContainer:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v:IsA("GuiObject") then
            v3 = {axis = "x", inst = v, pos = v.Position, vis = v.Visible}
            u276[#u276 + 1] = v3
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

local function updateGrid() -- Line: 238; upvalues: u276 (ref), snapshotGrid (val), u259 (ref), zero (ref)
    local inst, inst_2, pos, v1, vis, vis_2

    if not u276 then
        snapshotGrid()
    end

    local v2 = u259
    local v3 = zero
    local _next = next
    local v4 = nil

    for k, v in _next, u276, v4 do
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
    -- Line: 258
    -- upvalues: u259 (ref), zero (ref), u262 (ref), reparentOverlays (val), Frame (val), MapBG (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val)
    u259 = 1
    zero = Vector2.zero

    if u262 ~= false then
        u262 = false
        reparentOverlays(Frame, MapBG)

        Frame.Visible = false
    end

    Frame.Size = UDim2.new(u259, 0, u259, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    local v1 = true

    if not (u259 > 1) then
        v1 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v1
    updateGrid()
end

MapBG.Selectable = false

MapBG.SelectionGained:Connect(function() -- Line: 268; upvalues: GuiService (val), GamepadService (val)
    GuiService.SelectedObject = nil
    GamepadService:DisableGamepadCursor()
end)

shared.mapScale = 1000
shared.mapCentre = Vector3.new(0, 0, 0)
local u299 = 1000
local u300 = Vector3.new(0, 0, 0)
local ImageLabel_2 = Instance.new("ImageLabel")
ImageLabel_2.Name = "ResupIcon"
ImageLabel_2.BackgroundTransparency = 1
ImageLabel_2.BorderSizePixel = 0
ImageLabel_2.AnchorPoint = Vector2.new(0.5, 0.5)
ImageLabel_2.SizeConstraint = Enum.SizeConstraint.RelativeXX
ImageLabel_2.Size = UDim2.new(0.05, 0, 0.05, 0)
ImageLabel_2.Image = "rbxassetid://6011908706"
local u319 = {}

local function isResup(a1) -- Line: 293
    return if a1:IsA("BasePart") then
        a1.Name:sub(1, 5):lower() == "resup"
    else
        a1:IsA("Model") and a1.Name:sub(1, 5):lower() == "resup"
end

local function scanResupPoints() -- Line: 297; upvalues: u319 (val)
    table.clear(u319)

    local _next = next
    local Descendants, Descendants_2 = workspace.Map:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if if v:IsA("BasePart") then
            v.Name:sub(1, 5):lower() == "resup"
        else
            v:IsA("Model") and v.Name:sub(1, 5):lower() == "resup" then
            table.insert(u319, v)
        end
    end
end

workspace.Map.DescendantAdded:Connect(function(a1) -- Line: 306; upvalues: u319 (val)
    if (if a1:IsA("BasePart") then
            a1.Name:sub(1, 5):lower() == "resup"
        else
            a1:IsA("Model") and a1.Name:sub(1, 5):lower() == "resup")
        and not table.find(u319, a1) then
        table.insert(u319, a1)
    end
end)

scanResupPoints()

SpawnGui.Summary.Changed:Connect(function(a1) -- Line: 314; upvalues: MapBG (val), SpawnGui (val), MapBGDetail (val)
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

local function markspawns() -- Line: 322; upvalues: MapBG (val)
    local part, selected, selstroke, v1, v2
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
                v.BackgroundTransparency = if not v1 then 0.6 else 0
                selstroke = v:FindFirstChild("selstroke")

                if not v1 then
                    if selstroke and not v1 then
                        selstroke:Destroy()
                    end
                elseif not selstroke then
                    v2 = Instance.new("UIStroke")
                    v2.Name = "selstroke"
                    v2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    v2.Color = Color3.new(1, 1, 1)
                    v2.Thickness = 2
                    v2.Parent = v
                elseif selstroke and not v1 then
                    selstroke:Destroy()
                end
            end
        end
    end
end

shared.markspawns = markspawns
local _shared = shared

function _shared.selectspawn(a1) -- Line: 351; upvalues: markspawns (val)
    shared.selspawn = a1
    markspawns()

    if shared.onspawnpicked then
        shared.onspawnpicked()
    end
end

local function btnFunc(a1, a2) -- Line: 361
    _G.lastclicked = a1
    shared.selectspawn(a2)
end

local function createSpawnFrame(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 367
    -- upvalues: u34 (val), u262 (ref), Frame (val), MapBG (val)
    local u45

    if not a6:GetAttribute("ID") then
        a6:SetAttribute("ID", (math.random()))
    end

    if a5 ~= "friendly" then
        u45 = Instance.new("Frame", u262 and Frame or MapBG)
    else
        u45 = Instance.new("TextButton")
        u45.Text = ""

        table.insert(
            u34,
            (u45.MouseButton1Down:Connect(function() -- Line: 378; upvalues: u45 (ref), a6 (val)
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
    u45.Parent = u262 and Frame or MapBG

    if a5 ~= "friendly" then
        u45:AddTag("enemycolor")

        u45.BackgroundColor3 = _G.enemycolor
    else
        u45:AddTag("allycolor")

        u45.BackgroundColor3 = _G.allycolor
    end
end

local function clientSetSpawn()
    -- Line: 439
    -- upvalues: u34 (val), MapBG (val), LocalPlayer (val), createSpawnFrame (val), markspawns (val)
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

    markspawns()
end

local u356 = nil
local u357 = nil
local u358 = nil
local u359 = false
local u369 = false
local applyMapData = nil

local function currentMapContainer() -- Line: 471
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

local function watchAttributes(a1) -- Line: 487; upvalues: u357 (ref), u356 (ref), applyMapData (ref)
    if a1 == u357 then
        return
    end

    if u356 then
        u356:Disconnect()

        u356 = nil
    end

    u357 = a1

    if a1 then
        u356 = a1.AttributeChanged:Connect(function(a1) -- Line: 498; upvalues: applyMapData (upval)
            if a1 == "MapImage" or a1 == "MapScale" or a1 == "MapCentre" then
                applyMapData()
            end
        end)
    end
end

function applyMapData()
    -- Line: 506
    -- upvalues: currentMapContainer (val), u357 (ref), u356 (ref), applyMapData (ref), u358 (ref), MapBG (val)
    -- upvalues: u359 (ref)
    local v1 = currentMapContainer()

    if v1 ~= u357 then
        if u356 then
            u356:Disconnect()

            u356 = nil
        end

        u357 = v1

        if v1 then
            u356 = v1.AttributeChanged:Connect(function(a1) -- Line: 498; upvalues: applyMapData (upval)
                if a1 == "MapImage" or a1 == "MapScale" or a1 == "MapCentre" then
                    applyMapData()
                end
            end)
        end
    end

    if not v1 then
        if u358 then
            u358 = nil
            MapBG.Image = ""
        end

        u359 = false

        return false
    end

    local Attribute = v1:GetAttribute("MapImage")
    local Attribute_2 = v1:GetAttribute("MapScale")
    local Attribute_3 = v1:GetAttribute("MapCentre")

    if Attribute then
        MapBG.Image = Attribute
        u358 = v1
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

local function ensureMapData() -- Line: 539; upvalues: applyMapData (ref), u369 (ref)
    if not applyMapData() and not u369 then
        u369 = true
        task.spawn(function() -- Line: 543; upvalues: applyMapData (upval), u369 (upval)
            while not applyMapData() do
                task.wait(1)
            end

            u369 = false
        end)
    end
end

local function watchMapContainer() -- Line: 551; upvalues: applyMapData (ref), u369 (ref)
    if not applyMapData() then
        if u369 then
            return
        end

        u369 = true
        task.spawn(function() -- Line: 543; upvalues: applyMapData (upval), u369 (upval)
            while not applyMapData() do
                task.wait(1)
            end

            u369 = false
        end)
    end
end

if not applyMapData() and not u369 then
    u369 = true
    task.spawn(function() -- Line: 543; upvalues: applyMapData (ref), u369 (ref)
        while not applyMapData() do
            task.wait(1)
        end

        u369 = false
    end)
end

task.delay(
    3.5,
    function() -- Line: 557; upvalues: clientSetSpawn (val)
        clientSetSpawn()
    end
)

local function updateOrInitMap() -- Line: 561; upvalues: applyMapData (ref), u369 (ref)
    if not applyMapData() then
        if u369 then
            return
        end

        u369 = true
        task.spawn(function() -- Line: 543; upvalues: applyMapData (upval), u369 (upval)
            while not applyMapData() do
                task.wait(1)
            end

            u369 = false
        end)
    end
end

workspace.Map.ChildAdded:Connect(function(a1)
    -- Line: 565
    -- upvalues: applyMapData (ref), u369 (ref), scanResupPoints (val), MapBG (val), clientSetSpawn (val)
    if not applyMapData() and not u369 then
        u369 = true
        task.spawn(function() -- Line: 543; upvalues: applyMapData (upval), u369 (upval)
            while not applyMapData() do
                task.wait(1)
            end

            u369 = false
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

workspace.Map.ChildRemoved:Connect(function() -- Line: 577; upvalues: applyMapData (ref), u369 (ref)
    if not applyMapData() then
        if u369 then
            return
        end

        u369 = true
        task.spawn(function() -- Line: 543; upvalues: applyMapData (upval), u369 (upval)
            while not applyMapData() do
                task.wait(1)
            end

            u369 = false
        end)
    end
end)

game.ReplicatedStorage.Intermission.Changed:Connect(function(a1)
    -- Line: 581
    -- upvalues: u259 (ref), zero (ref), u262 (ref), reparentOverlays (val), Frame (val), MapBG (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val), u35 (ref), u34 (val)
    if a1 == true then
        u259 = 1
        zero = Vector2.zero

        if u262 ~= false then
            u262 = false
            reparentOverlays(Frame, MapBG)

            Frame.Visible = false
        end

        Frame.Size = UDim2.new(u259, 0, u259, 0)
        Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
        local v1 = true

        if not (u259 > 1) then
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

game.ReplicatedStorage.SetSpawn.OnClientEvent:Connect(function(a1) -- Line: 603; upvalues: clientSetSpawn (val)
    shared.tixMultLocal = a1
    clientSetSpawn()

    return nil
end)

workspace.Spawns.ChildAdded:Connect(function(a1) -- Line: 609; upvalues: clientSetSpawn (val)
    clientSetSpawn()
end)

workspace.Spawns.ChildRemoved:Connect(function(a1) -- Line: 613
    if a1:IsA("Part") and shared.selspawn == a1 then
        shared.selectspawn(nil)
    end
end)

task.spawn(function() -- Line: 619; upvalues: MapBG (val), clientSetSpawn (val)
    while task.wait(1) do
        if game.ReplicatedStorage.Intermission.Value ~= true then
            pcall(function() -- Line: 623; upvalues: MapBG (upval), clientSetSpawn (upval)
                local v1 = 0
                local _next = next
                local Descendants, Descendants_2 = MapBG:GetDescendants()

                for k, v in _next, Descendants, Descendants_2 do
                    if v.Name == "Spawn" then
                        v1 = v1 + 1
                    end
                end

                if v1 ~= #workspace.Spawns:GetChildren() then
                    clientSetSpawn()
                end
            end)
        end
    end
end)

local function createAlert(a1, a2) -- Line: 635; upvalues: Debris (val), u262 (ref), Frame (val), MapBG (val)
    local ImageLabel = Instance.new("ImageLabel")
    Debris:AddItem(ImageLabel, 3.5)

    ImageLabel.Size = UDim2.new(0.14, 0, 0.14, 0)
    ImageLabel.Parent = u262 and Frame or MapBG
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
        function() -- Line: 650; upvalues: ImageLabel (val)
            (game:GetService("TweenService")):Create(
                ImageLabel,
                TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, 0, false, 0),
                {ImageTransparency = 1}
            ):Play()
        end
    )
end

local function createAlert2(a1, a2) -- Line: 655; upvalues: Debris (val), u262 (ref), Frame (val), MapBG (val)
    local u9 = script:WaitForChild("Alert"):Clone()
    Debris:AddItem(u9, 3.5)

    u9.Size = UDim2.new(0.08, 0, 0.08, 0)
    u9.Parent = u262 and Frame or MapBG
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
        function() -- Line: 670; upvalues: u9 (val)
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
local u453 = true

local function getNormalizedClickOffset(a1, a2) -- Line: 680
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = (a2.X - AbsolutePosition.X) / AbsoluteSize.X
    local v2 = (a2.Y - AbsolutePosition.Y) / AbsoluteSize.Y
    v1 = math.clamp(v1, 0, 1)
    v2 = math.clamp(v2, 0, 1)

    return Vector2.new(v1, v2)
end

UserInputService.InputChanged:Connect(function(a1, a2)
    -- Line: 693
    -- upvalues: u259 (ref), MapBG (val), zero (ref), u262 (ref), reparentOverlays (val), Frame (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val)
    if a2 or a1.UserInputType ~= Enum.UserInputType.MouseWheel or not shared.overMap then
        return
    end

    local Z = a1.Position.Z

    if Z == 0 then
        return
    end

    local v1 = u259
    local v2 = math.clamp(v1 * (if not (Z > 0) then 0.8695652173913044 else 1.15), 1, 4)

    if v2 == v1 then
        return
    end

    u259 = v2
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

    if v7 ~= u262 then
        u262 = v7

        if not v7 then
            reparentOverlays(Frame, MapBG)

            Frame.Visible = false
        else
            reparentOverlays(MapBG, Frame)

            Frame.Visible = true
        end
    end

    Frame.Size = UDim2.new(u259, 0, u259, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    v6 = true

    if not (u259 > 1) then
        v6 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v6
    updateGrid()
end)

local u465 = false

local function v3(a1) -- Line: 720; upvalues: MapBG (val)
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

UserInputService.InputEnded:Connect(function(a1) -- Line: 726; upvalues: u465 (ref)
    local UserInputType = a1.UserInputType

    if UserInputType == Enum.UserInputType.MouseButton1
        or UserInputType == Enum.UserInputType.MouseButton2 then
        u465 = false
        shared.mapDragging = false
    end
end)

UserInputService.InputChanged:Connect(function(a1)
    -- Line: 734
    -- upvalues: u259 (ref), u465 (ref), UserInputService (val), MapBG (val), LocalPlayer (val), zero (ref), Frame (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val)
    if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
        return
    end

    if u259 <= 1 then
        u465 = false
        shared.mapDragging = false

        return
    end

    local v1 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
    local v2 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)

    if not u465 then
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
                u465 = true
            elseif v2 then
                v3 = true
                local Vehicles = workspace.Vehicles
                local Attribute = LocalPlayer:GetAttribute("CrewChassis")
                    or ("Chassis%*"):format(LocalPlayer.Name)

                if Vehicles:FindFirstChild(Attribute) == nil then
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
                    u465 = true
                end
            end
        end
    end

    if not u465 then
        return
    end

    if not v1 and not v2 then
        u465 = false
        shared.mapDragging = false

        return
    end

    shared.mapDragging = true
    local AbsoluteSize_2 = MapBG.AbsoluteSize

    if not (AbsoluteSize_2.X <= 0) and not (AbsoluteSize_2.Y <= 0) then
        local v4 = Vector2.new(zero.X + a1.Delta.X / AbsoluteSize_2.X * 2, zero.Y + a1.Delta.Y / AbsoluteSize_2.Y * 2)
        local v5 = u259
        zero = Vector2.new(math.clamp(v4.X, 1 - v5, 0), (math.clamp(v4.Y, 1 - v5, 0)))
        Frame.Size = UDim2.new(u259, 0, u259, 0)
        Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
        v4 = true

        if not (u259 > 1) then
            v4 = ClipsDescendants
        end

        MapBG.ClipsDescendants = v4
        updateGrid()
    end
end)

;(game:GetService("RunService")).Heartbeat:Connect(function()
    -- Line: 767
    -- upvalues: u259 (ref), reparentOverlays (val), MapBG (val), Frame (val), zero (ref), ClipsDescendants (val)
    -- upvalues: updateGrid (val)
    if u259 <= 1 then
        return
    end

    reparentOverlays(MapBG, Frame)

    Frame.Size = UDim2.new(u259, 0, u259, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    local v1 = true

    if not (u259 > 1) then
        v1 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v1
    updateGrid()
end)

local u488 = nil
MapBG.InputBegan:Connect(function(a1, a2)
    -- Line: 776
    -- upvalues: LocalPlayer (val), u453 (ref), MapBG (val), zero (ref), u259 (ref), MapRemote (val), u488 (ref)
    local v1, v2
    local Vehicles = workspace.Vehicles
    local Attribute = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name

    if not Vehicles:FindFirstChild(Attribute)
        or a2
        or a1.UserInputState ~= Enum.UserInputState.Begin then
        return
    end

    if a1.UserInputType == Enum.UserInputType.MouseButton1 and u453 then
        u453 = false
        local Position = a1.Position
        local AbsolutePosition = MapBG.AbsolutePosition
        local AbsoluteSize = MapBG.AbsoluteSize
        v1 = (Position.X - AbsolutePosition.X) / AbsoluteSize.X
        v2 = (Position.Y - AbsolutePosition.Y) / AbsoluteSize.Y
        v1 = math.clamp(v1, 0, 1)
        v2 = math.clamp(v2, 0, 1)
        local v3 = Vector2.new(v1, v2)
        local v4 = Vector2.new((v3.X - zero.X) / u259, (v3.Y - zero.Y) / u259)
        local v5 = Vector2.new(math.clamp(v4.X, 0, 1), (math.clamp(v4.Y, 0, 1)))

        MapRemote:FireServer(math.random(), v5.X, v5.Y)
        task.wait(2.1)

        u453 = true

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
        u488 = Vector2.new(v1, v2)
    end
end)

MapBG.InputEnded:Connect(function(a1, a2)
    -- Line: 793
    -- upvalues: LocalPlayer (val), u488 (ref), u453 (ref), MapBG (val), zero (ref), u259 (ref), MapRemote (val)
    local Vehicles = workspace.Vehicles
    local Attribute = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name

    if not Vehicles:FindFirstChild(Attribute)
        or a2
        or a1.UserInputType ~= Enum.UserInputType.Touch
        or a1.UserInputState ~= Enum.UserInputState.End
        or not u488
        or not u453 then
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
    local v4 = math.abs(u488.X - v3.X)

    if v4 < 0.05 then
        v4 = math.abs(u488.Y - v3.Y)

        if v4 < 0.05 then
            u453 = false
            local v5 = Vector2.new((v3.X - zero.X) / u259, (v3.Y - zero.Y) / u259)
            v4 = Vector2.new(math.clamp(v5.X, 0, 1), (math.clamp(v5.Y, 0, 1)))

            MapRemote:FireServer(math.random(), v4.X, v4.Y)
            task.wait(2.1)

            u453 = true
        end
    end

    u488 = nil
end)

MapBG.MouseEnter:Connect(function() -- Line: 812
    shared.overMap = true
end)

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 816
    if Enum.KeyCode.Escape == a1.KeyCode then
        shared.overMap = false
    end
end)

MapBG.MouseLeave:Connect(function() -- Line: 822
    shared.overMap = false
end)

MapRemote.OnClientEvent:Connect(function(a1, a2) -- Line: 826; upvalues: Debris (val), createAlert (val)
    local MapAlert = game.ReplicatedStorage.MapAlert
    local v1 = MapAlert:Clone()
    v1.Parent = workspace.Projectiles
    v1.Playing = true

    Debris:AddItem(v1, MapAlert.TimeLength)
    createAlert(a1, a2)
end)

;(game.ReplicatedStorage:WaitForChild("teamping")).OnClientEvent:Connect(function(a1, a2)
    -- Line: 835
    -- upvalues: Debris (val), applyMapData (ref), u369 (ref), createAlert2 (val)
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
        if u369 then
            return
        end

        u369 = true
        task.spawn(function() -- Line: 543; upvalues: applyMapData (upval), u369 (upval)
            while not applyMapData() do
                task.wait(1)
            end

            u369 = false
        end)
    end
end)

local u530 = {}
local u531 = 1

local function v4(a1) -- Line: 895
    return (math.clamp(math.sqrt(6000 / a1), 0.6, 1))
end

local function scaleUDim2(a1, a2) -- Line: 899
    return UDim2.new(a1.X.Scale * a2, a1.X.Offset * a2, a1.Y.Scale * a2, a1.Y.Offset * a2)
end

local function beginFrame() -- Line: 903; upvalues: u530 (val)
    for k, v in next, u530 do
        v.used = false
    end
end

local function acquireMarker(a1, a2, a3)
    -- Line: 910
    -- upvalues: u530 (val), u531 (ref), u262 (ref), Frame (val), MapBG (val)
    local v1 = u530[a1]

    if v1 then
        if v1.template == a2 and v1.inst.Parent then
            v1.used = true

            if a3 and v1.factor ~= u531 then
                v1.factor = u531
                local inst = v1.inst
                local Size = a2.Size
                local v2 = u531
                inst.Size = UDim2.new(Size.X.Scale * v2, Size.X.Offset * v2, Size.Y.Scale * v2, Size.Y.Offset * v2)
            end

            return v1.inst
        end

        if v1.inst.Parent then
            v1.inst:Destroy()
        end
    end

    v1 = a2:Clone()

    if a3 then
        local Size_2 = a2.Size
        local v3 = u531
        v1.Size = UDim2.new(Size_2.X.Scale * v3, Size_2.X.Offset * v3, Size_2.Y.Scale * v3, Size_2.Y.Offset * v3)
    end

    v1.Parent = u262 and Frame or MapBG
    local v4 = {used = true, inst = v1, template = a2}
    v4.factor = a3 and u531 or nil
    u530[a1] = v4

    return v1
end

local function endFrame() -- Line: 935; upvalues: u530 (val)
    local _next = next
    local v1 = nil

    for k, v in _next, u530, v1 do
        if not v.used then
            if v.inst.Parent then
                v.inst:Destroy()
            end

            u530[k] = nil
        end
    end
end

local function createMarker(a1) -- Line: 946; upvalues: acquireMarker (val)
    return (acquireMarker(a1, not (a1:GetAttribute("Dead") ~= true) and game.ReplicatedStorage.DeadIcon or game.ReplicatedStorage.NormalIcon, true))
end

local Frame_2 = Instance.new("Frame")
Frame_2.Name = "MVPIcon"
Frame_2.BackgroundTransparency = 1
Frame_2.BorderSizePixel = 0
Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
Frame_2.SizeConstraint = Enum.SizeConstraint.RelativeXX
Frame_2.Size = UDim2.new(0.1, 0, 0.1, 0)
local v5 = Instance.new("UICorner")
v5.CornerRadius = UDim.new(1, 0)
v5.Parent = Frame_2
v5 = Instance.new("UIStroke")
v5.Thickness = 2
v5.Transparency = 0.1
v5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v5.Parent = Frame_2

function v5() -- Line: 969; upvalues: Frame_2 (val)
    return game.ReplicatedStorage:FindFirstChild("LastRemainingIcon") or Frame_2
end

local function v6(a1, a2) -- Line: 973
    if a1:IsA("ImageLabel") then
        a1.ImageColor3 = a2
        return
    end

    local UIStroke = a1:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        UIStroke.Color = a2
    end
end

local function v7(a1) -- Line: 985; upvalues: acquireMarker (val)
    return (acquireMarker(a1, game.ReplicatedStorage.OwnDroneIcon, true))
end

local function v8(a1) -- Line: 989; upvalues: acquireMarker (val)
    return (acquireMarker(a1, game.ReplicatedStorage.FriendlyDroneIcon, true))
end

local function createView() -- Line: 993; upvalues: u262 (ref), Frame (val), MapBG (val)
    local v1 = Instance.new("Frame", u262 and Frame or MapBG)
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

function generateUniqueIdentifierMinMax(a1) -- Line: 1023
    local v1 = (#a1.Name) ^ 1.742
    local v2 = v1 * (tick() - 10)
    local v3 = v1 * (tick() + 10)

    return v1 * tick(), v2, v3
end

function generateUniqueIdentifier(a1) -- Line: 1031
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
local u617 = {}

local function botOwner(a1) -- Line: 1067; upvalues: u617 (val)
    local Attribute = a1:GetAttribute("team")
    local v1 = Attribute and game.Teams:FindFirstChild(Attribute)

    if not v1 then
        return nil
    end

    local v2 = u617[v1]

    if not v2 then
        u617[v1] = {Team = v1}
    end

    return v2
end

task.defer(function()
    -- Line: 1080
    -- upvalues: createView (val), u530 (val), u300 (ref), u299 (ref), applyMapData (ref), u369 (ref), u531 (ref)
    -- upvalues: u319 (val), acquireMarker (val), ImageLabel_2 (val), CollectionService (val), TextLabel (val)
    -- upvalues: LocalPlayer (val), Frame_2 (val), Players (val), u45 (val), botOwner (val), u259 (ref), zero (ref)
    -- upvalues: u35 (ref), SpawnRules (val), endFrame (val)
    local u1, u2 = createView()

    while task.wait(0.03333333333333333) do
        task.defer(function()
            -- Line: 1083
            -- upvalues: u530 (upval), u300 (upval), u299 (upval), applyMapData (upval), u369 (upval), u531 (upval)
            -- upvalues: u319 (upval), acquireMarker (upval), ImageLabel_2 (upval), CollectionService (upval)
            -- upvalues: TextLabel (upval), LocalPlayer (upval), Frame_2 (upval), Players (upval), u45 (upval)
            -- upvalues: botOwner (upval), u1 (val), u259 (upval), zero (upval), u2 (val), u35 (upval)
            -- upvalues: SpawnRules (upval), endFrame (upval)
            local Children_3, Children_4, DeadIcon_3, DeadIcon_4, DeadIcon_5, DeadIcon_6, HullNode, HullNode_2,
                HullNode_3, Magnitude, Magnitude_2, Position_5, Position_6, Vehicles, _next_6, allycolor, highlight,
                spawn_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
            debug.profilebegin("Minimap")

            local _next = next
            local v13 = nil

            for k, v in _next, u530, v13 do
                v.used = false
            end

            local mapCentre = shared.mapCentre
            local mapScale = shared.mapScale

            if typeof(mapCentre) ~= "Vector3" or type(mapScale) ~= "number" then
                mapCentre = u300
                mapScale = u299

                if not applyMapData() and not u369 then
                    u369 = true
                    task.spawn(function() -- Line: 543; upvalues: applyMapData (upval), u369 (upval)
                        while not applyMapData() do
                            task.wait(1)
                        end

                        u369 = false
                    end)
                end
            elseif not (mapScale <= 0) then
                u300 = mapCentre
                u299 = mapScale
            else
                mapCentre = u300
                mapScale = u299

                if not applyMapData() and not u369 then
                    u369 = true
                    task.spawn(function() -- Line: 543; upvalues: applyMapData (upval), u369 (upval)
                        while not applyMapData() do
                            task.wait(1)
                        end

                        u369 = false
                    end)
                end
            end

            u531 = math.clamp(math.sqrt(6000 / mapScale), 0.6, 1)
            local _next_2 = next
            local v14 = nil

            for k2, i in _next_2, u319, v14 do
                if i.Parent then
                    Position_6 = i:IsA("BasePart") and i.Position or i:GetPivot().Position
                    v11 = acquireMarker(i, ImageLabel_2)
                    v12 = 0.5 + (Position_6.X - mapCentre.X) / mapScale
                    v1 = 0.5 + (Position_6.Z - mapCentre.Z) / mapScale
                    v11.Position = UDim2.new(math.clamp(v12, 0, 1), 0, math.clamp(v1, 0, 1), 0)
                end
            end

            local _next_3 = next
            local Tagged, Tagged_2 = CollectionService:GetTagged("refuel")

            for k3, j in _next_3, Tagged, Tagged_2 do
                if j.Parent then
                    if j:IsA("BasePart") or j:IsA("Model") then
                        Position_5 = j:IsA("BasePart") and j.Position or j:GetPivot().Position
                        v11 = acquireMarker(j, TextLabel)
                        v12 = 0.5 + (Position_5.X - mapCentre.X) / mapScale
                        v1 = 0.5 + (Position_5.Z - mapCentre.Z) / mapScale
                        v11.Position = UDim2.new(math.clamp(v12, 0, 1), 0, math.clamp(v1, 0, 1), 0)
                    end
                end
            end

            if workspace:GetAttribute("gamemode") ~= "Capture The Flag" then
                if workspace:GetAttribute("gamemode") == "MVP" then
                    for k4, k5 in pairs(workspace.Vehicles:GetChildren()) do
                        if k5:GetAttribute("hunted") and not k5:GetAttribute("Dead") then
                            HullNode = k5:FindFirstChild("HullNode")
                                or k5:IsA("Model") and k5.PrimaryPart or nil

                            if HullNode then
                                v11 = acquireMarker(("MVP:%*"):format(k5.Name), game.ReplicatedStorage:FindFirstChild("LastRemainingIcon") or Frame_2)
                                v12 = 0.5 + (HullNode.Position.X - mapCentre.X) / mapScale
                                v1 = 0.5 + (HullNode.Position.Z - mapCentre.Z) / mapScale
                                v2 = (math.sin((tick()) * 4) * 0.015 + 0.125) * u531
                                v11.Size = UDim2.new(v2, 0, v2, 0)
                                v11.ZIndex = 3
                                v11.Position = UDim2.new(math.clamp(v12, 0, 1), 0, math.clamp(v1, 0, 1), 0)
                                v2 = HullNode:GetAttribute("Owner")
                                    and Players:FindFirstChild((HullNode:GetAttribute("Owner")))
                                    or nil
                                allycolor = not (v2 ~= LocalPlayer) and u45
                                    or v2
                                        and not (v2.Team ~= LocalPlayer.Team) and _G.allycolor
                                        or _G.enemycolor

                                if not v11:IsA("ImageLabel") then
                                    v1 = v11:FindFirstChildOfClass("UIStroke")

                                    if v1 then
                                        v1.Color = allycolor
                                    end
                                else
                                    v11.ImageColor3 = allycolor
                                end
                            end
                        end
                    end
                end
            elseif not workspace:FindFirstChild("Interactive") then
                if workspace:GetAttribute("gamemode") == "MVP" then
                    for k6, n in pairs(workspace.Vehicles:GetChildren()) do
                        if n:GetAttribute("hunted") and not n:GetAttribute("Dead") then
                            HullNode = n:FindFirstChild("HullNode")
                                or n:IsA("Model") and n.PrimaryPart or nil

                            if HullNode then
                                v11 = acquireMarker(("MVP:%*"):format(n.Name), game.ReplicatedStorage:FindFirstChild("LastRemainingIcon") or Frame_2)
                                v12 = 0.5 + (HullNode.Position.X - mapCentre.X) / mapScale
                                v1 = 0.5 + (HullNode.Position.Z - mapCentre.Z) / mapScale
                                v2 = (math.sin((tick()) * 4) * 0.015 + 0.125) * u531
                                v11.Size = UDim2.new(v2, 0, v2, 0)
                                v11.ZIndex = 3
                                v11.Position = UDim2.new(math.clamp(v12, 0, 1), 0, math.clamp(v1, 0, 1), 0)
                                v2 = HullNode:GetAttribute("Owner")
                                    and Players:FindFirstChild((HullNode:GetAttribute("Owner")))
                                    or nil
                                allycolor = not (v2 ~= LocalPlayer) and u45
                                    or v2
                                        and not (v2.Team ~= LocalPlayer.Team) and _G.allycolor
                                        or _G.enemycolor

                                if not v11:IsA("ImageLabel") then
                                    v1 = v11:FindFirstChildOfClass("UIStroke")

                                    if v1 then
                                        v1.Color = allycolor
                                    end
                                else
                                    v11.ImageColor3 = allycolor
                                end
                            end
                        end
                    end
                end
            elseif workspace.Interactive:FindFirstChild("FlagSpawns") then
                local DeadIcon, DeadIcon_2

                for k8, i5 in pairs(workspace.Interactive.FlagSpawns:GetChildren()) do
                    if not i5:IsA("BasePart") then
                        if i5:IsA("Model") and i5.Name == "Flag" and i5.PrimaryPart then
                            DeadIcon_2 = not (i5:GetAttribute("Dead") ~= true)
                                and game.ReplicatedStorage.DeadIcon
                                or game.ReplicatedStorage.NormalIcon
                            v11 = acquireMarker(i5, DeadIcon_2, true)
                            v11.Image = "rbxassetid://73431530076762"
                            v12 = 0.5
                                + (i5.PrimaryPart.Position.X - mapCentre.X) / mapScale
                            v1 = 0.5
                                + (i5.PrimaryPart.Position.Z - mapCentre.Z) / mapScale
                            v11.Position = UDim2.new(math.clamp(v12, 0, 1), 0, math.clamp(v1, 0, 1), 0)
                            v11.ImageColor3 = i5.team.Color
                            v11.Size = UDim2.new(0.125, 0, 0.125, 0)
                            v11.ZIndex = 2

                            if i5:FindFirstChild("takenby")
                                and i5.takenby.Value
                                and i5.takenby.Value.Team ~= LocalPlayer.Team then
                                v11.ImageColor3 = Color3.fromRGB(255, 106, 0)
                            end
                        end
                    elseif i5.Name:find("Team") then
                        DeadIcon = not (i5:GetAttribute("Dead") ~= true)
                            and game.ReplicatedStorage.DeadIcon
                            or game.ReplicatedStorage.NormalIcon
                        v11 = acquireMarker(i5, DeadIcon, true)
                        v11.Image = "rbxassetid://83095788375430"
                        v12 = 0.5 + (i5.Position.X - mapCentre.X) / mapScale
                        v1 = 0.5 + (i5.Position.Z - mapCentre.Z) / mapScale
                        v11.Position = UDim2.new(math.clamp(v12, 0, 1), 0, math.clamp(v1, 0, 1), 0)
                        v11.Size = UDim2.new(0.05, 0, 0.05, 0)
                    elseif i5:IsA("Model") and i5.Name == "Flag" and i5.PrimaryPart then
                        DeadIcon_2 = not (i5:GetAttribute("Dead") ~= true)
                            and game.ReplicatedStorage.DeadIcon
                            or game.ReplicatedStorage.NormalIcon
                        v11 = acquireMarker(i5, DeadIcon_2, true)
                        v11.Image = "rbxassetid://73431530076762"
                        v12 = 0.5 + (i5.PrimaryPart.Position.X - mapCentre.X) / mapScale
                        v1 = 0.5 + (i5.PrimaryPart.Position.Z - mapCentre.Z) / mapScale
                        v11.Position = UDim2.new(math.clamp(v12, 0, 1), 0, math.clamp(v1, 0, 1), 0)
                        v11.ImageColor3 = i5.team.Color
                        v11.Size = UDim2.new(0.125, 0, 0.125, 0)
                        v11.ZIndex = 2

                        if i5:FindFirstChild("takenby")
                            and i5.takenby.Value
                            and i5.takenby.Value.Team ~= LocalPlayer.Team then
                            v11.ImageColor3 = Color3.fromRGB(255, 106, 0)
                        end
                    end
                end
            elseif workspace:GetAttribute("gamemode") == "MVP" then
                for k7, m in pairs(workspace.Vehicles:GetChildren()) do
                    if m:GetAttribute("hunted") and not m:GetAttribute("Dead") then
                        HullNode = m:FindFirstChild("HullNode")
                            or m:IsA("Model") and m.PrimaryPart or nil

                        if HullNode then
                            v11 = acquireMarker(("MVP:%*"):format(m.Name), game.ReplicatedStorage:FindFirstChild("LastRemainingIcon") or Frame_2)
                            v12 = 0.5 + (HullNode.Position.X - mapCentre.X) / mapScale
                            v1 = 0.5 + (HullNode.Position.Z - mapCentre.Z) / mapScale
                            v2 = (math.sin((tick()) * 4) * 0.015 + 0.125) * u531
                            v11.Size = UDim2.new(v2, 0, v2, 0)
                            v11.ZIndex = 3
                            v11.Position = UDim2.new(math.clamp(v12, 0, 1), 0, math.clamp(v1, 0, 1), 0)
                            v2 = HullNode:GetAttribute("Owner")
                                and Players:FindFirstChild((HullNode:GetAttribute("Owner")))
                                or nil
                            allycolor = not (v2 ~= LocalPlayer) and u45
                                or v2
                                    and not (v2.Team ~= LocalPlayer.Team) and _G.allycolor
                                    or _G.enemycolor

                            if not v11:IsA("ImageLabel") then
                                v1 = v11:FindFirstChildOfClass("UIStroke")

                                if v1 then
                                    v1.Color = allycolor
                                end
                            else
                                v11.ImageColor3 = allycolor
                            end
                        end
                    end
                end
            end

            local Team = LocalPlayer.Team
                and (string.gsub(LocalPlayer.Team.Name, " ", "")) .. "Spawn"
            local _next_4 = next
            local Children, Children_2 = workspace.Vehicles:GetChildren()

            for k9, i6 in _next_4, Children, Children_2 do
                HullNode_3 = i6:FindFirstChild("HullNode")

                if HullNode_3 then
                    v12 = if not i6:GetAttribute("BOT") then
                        game.Players:FindFirstChild((HullNode_3:GetAttribute("Owner")))
                    else
                        botOwner(i6)

                    if not v12 then
                        v1 = u35[i6]

                        if not v1 then
                            _next_6 = next
                            Children_3, Children_4 = workspace.Spawns:GetChildren()

                            for k10, i7 in _next_6, Children_3, Children_4 do
                                if i7.Name == Team then
                                    Magnitude_2 = (i7.Position - i6.HullNode.Position).Magnitude
                                    v8 = math.max(i7.Size.X, i7.Size.Y) * 6

                                    if Magnitude_2 < math.clamp(v8, 0, 600)
                                        and SpawnRules.highlight() then
                                        v8 = Instance.new("Highlight", i6)
                                        v8.FillTransparency = 0.8
                                        v8.OutlineTransparency = 1
                                        v8.Name = "hl_"
                                        v8.DepthMode = Enum.HighlightDepthMode.Occluded
                                        u35[i6] = {spawn = i7, highlight = v8}
                                        DeadIcon_6 = not (i6:GetAttribute("Dead") ~= true)
                                            and game.ReplicatedStorage.DeadIcon
                                            or game.ReplicatedStorage.NormalIcon
                                        v8 = acquireMarker(i6, DeadIcon_6, true)
                                        v9 = 0.5
                                            + (HullNode_3.Position.X - mapCentre.X) / mapScale
                                        v10 = 0.5
                                            + (HullNode_3.Position.Z - mapCentre.Z) / mapScale
                                        v8.Position = UDim2.new(math.clamp(v9, 0, 1), 0, math.clamp(v10, 0, 1), 0)

                                        if i6:GetAttribute("Dead") ~= true then
                                            v8.Rotation = 180 - HullNode_3.Orientation.Y
                                        end

                                        v8.ImageColor3 = _G.enemycolor
                                        break
                                    end
                                end
                            end
                        else
                            spawn_2 = v1.spawn
                            highlight = v1.highlight
                            Magnitude = (spawn_2.Position - i6.HullNode.Position).Magnitude
                            v5 = math.max(spawn_2.Size.X, spawn_2.Size.Y) * 6

                            if math.clamp(v5, 0, 600) <= Magnitude then
                                if highlight and highlight.Parent then
                                    highlight:Destroy()
                                end

                                u35[i6] = nil
                            elseif SpawnRules.highlight() then
                                DeadIcon_5 = not (i6:GetAttribute("Dead") ~= true)
                                    and game.ReplicatedStorage.DeadIcon
                                    or game.ReplicatedStorage.NormalIcon
                                v2 = acquireMarker(i6, DeadIcon_5, true)
                                v5 = 0.5 + (HullNode_3.Position.X - mapCentre.X) / mapScale
                                v6 = 0.5 + (HullNode_3.Position.Z - mapCentre.Z) / mapScale
                                v2.Position = UDim2.new(math.clamp(v5, 0, 1), 0, math.clamp(v6, 0, 1), 0)

                                if i6:GetAttribute("Dead") ~= true then
                                    v2.Rotation = 180 - HullNode_3.Orientation.Y
                                end

                                v2.ImageColor3 = _G.enemycolor
                            else
                                if highlight and highlight.Parent then
                                    highlight:Destroy()
                                end

                                u35[i6] = nil
                            end
                        end
                    elseif v12.Team ~= LocalPlayer.Team then
                        v1 = u35[i6]

                        if not v1 then
                            _next_6 = next
                            Children_3, Children_4 = workspace.Spawns:GetChildren()

                            for k11, i8 in _next_6, Children_3, Children_4 do
                                if i8.Name == Team then
                                    Magnitude_2 = (i8.Position - i6.HullNode.Position).Magnitude
                                    v8 = math.max(i8.Size.X, i8.Size.Y) * 6

                                    if Magnitude_2 < math.clamp(v8, 0, 600)
                                        and SpawnRules.highlight() then
                                        v8 = Instance.new("Highlight", i6)
                                        v8.FillTransparency = 0.8
                                        v8.OutlineTransparency = 1
                                        v8.Name = "hl_"
                                        v8.DepthMode = Enum.HighlightDepthMode.Occluded
                                        u35[i6] = {spawn = i8, highlight = v8}
                                        DeadIcon_6 = not (i6:GetAttribute("Dead") ~= true)
                                            and game.ReplicatedStorage.DeadIcon
                                            or game.ReplicatedStorage.NormalIcon
                                        v8 = acquireMarker(i6, DeadIcon_6, true)
                                        v9 = 0.5
                                            + (HullNode_3.Position.X - mapCentre.X) / mapScale
                                        v10 = 0.5
                                            + (HullNode_3.Position.Z - mapCentre.Z) / mapScale
                                        v8.Position = UDim2.new(math.clamp(v9, 0, 1), 0, math.clamp(v10, 0, 1), 0)

                                        if i6:GetAttribute("Dead") ~= true then
                                            v8.Rotation = 180 - HullNode_3.Orientation.Y
                                        end

                                        v8.ImageColor3 = _G.enemycolor
                                        break
                                    end
                                end
                            end
                        else
                            spawn_2 = v1.spawn
                            highlight = v1.highlight
                            Magnitude = (spawn_2.Position - i6.HullNode.Position).Magnitude
                            v5 = math.max(spawn_2.Size.X, spawn_2.Size.Y) * 6

                            if math.clamp(v5, 0, 600) <= Magnitude then
                                if highlight and highlight.Parent then
                                    highlight:Destroy()
                                end

                                u35[i6] = nil
                            elseif SpawnRules.highlight() then
                                DeadIcon_5 = not (i6:GetAttribute("Dead") ~= true)
                                    and game.ReplicatedStorage.DeadIcon
                                    or game.ReplicatedStorage.NormalIcon
                                v2 = acquireMarker(i6, DeadIcon_5, true)
                                v5 = 0.5 + (HullNode_3.Position.X - mapCentre.X) / mapScale
                                v6 = 0.5 + (HullNode_3.Position.Z - mapCentre.Z) / mapScale
                                v2.Position = UDim2.new(math.clamp(v5, 0, 1), 0, math.clamp(v6, 0, 1), 0)

                                if i6:GetAttribute("Dead") ~= true then
                                    v2.Rotation = 180 - HullNode_3.Orientation.Y
                                end

                                v2.ImageColor3 = _G.enemycolor
                            else
                                if highlight and highlight.Parent then
                                    highlight:Destroy()
                                end

                                u35[i6] = nil
                            end
                        end
                    else
                        DeadIcon_4 = not (i6:GetAttribute("Dead") ~= true)
                            and game.ReplicatedStorage.DeadIcon
                            or game.ReplicatedStorage.NormalIcon
                        v1 = acquireMarker(i6, DeadIcon_4, true)
                        v2 = 0.5 + (HullNode_3.Position.X - mapCentre.X) / mapScale
                        v3 = 0.5 + (HullNode_3.Position.Z - mapCentre.Z) / mapScale
                        v1.Position = UDim2.new(math.clamp(v2, 0, 1), 0, math.clamp(v3, 0, 1), 0)

                        if i6:GetAttribute("Dead") ~= true then
                            v1.Rotation = 180 - HullNode_3.Orientation.Y
                        end

                        if v12 ~= LocalPlayer then
                            v1.ImageColor3 = _G.allycolor
                        else
                            v1.ImageColor3 = u45
                            _, v4 = workspace.CurrentCamera.CFrame:ToOrientation()
                            v5 = math.max(workspace.CurrentCamera.FieldOfView, 5)
                            u1.Rotation = 180 - v5 - math.deg(v4)
                            v6 = 0.5 + (HullNode_3.Position.X - mapCentre.X) / mapScale
                            v7 = 0.5 + (HullNode_3.Position.Z - mapCentre.Z) / mapScale
                            u1.Position = UDim2.new(math.clamp(v6, 0, 1), 0, math.clamp(v7, 0, 1), 0)

                            if not (u259 <= 1) then
                                v7 = zero.X + u1.Position.X.Scale * u259
                                v6 = zero.Y + u1.Position.Y.Scale * u259
                                v9 = false

                                if v7 >= 0 then
                                    v9 = false

                                    if v7 <= 1 then
                                        v9 = false

                                        if v6 >= 0 then
                                            v9 = v6 <= 1
                                        end
                                    end
                                end
                            else
                                v9 = true
                            end

                            u1.Visible = v9
                            u2.Rotation = math.clamp(v5 * 2 + 180, 180, 360)
                        end
                    end
                end
            end

            if _G.drone and _G.drone.PrimaryPart then
                local drone = _G.drone
                v13 = acquireMarker(drone, game.ReplicatedStorage.OwnDroneIcon, true)
                v13.Position = UDim2.new(0.5 + (_G.drone.PrimaryPart.Position.X - mapCentre.X) / mapScale, 0, 0.5 + (_G.drone.PrimaryPart.Position.Z - mapCentre.Z) / mapScale, 0)

                if _G.controllingdrone then
                    u1.Position = v13.Position

                    if not (u259 <= 1) then
                        local v15 = zero.X + u1.Position.X.Scale * u259
                        local v16 = zero.Y + u1.Position.Y.Scale * u259
                        v14 = false

                        if v15 >= 0 then
                            v14 = false

                            if v15 <= 1 then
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

            for k12, i9 in pairs(workspace.Drones:GetChildren()) do
                if i9:IsA("Model") and i9.PrimaryPart then
                    v11 = Players

                    if v11:FindFirstChild((i9.Name:sub(6, (i9.Name:len())))) then
                        v11 = Players:FindFirstChild((i9.Name:sub(6, (i9.Name:len()))))

                        if v11.Team == LocalPlayer.Team and v11 ~= LocalPlayer then
                            v12 = acquireMarker(i9, game.ReplicatedStorage.FriendlyDroneIcon, true)
                            v12.Position = UDim2.new(0.5 + (i9.PrimaryPart.Position.X - mapCentre.X) / mapScale, 0, 0.5 + (i9.PrimaryPart.Position.Z - mapCentre.Z) / mapScale, 0)
                        end
                    end
                end
            end

            local _next_5 = next
            local scoutedTanks = shared.scoutedTanks
            local v17 = nil

            for k13, i10 in _next_5, scoutedTanks, v17 do
                Vehicles = workspace.Vehicles

                if i10:IsDescendantOf(Vehicles) then
                    DeadIcon_3 = not (i10:GetAttribute("Dead") ~= true)
                        and game.ReplicatedStorage.DeadIcon
                        or game.ReplicatedStorage.NormalIcon
                    v11 = acquireMarker(i10, DeadIcon_3, true)
                    HullNode_2 = i10:FindFirstChild("HullNode")

                    if HullNode_2 then
                        v11.Position = UDim2.new(0.5 + (HullNode_2.Position.X - mapCentre.X) / mapScale, 0, 0.5 + (HullNode_2.Position.Z - mapCentre.Z) / mapScale, 0)

                        if i10:GetAttribute("Dead") ~= true then
                            v11.Rotation = 180 - HullNode_2.Orientation.Y
                        end

                        v11.ImageColor3 = _G.enemycolor
                    end
                end
            end

            endFrame()
            debug.profileend()
        end)
    end
end)

local u641 = 0
local u642 = 0

game.ReplicatedStorage.Cap.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
    -- Line: 1308
    -- upvalues: u641 (ref), u642 (ref)
    u641 = a1
    u642 = a2
end)

local u651 = false

local function v9() -- Line: 1322
    local v1 = tonumber(shared.MinimapScale)

    if not v1 then
        return 1
    end

    return (math.clamp(v1, 0.5, 2))
end

local function sizeSmall() -- Line: 1330; upvalues: MapBG (val), LineContainer (val), LineBG (val), mapexpand (val)
    local v1 = tonumber(shared.MinimapScale)
    local v2 = 0.3 * (if v1 then math.clamp(v1, 0.5, 2) else 1)
    MapBG.Size = UDim2.new(v2, 0, v2, 0)
    LineContainer.Size = UDim2.new(v2, 0, v2, 0)
    LineBG.Size = UDim2.new(v2 + 0.012, 50, v2 + 0.012, 50)
    mapexpand.Position = UDim2.new(0.9, 0, 1 - v2 - 0.025, 0)
end

local function docked() -- Line: 1338
    return shared.mapdocked == true
end

local v10 = shared

function v10.refreshMinimap() -- Line: 1342; upvalues: u651 (ref), sizeSmall (val)
    if shared.mapdocked == true then
        return
    end

    if shared.mapPrespawn == false and not u651 then
        sizeSmall()
    end
end

local function applySmall()
    -- Line: 1349
    -- upvalues: u259 (ref), zero (ref), u262 (ref), reparentOverlays (val), Frame (val), MapBG (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val), UICorner (val), LineContainer (val), LineBG (val)
    -- upvalues: sizeSmall (val), u651 (ref)
    if shared.mapdocked == true then
        return
    end

    u259 = 1
    zero = Vector2.zero

    if u262 ~= false then
        u262 = false
        reparentOverlays(Frame, MapBG)

        Frame.Visible = false
    end

    Frame.Size = UDim2.new(u259, 0, u259, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    local v1 = true

    if not (u259 > 1) then
        v1 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v1
    updateGrid()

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
    u651 = false
    _G.minimapshowing = false
end

local function applyLarge()
    -- Line: 1374
    -- upvalues: u259 (ref), zero (ref), u262 (ref), reparentOverlays (val), Frame (val), MapBG (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val), UICorner (val), LineContainer (val), LineBG (val), u651 (ref)
    -- upvalues: UserInputService (val)
    if shared.mapdocked == true then
        return
    end

    u259 = 1
    zero = Vector2.zero

    if u262 ~= false then
        u262 = false
        reparentOverlays(Frame, MapBG)

        Frame.Visible = false
    end

    Frame.Size = UDim2.new(u259, 0, u259, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    local v1 = true

    if not (u259 > 1) then
        v1 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v1
    updateGrid()

    MapBG.Size = UDim2.new(0.6, 0, 0.6, 0)
    MapBG.AnchorPoint = Vector2.new(0.5, 0.5)
    MapBG.Position = UDim2.new(0.5, 0, 0.4, 0)
    UICorner.CornerRadius = UDim.new(0.01, 0)
    LineContainer.AnchorPoint = Vector2.new(0.5, 0.5)
    LineContainer.Size = UDim2.new(0.6, 0, 0.6, 0)
    LineContainer.Position = UDim2.new(0.5, 0, 0.4, 0)
    LineContainer.Visible = true
    LineBG.Size = UDim2.new(0.6, 50, 0.6, 50)
    LineBG.AnchorPoint = Vector2.new(0.5, 0.5)
    LineBG.Position = UDim2.new(0.5, 0, 0.4, 0)
    LineBG.Visible = true

    if MapBG.Parent:FindFirstChild("MapBGDetail") then
        MapBG.Parent.MapBGDetail.Visible = false
    end

    shared.mapPrespawn = false
    u651 = true
    _G.minimapshowing = true
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    UserInputService.MouseIconEnabled = true
end

local function applyPrespawn()
    -- Line: 1404
    -- upvalues: applySmall (val), u259 (ref), zero (ref), u262 (ref), reparentOverlays (val), Frame (val), MapBG (val)
    -- upvalues: ClipsDescendants (val), updateGrid (val), UICorner (val), LineContainer (val), LineBG (val), u651 (ref)
    if shared.mapdocked == true then
        return
    end

    if _G.spectating then
        applySmall()
        return
    end

    u259 = 1
    zero = Vector2.zero

    if u262 ~= false then
        u262 = false
        reparentOverlays(Frame, MapBG)

        Frame.Visible = false
    end

    Frame.Size = UDim2.new(u259, 0, u259, 0)
    Frame.Position = UDim2.new(zero.X, 0, zero.Y, 0)
    local v1 = true

    if not (u259 > 1) then
        v1 = ClipsDescendants
    end

    MapBG.ClipsDescendants = v1
    updateGrid()

    MapBG.Size = UDim2.new(0.6, 0, 0.6, 0)
    MapBG.AnchorPoint = Vector2.new(0.5, 0.5)
    MapBG.Position = UDim2.new(0.5, 0, 0.4, 0)
    UICorner.CornerRadius = UDim.new(0.01, 0)

    if MapBG.Parent:FindFirstChild("MapBGDetail") then
        MapBG.Parent.MapBGDetail.Visible = true
    end

    shared.mapPrespawn = true
    LineContainer.Visible = false
    LineBG.Visible = false
    u651 = false
    _G.minimapshowing = false
end

applyPrespawn()

local v11 = shared

function v11.restoremap() -- Line: 1433; upvalues: LocalPlayer (val), applyPrespawn (val)
    local v1 = true
    local Vehicles = workspace.Vehicles
    local Attribute = LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name)

    if Vehicles:FindFirstChild(Attribute) == nil then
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

v11 = _G

function v11.spectateMap(a1) -- Line: 1441; upvalues: applySmall (val), LocalPlayer (val), applyPrespawn (val)
    if a1 then
        applySmall()
        return
    end

    local v1 = true
    local Vehicles = workspace.Vehicles
    local Attribute = LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name)

    if Vehicles:FindFirstChild(Attribute) == nil then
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

local u675 = 0
local u676 = nil
local u677 = nil

function mapstuff()
    -- Line: 1455
    -- upvalues: LocalPlayer (val), u33 (ref), applyPrespawn (val), applyLarge (val), applySmall (val), u676 (ref)
    -- upvalues: u677 (ref), u651 (ref), mapexpand (val)
    local v1
    local __G = _G

    function __G.minimap()
        -- Line: 1456
        -- upvalues: LocalPlayer (upval), u33 (upval), applyPrespawn (upval), applyLarge (upval), applySmall (upval)
        -- upvalues: u676 (upval), u677 (upval), u651 (upval)
        local v1 = true
        local Vehicles = workspace.Vehicles
        local Attribute = LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name)

        if Vehicles:FindFirstChild(Attribute) == nil then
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

        if _G.LAST_INPUT == Enum.UserInputType.Touch then
            if _G.mapexpand then
                applyLarge()
                return
            end

            applySmall()

            return
        end

        local keybindSystem = _G.keybindSystem and _G.keybindSystem:isActionActive("minimap")

        if keybindSystem then
            u676 = tick()
            u677 = u651

            applyLarge()

            return
        end

        if not u676 then
            applySmall()
            return
        end

        local v2 = tick() - u676
        u676 = nil

        if if not (v2 < 0.3) then false else not u677 then
            applyLarge()
            return
        end

        applySmall()
    end

    if _G.LAST_INPUT ~= Enum.UserInputType.Touch then
        mapexpand.Visible = false
    else
        v1 = true
        local Vehicles = workspace.Vehicles
        local Attribute = LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name)

        if Vehicles:FindFirstChild(Attribute) == nil then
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
    v1 = mapexpand.MouseButton1Down:Connect(function() -- Line: 1504
        _G.mapexpand = true
        _G.minimap()
    end)
    local v2 = mapexpand.MouseButton1Up:Connect(function() -- Line: 1510
        _G.mapexpand = false
        _G.minimap()
    end)

    table.insert(_G.map_expand_c, v1)
    table.insert(_G.map_expand_c, v2)
end

mapstuff()

workspace.Vehicles.ChildAdded:Connect(function(a1)
    -- Line: 1522
    -- upvalues: LocalPlayer (val), u675 (ref), u33 (ref), applyLarge (val), applySmall (val)
    local Name = a1.Name
    local Attribute = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name

    if Name == Attribute then
        u675 = u675 + 1
        mapstuff()

        u33 = true
        local keybindSystem = _G.keybindSystem and _G.keybindSystem:isActionActive("minimap")

        if not keybindSystem then
            applySmall()
        else
            applyLarge()
        end

        task.spawn(function() -- Line: 1538
        end)
    end
end)

task.spawn(function() -- Line: 1544; upvalues: LocalPlayer (val), mapexpand (val)
    local Attribute, Character, Vehicles, v1

    while task.wait(0.5) do
        if _G.LAST_INPUT ~= Enum.UserInputType.Touch then
            mapexpand.Visible = false
        else
            v1 = true
            Vehicles = workspace.Vehicles
            Attribute = LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name)

            if Vehicles:FindFirstChild(Attribute) == nil then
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
    -- Line: 1554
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
    local Vehicles = workspace.Vehicles
    local Attribute = LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name)

    if Vehicles:FindFirstChild(Attribute) == nil then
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
    -- Line: 1571
    -- upvalues: applyMapData (ref), u369 (ref), u33 (ref), LocalPlayer (val), applyPrespawn (val)
    if a1 == "enable" then
        if not applyMapData() and not u369 then
            u369 = true
            task.spawn(function() -- Line: 543; upvalues: applyMapData (upval), u369 (upval)
                while not applyMapData() do
                    task.wait(1)
                end

                u369 = false
            end)
        end

        u33 = true
        task.wait(3)

        return
    end

    if a1 == "disable" then
        task.wait(0.5)

        local v1 = true
        local Vehicles = workspace.Vehicles
        local Attribute = LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name)

        if Vehicles:FindFirstChild(Attribute) == nil then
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
    -- Line: 1586
    -- upvalues: u651 (ref), UserInputService (val)
    if u651 then
        UserInputService.MouseBehavior = shared.mapDragging
            and Enum.MouseBehavior.LockCurrentPosition
            or Enum.MouseBehavior.Default
        UserInputService.MouseIconEnabled = true
    end
end)