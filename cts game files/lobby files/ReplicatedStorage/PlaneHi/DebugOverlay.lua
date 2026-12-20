-- Script path: game:GetService("ReplicatedStorage").PlaneHi.DebugOverlay
-- Decompile time: 21.44 ms

local alive
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local u10 = {}
local u14 = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular)
local u18 = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Medium)
local u23 = Color3.fromRGB(230, 224, 210)
local u28 = Color3.fromRGB(255, 178, 30)
local u33 = Color3.fromRGB(13, 12, 10)
local u34 = {}
u10._hookedAt = (-1 / 0)
local u36 = nil
local u37 = false

local function screen() -- Line: 40; upvalues: u36 (ref), Players (val), u34 (val)
    local v1

    if u36 and u36.Parent then
        return u36
    end

    local LocalPlayer = Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not LocalPlayer then
        return nil
    end

    u36 = Instance.new("ScreenGui")
    u36.Name = "PlaneDebugOverlay"
    u36.IgnoreGuiInset = true
    u36.ResetOnSpawn = false
    u36.DisplayOrder = 2

    u36:AddTag("main_ui")

    u36.Parent = LocalPlayer

    for k in pairs(u34) do
        v1 = rawget(k, "_p")
        v1._ui = nil
    end

    return u36
end

local u39 = {
    Visible = true,
    Length = 1,
    Thickness = 2,
    Transparency = 0,
    Height = 1,
    Radius = 0.5,
    ZIndex = 0,
    AlwaysOnTop = true,
    Name = "",
    Position = Vector3.new(0, 0, 0),
    Hot = false,
}
u39.Color3 = Color3.new(1, 1, 1)
u39.CFrame = CFrame.identity
u39.Dir = Vector2.new(1, -1)
local u50 = {}

function u50.FindFirstChild(a1, a2) -- Line: 65
    for i, v in ipairs((rawget(a1, "_kids"))) do
        if v.Name == a2 then
            return v
        end
    end

    return nil
end

function u50.Destroy(a1) -- Line: 72; upvalues: u34 (val)
    local v1 = rawget(a1, "_p")

    for i, v in ipairs((rawget(a1, "_kids"))) do
        v:Destroy()
    end

    table.clear((rawget(a1, "_kids")))

    if v1._ui then
        v1._ui:Destroy()

        v1._ui = nil
    end

    v1.Parent = nil
    u34[a1] = nil
end

local u53 = {}

function u53.__index(a1, a2) -- Line: 82; upvalues: u50 (val)
    local v1 = u50[a2]

    if v1 then
        return v1
    end

    return rawget(a1, "_p")[a2]
end

function u53.__newindex(a1, a2, a3) -- Line: 87; upvalues: u34 (val)
    local v1 = rawget(a1, "_p")

    if a2 ~= "Parent" then
        v1[a2] = a3
        return
    end

    local Parent = v1.Parent

    if type(Parent) == "table" and Parent ~= a3 then
        local v2 = rawget(Parent, "_kids")
        local v3 = table.find(v2, a1)

        if v3 then
            table.remove(v2, v3)
        end
    end

    if type(a3) == "table" then
        table.insert(rawget(a3, "_kids"), a1)
    end

    v1.Parent = a3

    if a3 ~= nil then
        u34[a1] = true
        return
    end

    u34[a1] = nil
end

local function make(a1) -- Line: 104; upvalues: u37 (ref), RunService (val), u10 (val), u39 (val), u53 (val)
    if not u37 then
        u37 = true
        RunService:BindToRenderStep(
            "PlaneDebugOverlay",
            Enum.RenderPriority.Last.Value + 100,
            function() -- Line: 111; upvalues: u10 (upval)
                if 0.25 < os.clock() - u10._hookedAt then
                    u10._render()
                end
            end
        )
    end

    local v1 = table.clone(u39)
    v1._kind = a1

    return (setmetatable(
        {_p = v1, _kids = {}},
        u53
    ))
end

function u10.line() -- Line: 120; upvalues: make (val)
    return (make("line"))
end

function u10.cone() -- Line: 121; upvalues: make (val)
    return (make("cone"))
end

function u10.tag() -- Line: 122; upvalues: make (val)
    return (make("tag"))
end

