-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["ArmourViewer.local 2"]
-- Decompile time: 129.93 ms

workspace:WaitForChild("VehiclesGarage")
game:GetService("PhysicsService")

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = game.Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Prompt = require(game.ReplicatedStorage:WaitForChild("Prompt"))
local crewtbl = require(game.ReplicatedStorage:WaitForChild("crewtbl"))
local u42 = {
    "Gun Steel",
    "GunSteel",
    "Structural Steel",
    "RHA",
    "HHRA",
    "CHA",
    "NERA",
    "Internal RHA",
    "Internal HHRA",
    "Internal CHA",
    "Composite Screen",
    "Rubber-fabric Screen",
    "Internal Aluminium",
    "Aluminium",
    "Aluminium Alloy",
    "Internal Aluminium Alloy",
    "Internal Structural Steel",
    "ERA",
    "Wood",
    "Bulletproof Glass",
    "Glass",
}
local helimodules = require(game.ReplicatedStorage:WaitForChild("helimodules"))
local module_tbl = require(game.ReplicatedStorage:WaitForChild("module_tbl"))
local crewtbl_2 = require(game.ReplicatedStorage:WaitForChild("crewtbl"))
local u88 = {
    "Structural Steel",
    "RHA",
    "HHRA",
    "Gun Steel",
    "GunSteel",
    "CHA",
    "NERA",
    "Internal RHA",
    "Internal HHRA",
    "Internal CHA",
    "Composite Screen",
    "Rubber-fabric Screen",
    "Internal Aluminium",
    "Aluminium",
    "Aluminium Alloy",
    "Internal Aluminium Alloy",
    "Internal Structural Steel",
    "ERA",
    "Wood",
    "Bulletproof Glass",
    "Glass",
}

local function baseModuleName(a1)
    -- Line: 20
    -- upvalues: module_tbl (val), helimodules (val), crewtbl_2 (val), u88 (val)
    if not table.find(module_tbl, a1)
        and not table.find(helimodules, a1)
        and not table.find(crewtbl_2, a1)
        and not table.find(u88, a1) then
        local v1
        local v2 = nil
        local _ipairs = ipairs
        local v3 = a1

        for i, v in _ipairs({module_tbl, helimodules}) do
            for i2, i3 in ipairs(v) do
                v1 = #v3

                if #i3 < v1 then
                    v1 = #i3

                    if #(v2 or "") < v1 and v3:sub(1, #i3) == i3 then
                        v1 = v3:sub(#i3 + 1, #i3 + 1)

                        if v1 == " " or v1 == "_" or v1:match("%d") then
                            v2 = i3
                        end
                    end
                end
            end
        end

        return v2 or v3
    end

    return a1
end

local MultModule = require(game.ReplicatedStorage.MultModule)
local SpringModule = require(game.ReplicatedStorage:WaitForChild("SpringModule"))
local GarageStats = require(game.ReplicatedStorage:WaitForChild("GarageStats"))
local RadarBands = require(game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("RadarBands"))
shared.pen = 100
shared.xRay = false
local u148 = SpringModule.new(Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0)))
u148.omega = 15
u148.zeta = 0.8
u148.pos = Vector3.new(0, 0, 0)
local u155 = Instance.new("ObjectValue")

local function createBaseUI() -- Line: 58; upvalues: LocalPlayer (val)
    local v1 = Instance.new("ScreenGui", LocalPlayer.PlayerGui)
    v1:AddTag("main_ui")

    v1.DisplayOrder = -100
    v1.Name = "PenViewport"
    v1.IgnoreGuiInset = true
    local v2 = Instance.new("ViewportFrame", v1)
    local v3 = Instance.new("Camera", v1)
    v2.CurrentCamera = v3
    v3.CameraType = Enum.CameraType.Scriptable
    v2.ZIndex = -100
    v2.Size = UDim2.new(1, 0, 1, 0)
    v2.BackgroundTransparency = 1
    v2.Ambient = Color3.new(1, 1, 1)
    v2.LightColor = Color3.new(1, 1, 1)
    v1 = Instance.new("ScreenGui", LocalPlayer.PlayerGui)

    v1:AddTag("main_ui")

    v1.DisplayOrder = 9999
    local Frame = Instance.new("Frame")
    Frame.Name = "ArmourInspectFrame"
    Frame.Visible = false
    Frame.Size = UDim2.new(0, 150, 0, 500)
    Frame.BackgroundTransparency = 0.2
    Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Frame.BorderSizePixel = 0
    Frame.AnchorPoint = Vector2.new(0, 1)
    Frame.AutomaticSize = Enum.AutomaticSize.XY
    Frame.Parent = v1
    local v4 = Instance.new("UICorner", Frame)
    v4.CornerRadius = UDim.new(0, 6)
    v4 = Instance.new("UIPadding", Frame)
    v4.PaddingTop = UDim.new(0, 16)
    v4.PaddingBottom = UDim.new(0, 16)
    v4.PaddingLeft = UDim.new(0, 16)
    v4.PaddingRight = UDim.new(0, 16)
    v4 = Instance.new("UIListLayout", Frame)
    v4.FillDirection = Enum.FillDirection.Vertical
    v4.VerticalAlignment = Enum.VerticalAlignment.Top
    v4.SortOrder = Enum.SortOrder.LayoutOrder
    v4.Padding = UDim.new(0, 8)
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Image = "rbxassetid://10181263678"
    ImageLabel.ZIndex = 999999999
    ImageLabel.SizeConstraint = Enum.SizeConstraint.RelativeYY
    ImageLabel.Size = UDim2.new(0.05, 0, 0.05, 0)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Parent = v1
    local Highlight = Instance.new("Highlight")
    Highlight.FillTransparency = 1

    return {
        viewport = v2,
        vpcam = v3,
        infoFrame = Frame,
        crossCont = ImageLabel,
        hilite = Highlight,
        screengui = v1,
    }
end

local function createInfoLabel(a1, a2) -- Line: 127
    local TextLabel = Instance.new("TextLabel")
    TextLabel.RichText = true
    TextLabel.BorderSizePixel = 0
    TextLabel.TextStrokeTransparency = 0.6
    TextLabel.Size = UDim2.new(0, 0, 0, 25)
    TextLabel.AutomaticSize = Enum.AutomaticSize.X
    TextLabel.BackgroundTransparency = 1
    TextLabel.Font = a2 or Enum.Font.Gotham
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Parent = a1

    return TextLabel
end

