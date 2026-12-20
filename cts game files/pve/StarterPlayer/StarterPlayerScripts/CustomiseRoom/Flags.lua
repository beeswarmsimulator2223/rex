-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.CustomiseRoom.Flags
-- Decompile time: 17.34 ms

local fill
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Vehicle = require(script.Parent.Vehicle)
local u20 = {}
local LocalPlayer = Players.LocalPlayer
local u22 = {on = false, buttons = {}}
local u25 = RaycastParams.new()
u25.FilterType = Enum.RaycastFilterType.Include

local function sourceDir(a1) -- Line: 27; upvalues: Vehicle (val)
    local v1 = Vehicle.source(a1)
    return v1 and v1.PrimaryPart
end

local function anchorOf(a1) -- Line: 32
    local PrimaryPart = a1.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local change = PrimaryPart:FindFirstChild("change")

    if change and change:IsA("Attachment") then
        return change.WorldPosition
    end

    return PrimaryPart.Position
end

local function strip(a1) -- Line: 44
    for i, j in a1:GetDescendants() do
        if j:IsA("BaseScript") or j:IsA("ObjectValue") then
            j:Destroy()
        end
    end
end

local function project(a1, a2, a3) -- Line: 52; upvalues: GuiService (val)
    local v1, v2 = a1:WorldToViewportPoint(a2)

    if v2 and not (v1.Z <= 0) then
        local GuiInset = GuiService:GetGuiInset()
        local AbsolutePosition = a3 and a3.AbsolutePosition or Vector2.zero

        return Vector2.new(v1.X, v1.Y) - GuiInset - AbsolutePosition,
            Vector2.new(v1.X, v1.Y) - GuiInset, v1.Z
    end

    return nil
end

local function hidden(a1, a2, a3) -- Line: 62; upvalues: u22 (val), u25 (val), Vehicle (val)
    if not u22.v then
        return true
    end

    local Position = a3.CFrame.Position
    local PrimaryPart = a1.PrimaryPart
    local SurfaceGui = PrimaryPart and PrimaryPart:FindFirstChild("SurfaceGui")

    if SurfaceGui
        and SurfaceGui:IsA("SurfaceGui")
        and ((PrimaryPart.CFrame:VectorToWorldSpace((Vector3.FromNormalId(SurfaceGui.Face)))):Dot(Position - PrimaryPart.Position))
            <= 0 then
        return true
    end

    local v1 = a2 - Position
    u25.FilterDescendantsInstances = Vehicle.targets(u22.v)
    local v2 = workspace:Raycast(Position, v1, u25)
    local v3 = false

    if v2 ~= nil then
        v3 = false

        if v2.Distance < v1.Magnitude - 1 then
            v3 = not v2.Instance:IsDescendantOf(a1)
        end
    end

    return v3
end

local function closePicker() -- Line: 81; upvalues: u22 (val)
    local picker = u22.picker
    u22.picker = nil

    if picker and picker.gui then
        picker.gui:Destroy()
    end
end