local function adorneeOf(a1) -- Line: 125
    local Adornee = a1.Adornee

    if Adornee == nil and type(a1.Parent) == "table" then
        local Parent_2 = a1.Parent
        Adornee = rawget(Parent_2, "_p").Adornee
    end

    if typeof(Adornee) == "Instance" and Adornee:IsA("BasePart") and Adornee.Parent then
        return Adornee
    end

    return nil
end

function alive(a1) -- Line: 132; upvalues: alive (val)
    local Parent = a1.Parent

    if Parent == nil then
        return false
    end

    if type(Parent) == "table" then
        return alive((rawget(Parent, "_p"))) and rawget(Parent, "_p").Visible ~= false
    end

    return true
end

local function project(a1, a2, a3) -- Line: 140
    local CFrame_2 = a1.CFrame
    local LookVector = CFrame_2.LookVector
    local v1 = (a2 - CFrame_2.Position):Dot(LookVector)
    local v2 = (a3 - CFrame_2.Position):Dot(LookVector)

    if v1 < 0.2 and v2 < 0.2 then
        return nil
    end

    local v3 = if not (v1 < 0.2) then a2 else a2 + (a3 - a2) * ((0.2 - v1) / (v2 - v1))
    local v4 = a1:WorldToViewportPoint(v3)
    local v5 = a1:WorldToViewportPoint(if not (v2 < 0.2) then a3 else a3 + (v3 - a3) * ((0.2 - v2) / (v1 - v2)))

    return (Vector2.new(v4.X, v4.Y)), Vector2.new(v5.X, v5.Y)
end

local function lineUi(a1) -- Line: 151; upvalues: u36 (ref)
    if a1._ui then
        return a1._ui
    end

    local Frame = Instance.new("Frame")
    Frame.Name = "l"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.BorderSizePixel = 0
    Frame.ZIndex = 1
    Frame.Parent = u36
    a1._ui = Frame

    return Frame
end

local function coneUi(a1) -- Line: 163; upvalues: u36 (ref)
    if a1._ui then
        return a1._ui
    end

    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "h"
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = "rbxasset://textures/triangle.png"
    ImageLabel.ZIndex = 2
    ImageLabel.Parent = u36
    a1._ui = ImageLabel

    return ImageLabel
end

local function text(a1, a2, a3, a4) -- Line: 176
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = a2
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = a3
    TextLabel.TextSize = 12
    TextLabel.AutomaticSize = Enum.AutomaticSize.XY
    TextLabel.Size = UDim2.fromOffset(0, 0)
    TextLabel.TextStrokeTransparency = 0.6
    TextLabel.ZIndex = a4
    TextLabel.Parent = a1

    return TextLabel
end

local function tagUi(a1) -- Line: 190; upvalues: u18 (val), u14 (val), u36 (ref)
    local v1, v2, v3, v4

    if a1._ui then
        return a1._ui
    end

    local Folder = Instance.new("Folder")
    Folder.Name = "t"
    local Frame = Instance.new("Frame")
    Frame.Name = "box"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Size = UDim2.fromOffset(9, 9)
    Frame.BackgroundTransparency = 1
    Frame.ZIndex = 3
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Thickness = 1.5
    UIStroke.Parent = Frame
    Frame.Parent = Folder
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "lead"
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.BorderSizePixel = 0
    Frame_2.ZIndex = 3
    Frame_2.Parent = Folder

    for i, v in ipairs({{"a", u18}, {"b", u14}}) do
        v4 = v[1]
        v1 = v[2]
        v3 = Instance.new("TextLabel")
        v3.Name = v4
        v3.BackgroundTransparency = 1
        v3.FontFace = v1
        v3.TextSize = 12
        v3.AutomaticSize = Enum.AutomaticSize.XY
        v3.Size = UDim2.fromOffset(0, 0)
        v3.TextStrokeTransparency = 0.6
        v3.ZIndex = 4
        v3.Parent = Folder
        v3.TextStrokeTransparency = 1
        v3.BorderSizePixel = 0
        v2 = Instance.new("UIPadding")
        v4 = UDim.new(0, 4)
        v1 = UDim.new(0, 4)
        v2.PaddingLeft = v4
        v2.PaddingRight = v1
        v4 = UDim.new(0, 1)
        v1 = UDim.new(0, 1)
        v2.PaddingTop = v4
        v2.PaddingBottom = v1
        v2.Parent = v3
    end

    Folder.Parent = u36
    a1._ui = Folder

    return Folder
end