local function createInfoDisplay(a1, a2) -- Line: 143; upvalues: createInfoLabel (val)
    local TextLabel, TextLabel_2, TextLabel_3, UISizeConstraint, v1, v2, v3
    local v4 = {title = createInfoLabel(a1, Enum.Font.GothamBlack)}
    v4.title.LayoutOrder = 0
    v4.title.TextSize = 22
    v4.title.TextScaled = false
    v4.title.Size = UDim2.new(0, 0, 0, 30)
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.new(1, 0, 0, 0)
    Frame.AutomaticSize = Enum.AutomaticSize.Y
    Frame.LayoutOrder = 1
    Frame.Parent = a1
    local UITableLayout = Instance.new("UITableLayout")
    UITableLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UITableLayout.FillDirection = Enum.FillDirection.Vertical
    UITableLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    UITableLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    UITableLayout.FillEmptySpaceColumns = true
    UITableLayout.FillEmptySpaceRows = false
    UITableLayout.Padding = UDim2.new(0, 2, 0, 2)
    UITableLayout.MajorAxis = Enum.TableMajorAxis.RowMajor
    UITableLayout.Parent = Frame
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "HeaderRow"
    Frame_2.BackgroundTransparency = 1
    Frame_2.LayoutOrder = 0
    Frame_2.Parent = Frame
    local v5 = {"Component", "KE (mm)", "CE (mm)", "Angle (°)"}
    local v6 = a2

    for i, v in ipairs(v5) do
        TextLabel_3 = Instance.new("TextLabel")
        TextLabel_3.BackgroundTransparency = 0.8
        TextLabel_3.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        TextLabel_3.BorderSizePixel = 0
        TextLabel_3.Text = v
        TextLabel_3.Font = Enum.Font.GothamBold
        TextLabel_3.TextColor3 = Color3.new(1, 1, 1)
        TextLabel_3.TextSize = 14
        TextLabel_3.TextScaled = true
        TextLabel_3.TextXAlignment = Enum.TextXAlignment.Center
        TextLabel_3.Size = UDim2.new(0, 0, 0, 24)
        TextLabel_3.AutomaticSize = Enum.AutomaticSize.X
        TextLabel_3.LayoutOrder = i
        TextLabel_3.Parent = Frame_2
        UISizeConstraint = Instance.new("UISizeConstraint")

        if i ~= 1 then
            UISizeConstraint.MinSize = Vector2.new(60, 0)
        else
            UISizeConstraint.MinSize = Vector2.new(120, 0)
        end

        UISizeConstraint.Parent = TextLabel_3
    end

    v4.rows = {}

    for i2 = 1, v6 do
        v2 = Instance.new("Frame")
        v2.Name = "Row" .. i2
        v2.BackgroundTransparency = if i2 % 2 ~= 0 then 1 else 0.8
        v2.LayoutOrder = i2
        v2.Visible = false
        v2.Parent = Frame
        v3 = {}
        v1 = #v5

        for j = 1, v1 do
            TextLabel = Instance.new("TextLabel")
            TextLabel.BackgroundTransparency = 1
            TextLabel.BorderSizePixel = 0
            TextLabel.Font = Enum.Font.Gotham
            TextLabel.TextColor3 = Color3.new(1, 1, 1)
            TextLabel.TextSize = 14
            TextLabel.TextScaled = true
            TextLabel.RichText = true
            TextLabel.TextXAlignment = not (j ~= 1) and Enum.TextXAlignment.Left
                or Enum.TextXAlignment.Center
            TextLabel.Size = UDim2.new(0, 0, 0, 22)
            TextLabel.AutomaticSize = Enum.AutomaticSize.X
            TextLabel.LayoutOrder = j
            TextLabel.Parent = v2
            v3[j] = TextLabel
        end

        v4.rows[i2] = {frame = v2, cells = v3}
    end

    local Frame_3 = Instance.new("Frame")
    Frame_3.Name = "TotalRow"
    Frame_3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Frame_3.BackgroundTransparency = 0.7
    Frame_3.LayoutOrder = v6 + 1
    Frame_3.Visible = false
    Frame_3.Parent = Frame
    local v7 = {}
    local v8 = #v5

    for k = 1, v8 do
        TextLabel_2 = Instance.new("TextLabel")
        TextLabel_2.BackgroundTransparency = 1
        TextLabel_2.BorderSizePixel = 0
        TextLabel_2.Font = Enum.Font.GothamBold
        TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
        TextLabel_2.TextSize = 14
        TextLabel_2.TextScaled = true
        TextLabel_2.RichText = true
        TextLabel_2.TextXAlignment = not (k ~= 1) and Enum.TextXAlignment.Left
            or Enum.TextXAlignment.Center
        TextLabel_2.Size = UDim2.new(0, 0, 0, 24)
        TextLabel_2.AutomaticSize = Enum.AutomaticSize.X
        TextLabel_2.LayoutOrder = k
        TextLabel_2.Parent = Frame_3
        v7[k] = TextLabel_2
    end

    v4.totalRow = {frame = Frame_3, cells = v7}
    v4.tableFrame = Frame

    return v4
end