function fill(a1) -- Line: 89; upvalues: Vehicle (val), u22 (val), fill (val)
    local Frame, ImageButton, TextLabel, UICorner, v1, v2
    local scroll = a1.scroll

    for i, j in scroll:GetChildren() do
        if j:IsA("GuiObject") then
            j:Destroy()
        end
    end

    local v3 = Vehicle.flagParts(a1.entry.model)

    if not v3 then
        return
    end

    local Attribute = a1.entry.model:GetAttribute("flag")

    for k, n in v3:GetChildren() do
        if n:IsA("ImageLabel") or n:IsA("ImageButton") then
            Frame = Instance.new("Frame")
            Frame.Name = n.Name
            Frame.BackgroundTransparency = 1
            Frame.Parent = scroll
            ImageButton = Instance.new("ImageButton")
            ImageButton.Size = UDim2.new(1, 0, 1, -16)
            ImageButton.Position = UDim2.fromOffset(0, 0)
            ImageButton.Image = n.Image
            ImageButton.ScaleType = Enum.ScaleType.Fit
            ImageButton.BackgroundColor3 = Color3.fromRGB(32, 35, 40)
            ImageButton.BorderSizePixel = 0
            ImageButton.AutoButtonColor = false
            ImageButton.Parent = Frame
            UICorner = Instance.new("UICorner")
            UICorner.CornerRadius = UDim.new(0, 2)
            UICorner.Parent = ImageButton
            v1 = n.Name == Attribute
            TextLabel = Instance.new("TextLabel")
            TextLabel.AnchorPoint = Vector2.new(0.5, 1)
            TextLabel.Position = UDim2.new(0.5, 0, 1, 0)
            TextLabel.Size = UDim2.new(1, 0, 0, 14)
            TextLabel.BackgroundTransparency = 1
            TextLabel.Font = v1 and Enum.Font.GothamBlack or Enum.Font.GothamBold
            TextLabel.Text = n.Name
            TextLabel.TextSize = if not v1 then 12 else 13
            v2 = v1 and Color3.fromRGB(255, 200, 60) or Color3.fromRGB(240, 240, 245)
            TextLabel.TextColor3 = v2
            TextLabel.TextStrokeTransparency = 0.6
            TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            TextLabel.Parent = Frame

            ImageButton.Activated:Connect(function()
                -- Line: 139
                -- upvalues: a1 (val), Vehicle (upval), n (val), u22 (upval), fill (upval)
                local entry = a1.entry

                if Vehicle.setFlag(entry.model, n.Name)
                    and u22.ctx
                    and u22.ctx.pick then
                    u22.ctx.pick(entry, n.Name)
                end

                if u22.picker == a1 then
                    fill(a1)
                end
            end)
        end
    end
end

local function openPicker(a1)
    -- Line: 151
    -- upvalues: u22 (val), Vehicle (val), strip (val), fill (val), LocalPlayer (val)
    local picker = u22.picker
    u22.picker = nil

    if picker and picker.gui then
        picker.gui:Destroy()
    end

    local v1 = Vehicle.source(a1.name)
    local PrimaryPart = v1 and v1.PrimaryPart
    local FlagPicker = PrimaryPart and PrimaryPart:FindFirstChild("FlagPicker")

    if FlagPicker and FlagPicker:IsA("ScreenGui") then
        local v2 = FlagPicker:Clone()
        strip(v2)

        v2.Name = "customiseflag"
        v2.ResetOnSpawn = false
        v2.Enabled = true
        local Frame = v2:FindFirstChild("Frame")
        local ScrollingFrame = Frame and Frame:FindFirstChild("ScrollingFrame")
        local TextButton = Frame and Frame:FindFirstChild("TextButton")

        if Frame and ScrollingFrame then
            Frame.Visible = false
            local u58 = {gui = v2, panel = Frame, scroll = ScrollingFrame, entry = a1}
            u22.picker = u58

            if TextButton then
                TextButton.Activated:Connect(function() -- Line: 174; upvalues: u22 (upval), u58 (val)
                    if u22.picker == u58 then
                        local picker = u22.picker
                        u22.picker = nil

                        if picker and picker.gui then
                            picker.gui:Destroy()
                        end
                    end
                end)
            end

            fill(u58)

            v2.Parent = LocalPlayer:WaitForChild("PlayerGui")

            return
        end

        v2:Destroy()
    end
end

local function makeButton(a1) -- Line: 184; upvalues: Vehicle (val), strip (val), u22 (val), openPicker (val)
    local v1 = Vehicle.source(a1.name)
    local PrimaryPart = v1 and v1.PrimaryPart
    local flag_decor = PrimaryPart and PrimaryPart:FindFirstChild("flag_decor")
    local v2 = flag_decor and flag_decor:FindFirstChild("Button")

    if v2 and v2:IsA("GuiButton") then
        local v3 = v2:Clone()
        strip(v3)

        v3.Name = "flagbutton"
        v3.Visible = false
        v3.Parent = u22.ctx.gui()

        v3.Activated:Connect(function() -- Line: 196; upvalues: u22 (upval), a1 (val), openPicker (upval)
            if u22.picker and u22.picker.entry == a1 then
                local picker = u22.picker
                u22.picker = nil

                if picker and picker.gui then
                    picker.gui:Destroy()
                    return
                end

                return
            end

            openPicker(a1)
        end)

        return v3
    end

    return nil
end