local function hide(a1) -- Line: 226
    local _ui = a1._ui

    if not _ui then
        return
    end

    if _ui:IsA("GuiObject") then
        _ui.Visible = false
        return
    end

    for i, v in ipairs(_ui:GetChildren()) do
        v.Visible = false
    end
end

local function drawLine(a1, a2, a3) -- Line: 236; upvalues: project (val), u36 (ref)
    local _ui_2
    local v1 = a3.CFrame * a2.CFrame
    local Position = v1.Position
    local v2, v3 = project(a1, Position, Position + v1.LookVector * a2.Length)

    if not v2 then
        local _ui = a2._ui

        if not _ui then
            return
        end

        if _ui:IsA("GuiObject") then
            _ui.Visible = false
            return
        end

        for i, v in ipairs(_ui:GetChildren()) do
            v.Visible = false
        end

        return
    end

    if not a2._ui then
        v1 = Instance.new("Frame")
        v1.Name = "l"
        v1.AnchorPoint = Vector2.new(0.5, 0.5)
        v1.BorderSizePixel = 0
        v1.ZIndex = 1
        v1.Parent = u36
        a2._ui = v1
        _ui_2 = v1
    else
        _ui_2 = a2._ui
    end

    local v4 = v3 - v2
    local Magnitude = v4.Magnitude
    _ui_2.Visible = Magnitude >= 0.5
    _ui_2.Position = UDim2.fromOffset((v2.X + v3.X) * 0.5, (v2.Y + v3.Y) * 0.5)
    _ui_2.Size = UDim2.fromOffset(Magnitude, (math.max(1, a2.Thickness * 0.5)))
    _ui_2.Rotation = math.deg((math.atan2(v4.Y, v4.X)))
    _ui_2.BackgroundColor3 = a2.Color3
    _ui_2.BackgroundTransparency = a2.Transparency
end

local function drawCone(a1, a2, a3) -- Line: 253; upvalues: project (val), u36 (ref)
    local _ui_3
    local v1 = a3.CFrame * a2.CFrame
    local Position = v1.Position
    local v2, v3 = project(a1, Position, Position + v1.LookVector * a2.Height)

    if not v2 then
        local _ui = a2._ui

        if not _ui then
            return
        end

        if _ui:IsA("GuiObject") then
            _ui.Visible = false
            return
        end

        for i2, i3 in ipairs(_ui:GetChildren()) do
            i3.Visible = false
        end

        return
    end

    local v4 = v3 - v2
    local Magnitude = v4.Magnitude

    if Magnitude < 0.001 then
        local _ui_2 = a2._ui

        if not _ui_2 then
            return
        end

        if _ui_2:IsA("GuiObject") then
            _ui_2.Visible = false
            return
        end

        for i, v in ipairs(_ui_2:GetChildren()) do
            v.Visible = false
        end

        return
    end

    local v5 = v4 / Magnitude
    local v6 = math.clamp(Magnitude, 6, 11)

    if not a2._ui then
        local ImageLabel = Instance.new("ImageLabel")
        ImageLabel.Name = "h"
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.Image = "rbxasset://textures/triangle.png"
        ImageLabel.ZIndex = 2
        ImageLabel.Parent = u36
        a2._ui = ImageLabel
        _ui_3 = ImageLabel
    else
        _ui_3 = a2._ui
    end

    _ui_3.Visible = true
    local v7 = v3 - v5 * (v6 * 0.5)
    _ui_3.Position = UDim2.fromOffset(v7.X, v7.Y)
    _ui_3.Size = UDim2.fromOffset(v6 * 0.85, v6)
    _ui_3.Rotation = math.deg((math.atan2(v4.Y, v4.X))) + 90
    _ui_3.ImageColor3 = a2.Color3
    _ui_3.ImageTransparency = a2.Transparency
end