local function updateInfoDisplay(a1, a2, a3, a4, a5) -- Line: 262
    local stats, v1, v2, v3, v4, v5, v6, v7
    math.clamp(a3.Z, 8, 35)

    a4.UIPadding.PaddingTop = UDim.new(0, 28)
    a4.UIPadding.PaddingBottom = UDim.new(0, 16)
    a4.UIPadding.PaddingLeft = UDim.new(0, 16)
    a4.UIPadding.PaddingRight = UDim.new(0, 16)
    a1.title.Visible = true

    if a2.title then
        a1.title.Text = a2.title
    end

    local v8 = {}
    local v9 = false
    local v10 = {"Total LoS Thickness:", "", "", ""}
    local v11 = false
    local v12 = false

    if a2.title and string.find(a2.title, "Armor: ") then
        v11 = true
    end

    local _ipairs = ipairs
    local lines = a2.lines or {}
    local v13 = a1

    for i, v in _ipairs(lines) do
        if string.find(v, "rgb%(")
            or string.find(v, "KE</font>")
            or string.find(v, "CE</font>") then
            v11 = true

            if not string.find(v, "Total LoS Thickness") then
                v2 = string.match(v, "^<b>([^<]+)</b>") or string.match(v, "^([^:]+):")
                v3 = string.match(v, "rgb%(0, 128, 255%)'>([%d.]+)")
                v4 = string.match(v, "rgb%(0, 255, 0%)'>([%d.]+)")
                v5 = string.match(v, "rgb%(255, 200, 0%)'>([%d.]+)")

                if v2 then
                    if v3 or v4 or v5 then
                        table.insert(
                            v8,
                            {
                                component = v2,
                                ke = v3 or "--",
                                ce = v4 or "--",
                                angle = v5 or "--",
                            }
                        )
                    end
                end
            else
                v9 = true
                v2 = string.match(v, "rgb%(0, 128, 255%)'>([%d.]+)mm")

                if v2 then
                    v10[2] = v2
                end

                v2 = string.match(v, "rgb%(0, 255, 0%)'>([%d.]+)mm")

                if v2 then
                    v10[3] = v2
                end
            end
        elseif not v11 then
            v2 = string.match(v, "^§HERO|(.+)")
            v3 = string.match(v, "^§SECTION|(.+)")

            if v2 then
                v12 = true
                v4 = {}

                for i2, j in string.gmatch(v2, "([^=|]+)=([^|]+)") do
                    table.insert(
                        v4,
                        {label = i2, value = j}
                    )
                end

                if #v4 > 0 then
                    table.insert(
                        v8,
                        {isHeroRow = true, stats = v4}
                    )
                end
            elseif not v3 then
                v4, v5 = string.match(v, "^([^:]+): (.*)")

                if v4 and v5 then
                    table.insert(
                        v8,
                        {isComponentInfo = true, component = v4, value = v5}
                    )
                end
            else
                v12 = true
                table.insert(
                    v8,
                    {isSectionHeader = true, title = v3}
                )
            end
        end
    end

    local HeaderRow = v13.tableFrame.HeaderRow
    HeaderRow.Visible = v11 or not v12 and #v8 > 0

    for k, k2 in pairs(HeaderRow:GetChildren()) do
        if k2:IsA("TextLabel") then
            if v11 then
                if k == 1 then
                    k2.Text = "Component"
                    k2.Size = UDim2.new(0, 130, 0, 24)
                    k2.Visible = true
                    k2.TextScaled = false
                    k2.TextSize = 16
                end

                if k == 2 then
                    k2.Text = "KE (mm)"
                    k2.Size = UDim2.new(0, 80, 0, 24)
                    k2.Visible = true
                    k2.TextScaled = false
                    k2.TextSize = 16
                end

                if k == 3 then
                    k2.Text = "CE (mm)"
                    k2.Size = UDim2.new(0, 80, 0, 24)
                    k2.Visible = true
                    k2.TextScaled = false
                    k2.TextSize = 16
                end

                if k == 4 then
                    k2.Text = "Angle (°)"
                    k2.Size = UDim2.new(0, 60, 0, 24)
                    k2.Visible = true
                    k2.TextScaled = false
                    k2.TextSize = 16
                end
            elseif not v12 then
                if k == 1 then
                    k2.Text = "Property"
                    k2.Size = UDim2.new(0, 120, 0, 24)
                    k2.TextScaled = false
                    k2.TextSize = 16
                    k2.Visible = true
                end

                if k == 2 then
                    k2.Text = "Value"
                    k2.Size = UDim2.new(0, 130, 0, 24)
                    k2.TextScaled = false
                    k2.TextSize = 16
                    k2.Visible = true
                end

                if k == 3 then
                    k2.Text = ""
                    k2.Size = UDim2.new(0, 0, 0, 24)
                    k2.Visible = false
                end

                if k == 4 then
                    k2.Text = ""
                    k2.Size = UDim2.new(0, 0, 0, 24)
                    k2.Visible = false
                end
            else
                k2.Text = ""
                k2.Size = UDim2.new(0, 0, 0, 0)
                k2.Visible = false
            end
        end
    end

    for i3, n in ipairs(v8) do
        if i3 <= #v13.rows then
            v1 = v13.rows[i3]
            v1.frame.Visible = true

            if n.isHeroRow then
                stats = n.stats
                v4 = math.floor(410 / (math.max(#stats, 1)))

                for i5 = 1, 4 do
                    v3 = v1.cells[i5]
                    v7 = stats[i5]

                    if not v7 then
                        v3.Text = ""
                        v3.Visible = false
                        v3.Size = UDim2.new(0, 0, 0, 64)
                        v3.BackgroundTransparency = 1
                    else
                        v3.AutomaticSize = Enum.AutomaticSize.None
                        v3.Text = "<b><font size='24'>"
                            .. v7.value
                                .. "</font></b>\n<font color='rgb(160,160,160)' size='13'>"
                                    .. v7.label .. "</font>"
                        v3.TextScaled = false
                        v3.TextWrapped = false
                        v3.TextSize = 13
                        v3.Size = UDim2.new(0, v4, 0, 64)
                        v3.TextXAlignment = Enum.TextXAlignment.Center
                        v3.Font = Enum.Font.GothamBold
                        v3.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
                        v3.BackgroundTransparency = 0.3
                        v3.BorderSizePixel = 0
                        v3.Visible = true
                    end
                end

                v1.frame.BackgroundTransparency = 1
                v1.frame.Size = UDim2.new(1, 0, 0, 64)
            elseif n.isSectionHeader then
                v1.cells[1].AutomaticSize = Enum.AutomaticSize.None
                v1.cells[1].BackgroundTransparency = 1
                v1.cells[1].Text = "<font color='rgb(180,180,180)'>"
                    .. (string.upper(n.title)) .. "</font>"
                v1.cells[1].Font = Enum.Font.GothamBold
                v1.cells[1].TextXAlignment = Enum.TextXAlignment.Left
                v1.cells[1].TextScaled = false
                v1.cells[1].TextSize = 14
                v1.cells[1].Size = UDim2.new(0, 410, 0, 24)
                v1.cells[1].Visible = true

                for m = 2, 4 do
                    v6 = v1.cells[m]
                    v6.Text = ""
                    v6 = v1.cells[m]
                    v6.Visible = false
                    v6 = v1.cells[m]
                    v6.Size = UDim2.new(0, 0, 0, 24)
                    v6 = v1.cells[m]
                    v6.BackgroundTransparency = 1
                end

                v1.frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                v1.frame.BackgroundTransparency = 0.5
                v1.frame.Size = UDim2.new(1, 0, 0, 24)
            elseif not n.isComponentInfo then
                v1.cells[1].Text = n.component
                v1.cells[1].TextScaled = false
                v1.cells[2].TextScaled = false
                v1.cells[3].TextScaled = false
                v1.cells[4].TextScaled = false
                v1.cells[1].TextSize = 16
                v1.cells[2].TextSize = 16
                v1.cells[3].TextSize = 16
                v1.cells[4].TextSize = 16
                v1.cells[1].Size = UDim2.new(0, 130, 0, 24)
                v1.cells[2].Size = UDim2.new(0, 80, 0, 24)
                v1.cells[3].Size = UDim2.new(0, 80, 0, 24)
                v1.cells[4].Size = UDim2.new(0, 60, 0, 24)
                v1.cells[3].Visible = true
                v1.cells[4].Visible = true

                if not n.ke or n.ke == "--" then
                    v1.cells[2].Text = "--"
                else
                    v1.cells[2].Text = "<font color='rgb(0, 128, 255)'>" .. n.ke .. "</font>"
                end

                if not n.ce or n.ce == "--" then
                    v1.cells[3].Text = "--"
                else
                    v1.cells[3].Text = "<font color='rgb(0, 255, 0)'>" .. n.ce .. "</font>"
                end

                if not n.angle or n.angle == "--" then
                    v1.cells[4].Text = "--"
                else
                    v1.cells[4].Text = "<font color='rgb(255, 200, 0)'>" .. n.angle .. "</font>"
                end
            else
                v1.cells[1].BackgroundTransparency = 1
                v1.cells[2].BackgroundTransparency = 1
                v1.cells[3].BackgroundTransparency = 1
                v1.cells[4].BackgroundTransparency = 1
                v1.cells[1].Text = n.component
                v1.cells[2].Text = n.value
                v1.cells[3].Text = ""
                v1.cells[4].Text = ""
                v1.cells[1].Font = Enum.Font.Gotham
                v1.cells[1].TextXAlignment = Enum.TextXAlignment.Left
                v1.cells[2].Visible = true
                v1.cells[1].TextScaled = false
                v1.cells[2].TextScaled = false
                v1.cells[1].TextSize = 16
                v1.cells[2].TextSize = 16

                if not v12 then
                    v1.cells[1].Size = UDim2.new(0, 120, 0, 24)
                    v1.cells[2].Size = UDim2.new(0, 130, 0, 24)
                    v1.cells[2].TextXAlignment = Enum.TextXAlignment.Center
                else
                    v1.cells[1].Size = UDim2.new(0, 160, 0, 24)
                    v1.cells[2].Size = UDim2.new(0, 250, 0, 24)
                    v1.cells[2].TextXAlignment = Enum.TextXAlignment.Right
                end

                v1.cells[3].Size = UDim2.new(0, 0, 0, 24)
                v1.cells[4].Size = UDim2.new(0, 0, 0, 24)
                v1.cells[3].Visible = false
                v1.cells[4].Visible = false
                v1.frame.BackgroundTransparency = 1
                v1.frame.Size = UDim2.new(1, 0, 0, 24)
            end
        end
    end

    local v14 = #v8 + 1
    local v15 = #v13.rows

    for i6 = v14, v15 do
        v13.rows[i6].frame.Visible = false
    end

    if not v9 then
        v13.totalRow.frame.Visible = false
        return
    end

    v13.totalRow.frame.Visible = true
    v13.totalRow.cells[1].Text = v10[1]
    v13.totalRow.cells[2].Text = not (v10[2] == "")
        and "<font color='rgb(0, 128, 255)'><b>" .. v10[2] .. "</b></font>"
        or ""
    v13.totalRow.cells[3].Text = not (v10[3] == "")
        and "<font color='rgb(0, 255, 0)'><b>" .. v10[3] .. "</b></font>"
        or ""
    v13.totalRow.cells[4].Text = ""
end

local function castRay(a1, a2, a3, a4) -- Line: 548
    local v1 = Ray.new(a1, a2.Unit * a3)
    return workspace:FindPartOnRayWithWhitelist(v1, a4)
end

local function getArmorInfo(a1, a2, a3, a4) -- Line: 553; upvalues: MultModule (val)
    local v1
    local v2 = {a1}
    local v3 = Ray.new(a2 + a4.Direction * 5, -a4.Direction * 5)
    _, v1 = workspace:FindPartOnRayWithWhitelist(v3, v2)
    local v4 = MultModule.MultThing(a1)
    v3 = MultModule.MultThingChem(a1)

    return {
        thickness = (a2 - v1).Magnitude / 0.00357 / v4,
        thicknessChem = (a2 - v1).Magnitude / 0.00357 / v3,
        angle = math.floor((math.deg((math.acos((a4.Direction.Unit:Dot(-a3.Unit)))))) + 0.5),
        multKE = v4,
        multChem = v3,
        hitpos2 = v1,
    }
end

local function addLine(a1, a2) -- Line: 575
    if a2 ~= nil then
        a1[#a1 + 1] = a2
    end
end

local function readConfigValue(a1, a2, a3) -- Line: 581
    local v1 = a1 and a1:FindFirstChild(a3) or a2 and a2:FindFirstChild(a3)

    if v1 then
        return v1.Value
    end

    return nil
end

local function horsepowerText(a1) -- Line: 589
    if typeof(a1) ~= "number" then
        return nil
    end

    return "Horsepower: " .. (a1 > 0 and a1 .. " HP" or "? HP")
end

local function getComponentInfo(a1, a2, a3, a4, a5)
    -- Line: 596
    -- upvalues: GarageStats (val), baseModuleName (val), crewtbl (val), RadarBands (val)
    local v1, v2, v3, v4
    local v5 = {title = a1.Name}
    v5.lines = {}
    local Config = a2 and a2:FindFirstChild("Config")
        or a5 and a5.PrimaryPart and a5.PrimaryPart:FindFirstChild("Config")
    local Hull = a5 and a5:FindFirstChild("Hull")
    local Model = Hull and Hull:FindFirstChildWhichIsA("Model")
    local v6 = Model and Model:FindFirstChild("Config")

    if a1.Name == "Engine" then
        local Torque = Config and Config:FindFirstChild("Torque")
            or v6 and v6:FindFirstChild("Torque")
        local Value = if not Torque then nil else Torque.Value
        local Horsepower = Config and Config:FindFirstChild("Horsepower")
            or v6 and v6:FindFirstChild("Horsepower")
        local Value_2 = if not Horsepower then nil else Horsepower.Value
        local RPM = Config and Config:FindFirstChild("RPM") or v6 and v6:FindFirstChild("RPM")
        local Value_3 = if not RPM then nil else RPM.Value
        local Attribute = a1:GetAttribute("Health")

        if Value ~= nil then
            local lines = v5.lines
            v1 = "Torque: " .. Value .. " units"

            if v1 ~= nil then
                lines[#lines + 1] = v1
            end
        end

        local lines_2 = v5.lines
        v1 = if typeof(Value_2) == "number" then
            "Horsepower: " .. (Value_2 > 0 and Value_2 .. " HP" or "? HP")
        else
            nil

        if v1 ~= nil then
            lines_2[#lines_2 + 1] = v1
        end

        if Value_3 ~= nil then
            local lines_3 = v5.lines
            v1 = "RPM: " .. Value_3 .. " RPM"

            if v1 ~= nil then
                lines_3[#lines_3 + 1] = v1
            end
        end

        if Attribute ~= nil then
            local lines_4 = v5.lines
            v1 = "Health: " .. Attribute .. " units"

            if v1 ~= nil then
                lines_4[#lines_4 + 1] = v1
                return v5
            end
        end

        return v5
    end

    if a1.Name == "Transmission" then
        local ForwardGears = Config and Config:FindFirstChild("ForwardGears")
            or v6 and v6:FindFirstChild("ForwardGears")
        local Value_4 = if not ForwardGears then nil else ForwardGears.Value
        local ReverseGears = Config and Config:FindFirstChild("ReverseGears")
            or v6 and v6:FindFirstChild("ReverseGears")
        local Value_5 = if not ReverseGears then nil else ReverseGears.Value
        local Horsepower_2 = Config and Config:FindFirstChild("Horsepower")
            or v6 and v6:FindFirstChild("Horsepower")
        local Value_6 = if not Horsepower_2 then nil else Horsepower_2.Value
        local RPM_2 = Config and Config:FindFirstChild("RPM") or v6 and v6:FindFirstChild("RPM")
        local Value_7 = if not RPM_2 then nil else RPM_2.Value
        local Attribute_2 = a1:GetAttribute("Health")

        if Value_4 and Value_5 then
            v2 = string.split(Value_4, ",")
            v3 = string.split(Value_5, ",")
            local lines_5 = v5.lines
            v4 = "Max Speeds: " .. v2[#v2] .. ", -" .. v3[#v3]

            if v4 ~= nil then
                lines_5[#lines_5 + 1] = v4
            end

            local lines_6 = v5.lines
            v4 = "Forward Gears: " .. #v2

            if v4 ~= nil then
                lines_6[#lines_6 + 1] = v4
            end

            local lines_7 = v5.lines
            v4 = "Reverse Gears: " .. #v3

            if v4 ~= nil then
                lines_7[#lines_7 + 1] = v4
            end
        end

        local lines_8 = v5.lines
        v3 = if typeof(Value_6) == "number" then
            "Horsepower: " .. (Value_6 > 0 and Value_6 .. " HP" or "? HP")
        else
            nil

        if v3 ~= nil then
            lines_8[#lines_8 + 1] = v3
        end

        if Value_7 ~= nil then
            local lines_9 = v5.lines
            v3 = "RPM: " .. Value_7 .. " RPM"

            if v3 ~= nil then
                lines_9[#lines_9 + 1] = v3
            end
        end

        if Attribute_2 ~= nil then
            local lines_10 = v5.lines
            v3 = "Health: " .. Attribute_2 .. " units"

            if v3 ~= nil then
                lines_10[#lines_10 + 1] = v3
                return v5
            end
        end

        return v5
    end

    if a1.Name == "Horizontal Drive" then
        local lines_11 = v5.lines
        local round1 = GarageStats.round1
        lines_11[1] = "Horizontal Speed: "
            .. (round1((math.deg(a3 and a3.Config.HzTraverse.Value or a5.Turret:FindFirstChildWhichIsA("Model").Config.HzTraverse.Value))))
                .. "°/s"
        v5.lines[2] = "HP: " .. a1:GetAttribute("Health")

        return v5
    end

    if a1.Name == "Vertical Drive" then
        local lines_12 = v5.lines
        local round1_2 = GarageStats.round1
        lines_12[1] = "Vertical Speed: "
            .. (round1_2((math.deg(a3 and a3.Config.VtTraverse.Value or a5.Turret:FindFirstChildWhichIsA("Model").Config.VtTraverse.Value))))
                .. "°/s"
        v5.lines[2] = "HP: " .. a1:GetAttribute("Health")

        return v5
    end

    if a1.Name == "Radio" then
        local Attribute_3 = a1:GetAttribute("Range")

        if not (Attribute_3 >= 1000) then
            v5.lines[1] = "Signal Range: " .. Attribute_3 .. "m"
        else
            v5.lines[1] = "Signal Range: " .. Attribute_3 / 1000 .. "km"
        end

        v5.lines[2] = "HP: " .. a1:GetAttribute("Health")

        return v5
    end

    if string.find(a1.Name, "Ammunition") then
        local Gun = a5.Gun and a5.Gun:FindFirstChild("Config", true)

        if Gun and Gun:FindFirstChild("GunCaliber") then
            v5.title = a1.Name .. ": " .. Gun.GunCaliber.Value .. "mm"
        end

        if not a1:IsDescendantOf(workspace.VehiclesGarage) or not a1:GetAttribute("Ammo") then
            v5.lines[1] = "Ammo Volume: " .. GarageStats.ammoStorageUnits(a1:GetMass())
        else
            v5.lines[1] = "Ammo: " .. (a1:GetAttribute("Ammo")) .. "/" .. a1:GetAttribute("MaxAmmo")
        end

        v5.lines[5] = "HP: " .. a1:GetAttribute("Health")
        v5.lines[3] = "Blowout protection: " .. (if not a1:GetAttribute("Blowout") then "No" else "Yes")
        v5.lines[2] = "Ready Rack: " .. (if not a1:GetAttribute("Readyrack") then "No" else "Yes")
        local Attribute_5 = a1:GetAttribute("ReloadMult")

        if Attribute_5 ~= nil then
            v5.lines[4] = "Reload Multiplier: " .. Attribute_5 .. " x"
            return v5
        end

        v5.lines[4] = "Reload Multiplier: N/A"

        return v5
    end

    if a1.Name ~= "Fuel Tank"
        and a1.Name ~= "Radiator"
        and a1.Name ~= "APS Radar"
        and baseModuleName(a1.Name) ~= "Left Track"
        and baseModuleName(a1.Name) ~= "Right Track"
        and baseModuleName(a1.Name) ~= "Wheel"
        and baseModuleName(a1.Name) ~= "Sensor"
        and baseModuleName(a1.Name) ~= "Jammer"
        and not table.find(crewtbl, a1.Name) then
        local v7, v8, v9

        if a1.Name == "Missile" then
            local Config_2 = a1.Config
            local Folder = Config_2.Shells:FindFirstChildWhichIsA("Folder")
            v5.title = Folder.ATGMType.Value
            local Value_10 = Folder.ATGMType.Value
            local v10 = Value_10
                and game.ReplicatedStorage.VehicleModuleScripts.ATGMTypes:FindFirstChild(Value_10)
            v8 = v10 and v10:GetAttribute("SeekerType")

            if not v8 and v10 and v10:GetAttribute("ir") == true then
                v8 = "IR"
            end

            v1 = v10 and v10:GetAttribute("LaserGuided") == true
            v2 = v8 == "IR"
            v3 = v8 == "ARH"
            local v11 = v8 == "ARM"
            v4 = v8 == "TV"
            local v12 = v8 == "SARH"
            v8 = v2 or v3 or v11 or v4 or v12
            local v13 = if not v2 then
                if not v3 then
                    if not v12 then
                        if not v11 then
                            if not v4 then if not v1 then "SACLOS" else "Laser" else "TV"
                        else
                            "ARM"
                    else
                        "SARH"
                else
                    "ARH"
            else
                "IR"

            if v1 and v8 then
                v13 = v13 .. " / Laser"
            end

            v1 = {}
            table.insert(v1, "§HERO|Penetration=" .. Folder.Penetration.Value .. "mm|Velocity=" .. Folder.ShellSpeed.Value .. "m/s|Range=" .. Folder.MaxRange.Value .. "km")
            table.insert(v1, "§SECTION|General")
            table.insert(v1, "Ammo: " .. (a1:GetAttribute("Ammo")))
            table.insert(v1, "Caliber: " .. Config_2.GunCaliber.Value .. "mm")
            table.insert(v1, "Reload Time: " .. Config_2.ReloadTime.Value .. "s")
            table.insert(v1, "§SECTION|Warhead")
            table.insert(v1, "Type: " .. (if not Folder:GetAttribute("Kinetic") then "Explosive" else "Kinetic"))
            table.insert(v1, "Penetration: " .. Folder.Penetration.Value .. "mm" .. (if not Folder:GetAttribute("Tandem") then "" else " (Tandem)"))

            if not Folder:GetAttribute("ArmDistance") then
                table.insert(v1, "Airburst: No")
            elseif not Folder:GetAttribute("TopAttack") then
                table.insert(v1, "Airburst: " .. (Folder:GetAttribute("FuseRadius")) .. "m radius @" .. (Folder:GetAttribute("ArmDistance")) .. "m")
            else
                table.insert(v1, "Airburst: " .. (Folder:GetAttribute("FuseRadius")) .. "m (OTA) @" .. (Folder:GetAttribute("ArmDistance")) .. "m")
            end

            table.insert(v1, "§SECTION|Flight Performance")

            if v10 then
                table.insert(v1, "Acceleration: " .. (v10:GetAttribute("AccelTime") or 10) .. "s")

                v9 = v10:GetAttribute("MaxG") or 4
                local v14 = v10:GetAttribute("TVCG") or 0

                table.insert(v1, "Max G Force: " .. v9 .. "G @ " .. (math.floor(Folder.ShellSpeed.Value * 0.6666666666666666 + 0.5)) .. "m/s")

                if v14 > 0 then
                    table.insert(v1, "Under Thrust: " .. v9 + v14 .. "G")
                end
            end

            if v10 then
                table.insert(v1, "§SECTION|Guidance & Seeker")
                table.insert(v1, "Guidance: " .. v13)
                table.insert(v1, "Steering: " .. (if v10:GetAttribute("GuidanceMode") ~= "TPN" then "APN" else "TPN"))
                table.insert(v1, "Guidance Time: " .. (v10:GetAttribute("Lifetime") or "20") .. "s")

                if v10:GetAttribute("Nav") then
                    table.insert(v1, "Nav: " .. (v10:GetAttribute("Nav")))
                end

                local Attribute_12 = v10:GetAttribute("LoftHeight")

                if not Attribute_12 or not (Attribute_12 > 0) then
                    table.insert(v1, "Attack Profile: Direct")
                else
                    local v15 = Folder.ShellSpeed.Value * 3.57
                    local v16 = workspace.Gravity * (math.max(v10:GetAttribute("MaxG") or 4, 0.5))
                        * 0.85
                    v16 = math.max(1333, v15 / 0.5 * (math.sqrt(2 * Attribute_12 * 3.57 / v16)) / 3.57)

                    table.insert(v1, "Attack Profile: Top-attack")
                    table.insert(v1, "Loft Ceiling: " .. Attribute_12 .. "m")
                    table.insert(v1, "Full Loft At: " .. (math.floor(v16 + 0.5)) .. "m")
                    table.insert(v1, "Vs Air Targets: Direct")
                end

                if not v3 and not v11 and not v4 and not v12 then
                    table.insert(v1, "IRCCM: " .. (if not v10:GetAttribute("IRCCM") then "No" else "Yes"))
                end

                if v8 then
                    if v10:GetAttribute("FoV") then
                        table.insert(v1, "Field of View: " .. (v10:GetAttribute("FoV")) .. "°")
                    end

                    if v10:GetAttribute("Gimbal") then
                        table.insert(v1, "Gimbal Limit: " .. (v10:GetAttribute("Gimbal")) .. "°")
                    end

                    local Attribute_15 = a1:GetAttribute("TrackRate") or v10:GetAttribute("TrackRate")

                    if Attribute_15 then
                        table.insert(v1, "Track Rate: " .. Attribute_15 .. "°/s")
                    end

                    if v10:GetAttribute("Sensitivity") then
                        table.insert(v1, (if not v2 then if not v3 then if not v12 then "Sensitivity" else "Sensitivity (SARH)" else "Sensitivity (ARH)" else "Sensitivity (IR)") .. ": " .. (v10:GetAttribute("Sensitivity")))
                    end

                    if v10:GetAttribute("WarmupTime") then
                        table.insert(v1, "Warmup Time: " .. (v10:GetAttribute("WarmupTime")) .. "s")
                    end

                    table.insert(v1, "Seeker Activation Time: " .. (v10:GetAttribute("SeekerArm") or 4) .. "s")

                    if v10:GetAttribute("IRSlewing") ~= nil then
                        table.insert(v1, "Radar Slewing: " .. (if not v10:GetAttribute("IRSlewing") then "No" else "Yes"))
                    end

                    if v11 and v10:GetAttribute("Band") then
                        table.insert(v1, "Band: " .. (string.upper((v10:GetAttribute("Band")))))
                    end
                end
            end

            table.insert(v1, "§SECTION|Launch Constraints")

            local Attribute_19 = a1:GetAttribute("MaxVehicleSpeed")

            if not (Attribute_19 > 100) then
                table.insert(v1, "Max Vehicle Launch Speed: " .. Attribute_19 .. "km/h")
            else
                table.insert(v1, "Max Vehicle Launch Speed: N/A")
            end

            v5.lines = v1

            return v5
        end

        if a1.Name == "APS" then
            v5.lines[1] = "Charges: " .. a1.Parent:GetAttribute("Charges")
            v5.lines[2] = "HP: " .. a1:GetAttribute("Health")
            v5.lines[3] = "↔ Protection Sector: "
                .. (tostring((a1.Parent:GetAttribute("HzLimit")))) .. " (°)"
            v5.lines[4] = "↕ Protection Sector: "
                .. (tostring((a1.Parent:GetAttribute("VtLimit")))) .. " (°)"
            v5.lines[5] = "Protection Radius: "
                .. (tostring((a1.Parent:GetAttribute("ProtectionRadius")))) .. "m"
            v5.lines[6] = "Min Projectile Velocity: "
                .. (tostring((a1.Parent:GetAttribute("MinVelocity")) or 0)) .. "m/s"
            v5.lines[7] = "Max Projectile Velocity: "
                .. (tostring((a1.Parent:GetAttribute("MaxVelocity")))) .. "m/s"
            v5.lines[8] = "Degradation Factor: "
                .. tostring((a1.Parent:GetAttribute("DegradationFactor")) or 1)
            v5.lines[9] = "Can Detect Airburst Projectiles: "
                .. (if not a1.Parent:GetAttribute("CanDetectAirburst") then "No" else "Yes")
            v5.lines[10] = "Reaction Time: "
                .. (tostring((a1.Parent:GetAttribute("ReactionTime")) or 0)) .. "s"

            return v5
        end

        if a1.Name == "MAW" then
            v5.lines[1] = "HP: " .. a1:GetAttribute("Health")
            v5.lines[2] = "↔ Protection Sector: " .. (tostring((a1:GetAttribute("HzSect")))) .. " (°)"
            v5.lines[3] = "↕ Protection Sector: " .. (tostring((a1:GetAttribute("VtSect")))) .. " (°)"
            v5.lines[4] = "Detection Range: " .. (tostring((a1:GetAttribute("Range")))) .. "m"

            return v5
        end

        if a1.Name == "Breech" then
            v5.lines[1] = "HP: " .. a1:GetAttribute("Health")
            return v5
        end

        if a1.Name == "LWS" then
            v5.lines[1] = "HP: " .. a1:GetAttribute("Health")
            v5.lines[2] = "↔ Detection Radius: " .. (tostring((a1:GetAttribute("Radius")))) .. "m"
            v5.lines[3] = "Can Launch Smoke: "
                .. tostring(if not a1:GetAttribute("LaunchSmoke") then "No" else "Yes")

            return v5
        end

        if a1.Name == "IRCM" then
            v5.lines[1] = "HP: " .. a1:GetAttribute("Health")
            v5.lines[2] = "Defense Sector: " .. (tostring((a1:GetAttribute("ConeAngle")))) .. "°"
            v5.lines[3] = "Power: " .. (tostring((a1:GetAttribute("Power")))) .. "W"

            return v5
        end

        if a1.Name == "Cannon" then
            local Config_3 = a4 and a4.Config or a5.Gun:FindFirstChild("Config", true)
            v5.title = a5.Gun:FindFirstChildWhichIsA("Model").Name
            v5.lines[1] = "Ammo Usage: "
                .. (GarageStats.ammoVolume(Config_3.GunCaliber.Value)) .. " units"
            v5.lines[2] = "HP: " .. a1:GetAttribute("Health")
            v5.lines[3] = "Caliber: " .. Config_3.GunCaliber.Value .. "mm"
            local lines_32 = v5.lines
            v1 = (math.floor(Config_3.ReloadTime.Value * 100 + 0.5)) / 100
            v3 = Config_3.ReloadTime.Value <= 0.5
                and " (" .. (math.floor(60 / Config_3.ReloadTime.Value + 0.5)) .. "rpm)"
                or ""
            lines_32[4] = "Base Reload Time: " .. v1 .. "s" .. v3

            if not (Config_3.GunWeight.Value < 1) then
                v5.lines[5] = "Weight: "
                    .. (math.floor(Config_3.GunWeight.Value * 100 + 0.5)) / 100 .. "t"
            else
                v5.lines[5] = "Weight: "
                    .. (math.floor(Config_3.GunWeight.Value * 1000 + 0.5)) .. "kg"
            end

            v5.lines[6] = "Accuracy: "
                .. (math.floor(Config_3.Accuracy.Value * 100 + 0.5)) / 100 .. " units"
            v7 = ""

            for k, v in pairs(Config_3.Shells:GetChildren()) do
                if k > 1 then
                    v7 = v7 .. ", "
                end

                v7 = v7 .. v.Name
            end

            if #Config_3.Shells:GetChildren() > 1 then
                v5.lines[7] = "Shells: " .. v7
                return v5
            end

            v5.lines[7] = "Shell: " .. v7

            return v5
        end

        if a1.Name == "Secondary" then
            local Config_4 = a1:FindFirstChild("Config", true)
            v5.title = Config_4.GunCaliber.Value .. "mm " .. a1.Name
            v5.lines[1] = "Ammo Capacity: "
                .. (a1:GetAttribute("Clips") or 1) .. "x" .. a1:GetAttribute("Ammo")
            v5.lines[2] = "HP: " .. a1:GetAttribute("Health")
            v5.lines[3] = "Caliber: " .. Config_4.GunCaliber.Value .. "mm"
            local lines_37 = v5.lines
            v1 = (math.floor(Config_4.ReloadTime.Value * 100 + 0.5)) / 100
            v3 = Config_4.ReloadTime.Value <= 0.5
                and " (" .. (math.floor(60 / Config_4.ReloadTime.Value + 0.5)) .. "rpm)"
                or ""
            lines_37[4] = "Reload Time: " .. v1 .. "s" .. v3
            v5.lines[5] = "Accuracy: "
                .. (math.floor(Config_4.Accuracy.Value * 100 + 0.5)) / 100 .. " units"
            local Folder_2 = Config_4.Shells:FindFirstChildWhichIsA("Folder")
            v5.lines[6] = "Shell: " .. Folder_2.Name
            v5.lines[7] = "Penetration: " .. Folder_2.Penetration.Value .. "mm"

            return v5
        end

        if a1.Name == "Radar" then
            if a1:GetAttribute("Search") ~= true then
                if a1:GetAttribute("Search") ~= true then
                    if a1:GetAttribute("Search") ~= true and a1:GetAttribute("Track") == true then
                        v5.title = "Tracking Radar"
                    end
                elseif a1:GetAttribute("Track") ~= true then
                    v5.title = "Search Radar"
                elseif a1:GetAttribute("Search") ~= true and a1:GetAttribute("Track") == true then
                    v5.title = "Tracking Radar"
                end
            elseif a1:GetAttribute("Track") == true then
                v5.title = "Search & Track Radar"
            elseif a1:GetAttribute("Search") ~= true then
                if a1:GetAttribute("Search") ~= true and a1:GetAttribute("Track") == true then
                    v5.title = "Tracking Radar"
                end
            elseif a1:GetAttribute("Track") ~= true then
                v5.title = "Search Radar"
            elseif a1:GetAttribute("Search") ~= true and a1:GetAttribute("Track") == true then
                v5.title = "Tracking Radar"
            end

            v5.lines[1] = "Range: " .. (a1:GetAttribute("Range")) .. "km"
            v9 = RadarBands.emitterBand(a1)

            if v9 then
                table.insert(v5.lines, "Band: " .. v9)
            end

            table.insert(v5.lines, "Display: " .. (a1:GetAttribute("RadarType") or "PPI"))
            table.insert(v5.lines, "↔ Scan Sector: " .. (a1:GetAttribute("HzAngle") or 360) .. "°")
            table.insert(v5.lines, "↕ Scan Sector: " .. (a1:GetAttribute("VtAngle") or 90) .. "°")
            table.insert(v5.lines, "Beam Width: " .. (a1:GetAttribute("GateWidth") or 1) .. "°")
            table.insert(v5.lines, "Interrogation Hits: " .. (a1:GetAttribute("IntegrationHits") or 2))
            table.insert(v5.lines, "Advanced Radar: " .. (if not a1:GetAttribute("AdvRadar") then "No" else "Yes"))
            table.insert(v5.lines, "Datalink: " .. (if not a1:GetAttribute("Datalink") then "No" else "Yes"))
            table.insert(v5.lines, "TWS: " .. (if not a1:GetAttribute("TWS") then "No" else "Yes"))
            table.insert(v5.lines, "Counter Battery: " .. (if not a1:GetAttribute("Kinematics") then "No" else "Yes"))

            local Attribute_38 = a1:GetAttribute("MTI") or a1:GetAttribute("SpeedGate")

            if Attribute_38 and Attribute_38 ~= "" then
                v7, v8 = string.match(Attribute_38, "^([%d%.%-]+),([%d%.%-]+)$")

                if v7 and v8 then
                    table.insert(v5.lines, "Moving Target Indication: " .. v7 .. "-" .. v8 .. "m/s")
                    return v5
                end

                table.insert(v5.lines, "Moving Target Indication:Yes")

                return v5
            end

            table.insert(v5.lines, "Moving Target Indication:No")
        end

        return v5
    end

    local Attribute_39 = a1:GetAttribute("Health")

    if Attribute_39 == nil then
        return v5
    end

    v5.lines[1] = "HP: " .. math.round(Attribute_39)

    return v5
end

local function getArmorLayers(a1, a2, a3, a4) -- Line: 941; upvalues: u42 (val), MultModule (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = 0
    local v11 = 0
    local v12 = {}
    local v13 = a1 + a2.Direction * 0.005
    local VehiclesGarage = a3:IsDescendantOf(workspace.VehiclesSim) and workspace.VehiclesGarage
        or workspace.VehiclesSim
    local v14 = {a3, VehiclesGarage}
    local v15 = 0

    for i = 1, 10 do
        v1 = Ray.new(v13, a2.Direction * 5)
        v2, v3, v4 = workspace:FindPartOnRayWithIgnoreList(v1, v14)

        if not v2 or not table.find(u42, v2.Name) then
            break
        end

        v5 = math.deg((math.acos((math.clamp(v4.Unit:Dot(a4.Unit), -1, 1)))))
        v6 = math.deg((math.acos((math.clamp(v4.Unit:Dot(-a2.Direction.Unit), -1, 1)))))

        if v5 < 70 then
            v1 = Ray.new(v3 + a2.Direction * 5, -a2.Direction * 5)
            _, v8 = workspace:FindPartOnRayWithWhitelist(
                v1,
                {v2}
            )
            v7 = (v3 - v8).Magnitude / 0.00357
            v1 = v7 / MultModule.MultThing(v2)
            v9 = v7 / MultModule.MultThingChem(v2)
            v10 = v10 + v1
            v11 = v11 + v9
            a4 = v4
            v13 = v8 - a2.Direction * 0.05

            table.insert(v14, v2)

            if i > 5 then
                v15 = v15 + 1
            else
                table.insert(
                    v12,
                    {name = v2.Name, thicknessKE = v1, thicknessCE = v9, angle = v6}
                )
            end
        end
    end

    return {layers = v12, extraCount = v15, totalKE = v10, totalCE = v11}
end

local function buildArmorReport(a1, a2, a3, a4) -- Line: 1001; upvalues: getArmorInfo (val), getArmorLayers (val)
    local v1
    local v2 = getArmorInfo(a1, a2, a3, a4)
    local v3 = getArmorLayers(a2, a4, a1, a3)
    local v4 = {
        "<b>"
            .. a1.Name
                .. "</b>: <font color= 'rgb(0, 128, 255)'>"
                    .. (tostring((math.floor(v2.thickness + 0.5))))
                        .. "mm (KE)</font>, <font color= 'rgb(0, 255, 0)'>"
                            .. (tostring((math.floor(v2.thicknessChem + 0.5))))
                                .. "mm (CE)</font>"
                                    .. ", <font color= 'rgb(255, 200, 0)'>"
                                        .. (tostring((math.floor(v2.angle + 0.5)))) .. "°</font>",
    }
    local v5 = 2

    for i, v in ipairs(v3.layers) do
        v4[v5] = v.name
            .. ": <font color= 'rgb(0, 128, 255)'>"
                .. (tostring((math.floor(v.thicknessKE + 0.5))))
                    .. "mm (KE)</font>, <font color= 'rgb(0, 255, 0)'>"
                        .. (tostring((math.floor(v.thicknessCE + 0.5))))
                            .. "mm (CE)</font>"
                                .. ", <font color= 'rgb(255, 200, 0)'>"
                                    .. (tostring((math.floor(v.angle + 0.5)))) .. "°</font>"
        v5 = v5 + 1
    end

    if 0 < v3.extraCount then
        v1 = v5 - 1
        v4[v1] = v4[v5 - 1]
            .. " <font color= 'rgb(120, 120, 120)'>(+" .. v3.extraCount .. " not shown)</font>"
    end

    v1 = v3.totalKE + v2.thickness
    local v6 = v3.totalCE + v2.thicknessChem
    v4[v5] = "<b>Total LoS Thickness: <font color= 'rgb(0, 128, 255)'>"
        .. (math.floor(v1 + 0.5))
            .. "mm (KE)</font>, <font color= 'rgb(0, 255, 0)'>"
                .. (tostring((math.floor(v6 + 0.5)))) .. "mm (CE)</font></b>"

    return v4, v2.thickness
end

local function updateViewport(a1, a2, a3, a4) -- Line: 1031; upvalues: u155 (val)
    if u155.Value ~= a2 then
        u155.Value = a2
        a1:ClearAllChildren()

        local v1 = a2:Clone()
        v1.Transparency = 0.2
        v1.Parent = a1
    end

    if a1:FindFirstChildWhichIsA("MeshPart") then
        local MeshPart = a1:FindFirstChildWhichIsA("MeshPart")
        MeshPart.CFrame = a2.CFrame

        if a3 > 0.05 and a3 <= a4 / 2 then
            local MeshPart_2 = a1:FindFirstChildWhichIsA("MeshPart")
            MeshPart_2.Color = Color3.new(0, 1, 0)

            return
        end

        if a4 / 2 < a3 and a3 < 3 * a4 / 4 then
            local MeshPart_3 = a1:FindFirstChildWhichIsA("MeshPart")
            MeshPart_3.Color = Color3.new((a3 - a4 / 2) * 4 / a4, 1, 0)

            return
        end

        if 3 * a4 / 4 <= a3 and a3 < a4 then
            local MeshPart_4 = a1:FindFirstChildWhichIsA("MeshPart")
            MeshPart_4.Color = Color3.new(1, 1 - (a3 - a4 / 4) * 4 / a4, 0)

            return
        end

        if a3 <= 0.05 or a4 <= a3 then
            local MeshPart_5 = a1:FindFirstChildWhichIsA("MeshPart")
            MeshPart_5.Color = Color3.new(0.2, 0.2, 0.2)
        end
    end
end

task.spawn(function()
    -- Line: 1055
    -- upvalues: createBaseUI (val), createInfoDisplay (val), UserInputService (val), u155 (val), RunService (val)
    -- upvalues: u148 (val), Mouse (val), buildArmorReport (val), updateInfoDisplay (val), updateViewport (val)
    -- upvalues: u42 (val), getComponentInfo (val), Prompt (val)
    local u1 = createBaseUI()
    local u5 = createInfoDisplay(u1.infoFrame, 30)
    local u6 = 0
    local u7 = 0
    local u9 = Vector3.new()
    local u10 = true

    UserInputService.InputChanged:Connect(function(a1, a2) -- Line: 1064; upvalues: u6 (ref), u9 (ref), u7 (ref)
        local v1 = workspace.CurrentCamera.ViewportSize.Y / 50

        if a2 and a1.UserInputType ~= Enum.UserInputType.Gamepad1 then
            return
        end

        if a1.UserInputType == Enum.UserInputType.MouseMovement
            or a1.UserInputType == Enum.UserInputType.Touch
            or a1.UserInputType == Enum.UserInputType.Gamepad1 then
            u6 = u9.X + v1
            u7 = u9.Y - v1
        end
    end)

    UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 1075; upvalues: u6 (ref), u9 (ref), u7 (ref)
        local v1 = workspace.CurrentCamera.ViewportSize.Y / 50

        if a2 and a1.UserInputType ~= Enum.UserInputType.Gamepad1 then
            return
        end

        if a1.UserInputType == Enum.UserInputType.MouseMovement
            or a1.UserInputType == Enum.UserInputType.Touch
            or a1.UserInputType == Enum.UserInputType.Gamepad1 then
            u6 = u9.X + v1
            u7 = u9.Y - v1
        end
    end)

    u155.Changed:Connect(function() -- Line: 1086; upvalues: u1 (val)
        u1.viewport:ClearAllChildren()
    end)

    RunService:BindToRenderStep(
        "VehicleInspector",
        Enum.RenderPriority.Camera.Value + 1,
        function(a1)
            -- Line: 1090
            -- upvalues: u1 (val), UserInputService (upval), u155 (upval), u148 (upval), u6 (ref), u7 (ref), u9 (ref)
            -- upvalues: Mouse (upval), buildArmorReport (upval), u10 (ref), updateInfoDisplay (upval), u5 (val)
            -- upvalues: updateViewport (upval), u42 (upval), getComponentInfo (upval)
            local ViewportSize = workspace.CurrentCamera.ViewportSize
            local v1 = nil

            for k, v in pairs(workspace.VehiclesGarage:GetChildren()) do
                if v:IsA("Model") and not v:GetAttribute("fake") then
                    v1 = v
                    break
                end
            end

            if not v1 then
                return
            end

            if not _G.showing
                and not _G.dealerPromptShowing
                and not _G.loadoutPickerShowing
                and not _G.settingsshowing
                and not _G.surveyShowing
                and not _G.slotTransferShowing then
                local _workspace_4, v2, v3, v4, v5, v6, v7, v8, v9, v10
                u148.target = Vector3.new(u6, u7, 0)

                u148:update(a1)

                u1.infoFrame.Position = UDim2.new(0, u148.pos.X, 0, u148.pos.Y)
                u1.infoFrame.Size = UDim2.new(0, 0, 0, 0)
                u1.crossCont.Position = UDim2.new(0, math.floor(u9.X + 0.5), 0, (math.floor(u9.Y + 0.5)))
                u1.infoFrame.Visible = false
                UserInputService.MouseIconEnabled = true
                u1.crossCont.Visible = false
                u1.vpcam.CFrame = workspace.CurrentCamera.CFrame
                u1.vpcam.FieldOfView = workspace.CurrentCamera.FieldOfView

                if not shared.xRay and not shared.xRayInspect then
                    v6 = {workspace.VehiclesGarage}

                    for k2, i in pairs(workspace.VehiclesSim:GetChildren()) do
                        if i:IsA("Model") and not i:IsA("Actor") then
                            table.insert(v6, i)
                        end
                    end

                    v7 = workspace.CurrentCamera:ScreenPointToRay(Mouse.X, Mouse.Y)
                    local Origin = v7.Origin
                    local Direction = v7.Direction
                    v2 = Ray.new(Origin, Direction.Unit * 100)
                    v3, v4, v5 = workspace:FindPartOnRayWithWhitelist(v2, v6)
                    local u159 = v3
                    v8 = v4

                    if u159 and shared.decorselected.Value == "" and not _G.showing then
                        u1.hilite.Parent = nil
                        pcall(function() -- Line: 1145; upvalues: u1 (upval), u159 (val)
                            u1.hilite.Parent = u159
                        end)

                        v9, v10 = buildArmorReport(u159, v8, v5, v7)
                        v2, v3 = workspace.CurrentCamera:WorldToScreenPoint(v8)
                        u10 = v3
                        u1.infoFrame.Visible = true
                        UserInputService.MouseIconEnabled = false
                        u1.crossCont.Visible = true
                        v6 = {title = "Part: " .. u159.Name, lines = v9}

                        if u159.Name == "Radar" then
                            if u159:GetAttribute("Search") ~= true then
                                if u159:GetAttribute("Search") ~= true then
                                    if u159:GetAttribute("Search") ~= true
                                        and u159:GetAttribute("Track") == true then
                                        v6.title = "Tracking Radar"
                                    end
                                elseif u159:GetAttribute("Track") ~= true then
                                    v6.title = "Search Radar"
                                elseif u159:GetAttribute("Search") ~= true
                                    and u159:GetAttribute("Track") == true then
                                    v6.title = "Tracking Radar"
                                end
                            elseif u159:GetAttribute("Track") == true then
                                v6.title = "Search & Track Radar"
                            elseif u159:GetAttribute("Search") ~= true then
                                if u159:GetAttribute("Search") ~= true
                                    and u159:GetAttribute("Track") == true then
                                    v6.title = "Tracking Radar"
                                end
                            elseif u159:GetAttribute("Track") ~= true then
                                v6.title = "Search Radar"
                            elseif u159:GetAttribute("Search") ~= true and u159:GetAttribute("Track") == true then
                                v6.title = "Tracking Radar"
                            end
                        end

                        updateInfoDisplay(u5, v6, v2, u1.infoFrame, ViewportSize)

                        u1.viewport.LightDirection = u159.CFrame.Position
                            - u1.vpcam.CFrame.Position
                        updateViewport(u1.viewport, u159, v10, shared.pen)

                        return
                    end

                    u1.hilite.Parent = nil
                    u155.Value = nil

                    u1.viewport:ClearAllChildren()

                    return
                end

                v6 = {}
                local _pairs = pairs
                local xrayModulesInspect = shared.xrayModulesInspect or {}

                for k3, j in _pairs(xrayModulesInspect) do
                    if typeof(j) == "Instance" then
                        _workspace_4 = workspace

                        if j:IsDescendantOf(_workspace_4) then
                            table.insert(v6, j)
                        end
                    end
                end

                v7 = workspace.CurrentCamera:ScreenPointToRay(Mouse.X, Mouse.Y)
                local Origin_2 = v7.Origin
                local Direction_2 = v7.Direction
                v2 = Ray.new(Origin_2, Direction_2.Unit * 500)
                v3, v4, v5 = workspace:FindPartOnRayWithWhitelist(v2, v6)
                local v11 = v3
                v8 = v4

                if v11 and shared.decorselected.Value == "" then
                    v9 = nil
                    v10 = nil
                    v2 = nil

                    if v11:IsDescendantOf(workspace.VehiclesSim) then
                        for k4, k5 in pairs(workspace.VehiclesSim:GetChildren()) do
                            if k5:FindFirstChild("HullNode") then
                                v9 = k5
                            end

                            if k5:FindFirstChild("Turret") then
                                v10 = k5
                            end

                            if k5:FindFirstChild("Fixed") then
                                v2 = k5
                            end
                        end
                    end

                    u1.viewport.LightDirection = v11.CFrame.Position
                        - u1.vpcam.CFrame.Position
                    v3, v4 = workspace.CurrentCamera:WorldToScreenPoint(v8)
                    u9 = v3
                    u10 = v4
                    u1.infoFrame.Visible = true
                    UserInputService.MouseIconEnabled = false
                    u1.crossCont.Visible = true
                    shared.viewArmour = true

                    if table.find(u42, v11.Name) then
                        v3, v4 = buildArmorReport(v11, v8, v5, v7)
                        v6 = {title = "Armor: " .. v11.Name, lines = v3}

                        updateInfoDisplay(u5, v6, u9, u1.infoFrame, ViewportSize)
                        updateViewport(u1.viewport, v11, v4, shared.pen)

                        return
                    end

                    v3 = getComponentInfo(v11, v9, v10, v2, v1)

                    if v3 and v3.lines and #v3.lines == 0 then
                        v3.lines[1] = "No information available for this part"
                    end

                    updateInfoDisplay(u5, v3, u9, u1.infoFrame, ViewportSize)

                    local viewport = u1.viewport

                    if u155.Value ~= v11 then
                        u155.Value = v11
                        viewport:ClearAllChildren()

                        v3 = v11:Clone()
                        v3.Transparency = 0.2
                        v3.Parent = viewport
                    end

                    if not viewport:FindFirstChildWhichIsA("MeshPart") then
                        return
                    end

                    local MeshPart = viewport:FindFirstChildWhichIsA("MeshPart")
                    MeshPart.CFrame = v11.CFrame
                    local MeshPart_2 = viewport:FindFirstChildWhichIsA("MeshPart")
                    MeshPart_2.Color = Color3.new(0.2, 0.2, 0.2)

                    return
                end

                shared.viewArmour = false
                u1.hilite.Parent = nil
                u155.Value = nil

                u1.viewport:ClearAllChildren()

                return
            end

            u1.infoFrame.Visible = false
            u1.crossCont.Visible = false
            UserInputService.MouseIconEnabled = true
            u1.hilite.Parent = nil
            u155.Value = nil
            u1.Enabled = false

            u1.viewport:ClearAllChildren()
        end
    )

    game.ReplicatedStorage.SuperPremiumGot.OnClientEvent:Connect(function(a1, a2)
        -- Line: 1238
        -- upvalues: Prompt (upval)
        if not a1 then
            Prompt.Send({
                Title = "Congrats!!!",
                Text = "You were awarded an exclusive vehicle. Please rejoin to see rewards!",
                Duration = 999,
                Button1 = "Awesome!",
            })
            return
        end

        if a1 == "swag2" then
            Prompt.Send({
                Title = "Congrats!!!",
                Duration = 999,
                Button1 = "Awesome!",
                Text = ("You were given 💷%* from your Lifetime Booster gamepass."):format((tostring(a2))),
            })
            return
        end

        if a1 ~= "swag" then
            Prompt.Send({
                Title = "Congrats!!!",
                Duration = 999,
                Button1 = "Awesome!",
                Text = ("You were given 💷%* from your Monthly Booster subcription."):format((tostring(a2))),
            })
            return
        end

        Prompt.Send({
            Title = "Thank you for your purchase!",
            Text = "You've been granted +1 decor slot and reward boosters!",
            Duration = 999,
            Button1 = "Awesome!",
        })
    end)
end)