local function render() -- Line: 206; upvalues: u22 (val), project (val), hidden (val)
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera and u22.v and u22.ctx then
        local Parent_2, PrimaryPart_2, change_2, model_2, v1, v2, v3
        local v4 = u22.ctx.gui()
        local hidden_2 = u22.ctx.hidden and u22.ctx.hidden()

        if hidden_2 and u22.picker then
            local picker = u22.picker
            u22.picker = nil

            if picker and picker.gui then
                picker.gui:Destroy()
            end
        end

        local v5 = nil
        local v6 = nil

        for i, j in u22.buttons, v5, v6 do
            model_2 = i.model
            Parent_2 = model_2

            if Parent_2 then
                Parent_2 = model_2.Parent

                if Parent_2 then
                    PrimaryPart_2 = model_2.PrimaryPart

                    if PrimaryPart_2 then
                        change_2 = PrimaryPart_2:FindFirstChild("change")
                        Parent_2 = if not change_2 then
                            PrimaryPart_2.Position
                        else
                            if not change_2:IsA("Attachment") then
                                PrimaryPart_2.Position
                            else
                                change_2.WorldPosition
                    else
                        Parent_2 = nil
                    end
                end
            end

            v1 = false

            if Parent_2 and not hidden_2 then
                v2, v3 = project(CurrentCamera, Parent_2, v4)

                if v2 then
                    if not u22.ctx.blocked then
                        if not hidden(model_2, Parent_2, CurrentCamera) then
                            j.Position = UDim2.fromOffset(v2.X, v2.Y)
                            v1 = true
                        end
                    elseif not u22.ctx.blocked(v3)
                        and not hidden(model_2, Parent_2, CurrentCamera) then
                        j.Position = UDim2.fromOffset(v2.X, v2.Y)
                        v1 = true
                    end
                end
            end

            j.Visible = v1
        end

        local picker_2 = u22.picker

        if picker_2 then
            local model = picker_2.entry.model
            local Parent = model

            if Parent then
                Parent = model.Parent

                if Parent then
                    local PrimaryPart = model.PrimaryPart

                    if PrimaryPart then
                        local change = PrimaryPart:FindFirstChild("change")
                        Parent = if not change then
                            PrimaryPart.Position
                        else
                            if not change:IsA("Attachment") then
                                PrimaryPart.Position
                            else
                                change.WorldPosition
                    else
                        Parent = nil
                    end
                end
            end

            if not Parent then
                local picker_3 = u22.picker
                u22.picker = nil

                if picker_3 and picker_3.gui then
                    picker_3.gui:Destroy()
                end

                return
            end

            v5 = project(CurrentCamera, Parent + CurrentCamera.CFrame.RightVector * 1, picker_2.gui)

            if v5 then
                picker_2.panel.Visible = true
                picker_2.panel.Position = UDim2.fromOffset(v5.X, v5.Y)

                return
            end

            picker_2.panel.Visible = false
        end
    end
end

function u20.refresh() -- Line: 247; upvalues: u22 (val), Vehicle (val), makeButton (val)
    if u22.on and u22.v then
        local v1 = {}

        for i, j in u22.v.decors do
            if j.model and Vehicle.flagParts(j.model) then
                v1[j] = true

                if not u22.buttons[j] then
                    u22.buttons[j] = (makeButton(j))
                end
            end
        end

        for k, n in u22.buttons do
            if not v1[k] then
                n:Destroy()

                u22.buttons[k] = nil
            end
        end

        if u22.picker and not v1[u22.picker.entry] then
            local picker = u22.picker
            u22.picker = nil

            if picker and picker.gui then
                picker.gui:Destroy()
            end
        end
    end
end

function u20.start(a1, a2) -- Line: 271; upvalues: u20 (val), u22 (val), RunService (val), render (val)
    u20.stop()

    u22.on = true
    u22.v = a1
    u22.ctx = a2

    u20.refresh()
    RunService:BindToRenderStep("customiseflags", 3003, render)
end

function u20.stop() -- Line: 280; upvalues: u22 (val), RunService (val)
    u22.on = false
    pcall(RunService.UnbindFromRenderStep, RunService, "customiseflags")

    local picker = u22.picker
    u22.picker = nil

    if picker and picker.gui then
        picker.gui:Destroy()
    end

    for i, j in u22.buttons do
        j:Destroy()
    end

    table.clear(u22.buttons)

    u22.v = nil
    u22.ctx = nil
end

return u20