local function drawTag(a1, a2, a3) -- Line: 274; upvalues: tagUi (val), u28 (val), u33 (val), u23 (val)
    local v1, v2 = a1:WorldToViewportPoint((a3.CFrame:PointToWorldSpace(a2.Position)))

    if v2 and not (v1.Z < 0.2) then
        local v3
        v2 = tagUi(a2)
        local Color3_2 = a2.Color3
        local Hot = a2.Hot
        local Dir = a2.Dir
        local box = v2.box
        local lead = v2.lead
        local a = v2.a
        local b = v2.b
        box.Visible = true
        lead.Visible = true
        a.Visible = true
        b.Visible = true
        box.Position = UDim2.fromOffset(v1.X, v1.Y)
        box.UIStroke.Color = Color3_2
        local v4 = Vector2.new(v1.X + Dir.X * 5, v1.Y + Dir.Y * 5)
        v2 = Vector2.new(v1.X + Dir.X * 22, v1.Y + Dir.Y * 24)
        v1 = v2 - v4
        lead.Position = UDim2.fromOffset((v4.X + v2.X) * 0.5, (v4.Y + v2.Y) * 0.5)
        lead.Size = UDim2.fromOffset(v1.Magnitude, 1)
        lead.Rotation = math.deg((math.atan2(v1.Y, v1.X)))
        lead.BackgroundColor3 = Color3_2
        local Lines = a2.Lines or {}
        local v5 = Lines[1] or ""
        local v6 = Lines[2]
        a.Text = v5
        b.Text = v6 or ""
        a.BackgroundTransparency = 0
        a.BackgroundColor3 = Hot and u28 or u33
        a.TextColor3 = Hot and u33 or Color3_2
        b.BackgroundTransparency = if b.Text ~= "" then 0.1 else 1
        b.BackgroundColor3 = u33
        b.TextColor3 = Hot and u28 or u23
        v5 = Vector2.new(if not (0 <= Dir.X) then 1 else 0, 1)
        local v7 = Vector2.new(v4, 1)
        a.AnchorPoint = v5
        b.AnchorPoint = v7
        v4 = v2.X + (if not v3 then -3 else 3)
        v3 = Dir.Y < 0 and v2.Y - 18 or v2.Y + 14
        a.Position = UDim2.fromOffset(v4, v3)
        b.Position = UDim2.fromOffset(v4, v3 + 17)

        return
    end

    local _ui = a2._ui

    if not _ui then
        return
    end

    if _ui:IsA("GuiObject") then
        _ui.Visible = false
        return
    end

    for i, v in ipairs(_ui:GetChildren()) do
        v.Visible = false
    end
end

function u10._render()
    -- Line: 308
    -- upvalues: u34 (val), screen (val), alive (val), drawLine (val), drawCone (val), drawTag (val)
    if next(u34) == nil then
        return
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera and screen() then
        local Adornee, Parent_2, Parent_3, _ui, v1, v2

        for k in pairs(u34) do
            v1 = rawget(k, "_p")
            Adornee = v1.Adornee

            if Adornee == nil and type(v1.Parent) == "table" then
                Parent_2 = v1.Parent
                Adornee = rawget(Parent_2, "_p").Adornee
            end

            v2 = if typeof(Adornee) ~= "Instance" then
                nil
            else
                if not Adornee:IsA("BasePart") then
                    nil
                else
                    if not Adornee.Parent then nil else Adornee

            if not v2 then
                _ui = v1._ui

                if _ui then
                    if not _ui:IsA("GuiObject") then
                        for i, v in ipairs(_ui:GetChildren()) do
                            v.Visible = false
                        end
                    else
                        _ui.Visible = false
                    end
                end
            elseif not v1.Visible then
                _ui = v1._ui

                if _ui then
                    if not _ui:IsA("GuiObject") then
                        for i2, i3 in ipairs(_ui:GetChildren()) do
                            i3.Visible = false
                        end
                    else
                        _ui.Visible = false
                    end
                end
            else
                Parent_3 = v1.Parent

                if not (if Parent_3 ~= nil then
                    if type(Parent_3) ~= "table" then
                        true
                    else
                        alive((rawget(Parent_3, "_p")))
                            and rawget(Parent_3, "_p").Visible ~= false
                else
                    false) then
                    _ui = v1._ui

                    if _ui then
                        if not _ui:IsA("GuiObject") then
                            for i4, j in ipairs(_ui:GetChildren()) do
                                j.Visible = false
                            end
                        else
                            _ui.Visible = false
                        end
                    end
                elseif v1._kind == "line" then
                    drawLine(CurrentCamera, v1, v2)
                elseif v1._kind ~= "cone" then
                    drawTag(CurrentCamera, v1, v2)
                else
                    drawCone(CurrentCamera, v1, v2)
                end
            end
        end
    end
end

function u10.renderFromCamera() -- Line: 328; upvalues: u10 (val)
    u10._hookedAt = os.clock()
    u10._render()
end

return u10