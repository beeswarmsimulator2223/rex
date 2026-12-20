-- Script path: game:GetService("ReplicatedStorage").FrameListCore
-- Decompile time: 40.82 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
game:GetService("Players")

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local rarity_colors = require(ReplicatedStorage:WaitForChild("rarity_colors"))
local material_imgs = require(ReplicatedStorage:WaitForChild("material_imgs"))
local LocalFuncs = require(ReplicatedStorage:WaitForChild("LocalFuncs"))
local ModuleFilter = require(ReplicatedStorage:WaitForChild("ModuleFilter"))
local v1 = {}

local function isOnScreen(a1) -- Line: 18
    local Parent = a1

    while Parent do
        if Parent:IsA("ScreenGui") then
            break
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    local Enabled = false

    if Parent ~= nil then
        Enabled = Parent.Enabled
    end

    return Enabled
end

local function mouseIsOver(a1) -- Line: 29; upvalues: UserInputService (val), GuiService (val)
    local MouseLocation = UserInputService:GetMouseLocation()
    local v1 = a1:FindFirstAncestorWhichIsA("ScreenGui")

    if v1 and not v1.IgnoreGuiInset then
        MouseLocation = MouseLocation - GuiService:GetGuiInset()
    end

    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v2 = false

    if AbsolutePosition.X <= MouseLocation.X then
        v2 = false

        if MouseLocation.X <= AbsolutePosition.X + AbsoluteSize.X then
            v2 = false

            if AbsolutePosition.Y <= MouseLocation.Y then
                v2 = MouseLocation.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v2
end

local function normalizeText(a1) -- Line: 42
    local v1 = string.lower(a1)

    for k, v in pairs({
        i = "1",
        ii = "2",
        iii = "3",
        iv = "4",
        v = "5",
        vi = "6",
        vii = "7",
        viii = "8",
        ix = "9",
        x = "10",
        xi = "11",
        xii = "12",
        xiii = "13",
        xiv = "14",
        xv = "15",
    }) do
        v1 = v1:gsub("%f[%a]" .. k .. "%f[%A]", v)
    end

    return (v1:gsub(
        "[%W_]",
        function(a1) -- Line: 52
            return not (a1 ~= "#") and a1 or ""
        end
    ))
end

local function aliasText(a1) -- Line: 58; upvalues: normalizeText (val)
    local SecondaryAlias = a1.SecondaryAlias

    if SecondaryAlias == nil then
        return nil
    end

    if type(SecondaryAlias) ~= "table" then
        return (normalizeText((tostring(SecondaryAlias))))
    end

    local v1 = {}

    for k, v in pairs(SecondaryAlias) do
        v1[#v1 + 1] = (normalizeText((tostring(v))))
    end

    return #v1 > 0 and table.concat(v1, "#") or nil
end

function v1.new(a1)
    -- Line: 73
    -- upvalues: ReplicatedStorage (val), normalizeText (val), isOnScreen (val), mouseIsOver (val)
    -- upvalues: UserInputService (val), ModuleFilter (val), TweenService (val), LocalFuncs (val), material_imgs (val)
    -- upvalues: aliasText (val), rarity_colors (val)
    local script = a1.script
    local kind = a1.kind
    local template = a1.template
    local u8 = (string.lower(kind)) .. "moduleselected"
    local clearKeys = a1.clearKeys

    if not clearKeys then
        clearKeys = {}
    end

    for i, v in ipairs({"gunmoduleselected", "hullmoduleselected", "turretmoduleselected"}) do
        if not shared[v] then
            shared[v] = (Instance.new("StringValue"))
        end
    end

    local Choose = (ReplicatedStorage:WaitForChild("GarageRemotes")):WaitForChild("Choose")
    local Parent = script.Parent
    local contents = Parent:WaitForChild("contents")
    local UIGridLayout = contents:WaitForChild("UIGridLayout")
    local buttons = Parent:WaitForChild("buttons")
    local left = buttons:WaitForChild("left")
    local right = buttons:WaitForChild("right")
    local home = buttons:WaitForChild("home")
    local last = buttons:WaitForChild("last")
    local page = buttons:WaitForChild("page")
    local search = script:WaitForChild("search")
    local u73 = nil
    local u74 = 4
    local u75 = 4
    local u76 = u74 * u75
    local u77 = 1
    local u78 = 0
    local u79 = {}
    local u80 = {}
    local u81 = {}
    UIGridLayout.CellSize = UDim2.new(1 / u74, 0, 1 / u75, 0)

    local function getSearchText() -- Line: 109; upvalues: search (val)
        local Value = search.Value

        if not Value then
            return ""
        end

        return Value.ContentText or Value.Text or ""
    end

    local function applyFilter()
        -- Line: 117
        -- upvalues: normalizeText (upval), search (val), u79 (ref), u73 (ref), u80 (ref)
        local Attribute_2, v1, v2, v3
        local v4 = normalizeText
        local Value = search.Value
        v4 = v4(if Value then Value.ContentText or Value.Text or "" else "")
        local v5 = tonumber((v4:match("#(%d+)")))
        local v6 = v4:gsub("#%d+", "")
        v4 = {}

        for i, v in ipairs(u79) do
            v3 = tonumber(((v.Frame:FindFirstChild("Tier") and v.Frame.Tier.Text or ""):match("%d+")))
            v2 = normalizeText(v:GetAttribute("DisplayName") or v.Name)
            Attribute_2 = v:GetAttribute("SearchAlias")
            v1 = true

            if v6 ~= "" then
                v1 = true

                if v2:find(v6, 1, true) == nil then
                    v1 = false

                    if Attribute_2 ~= nil then
                        v1 = Attribute_2:find(v6, 1, true) ~= nil
                    end
                end
            end

            if v5 then
                v1 = v1 and v3 and v3 <= v5
            end

            if v1 and u73 and not u73:matchesButton(v) then
                v1 = false
            end

            if v1 then
                v4[#v4 + 1] = v
            end
        end

        u80 = v4
    end

    local function showPage(a1)
        -- Line: 144
        -- upvalues: applyFilter (val), u78 (ref), u80 (ref), u76 (ref), u77 (ref), contents (val), page (val)
        -- upvalues: left (val), right (val)
        local v1
        applyFilter()

        u78 = math.ceil(#u80 / u76)

        if u78 == 0 then
            u78 = 1
        end

        u77 = math.clamp(a1, 1, u78)

        for i, v in ipairs(contents:GetChildren()) do
            if not v:IsA("UIGridLayout") then
                v.Parent = nil
            end
        end

        local v2 = (u77 - 1) * u76 + 1

        for i2 = v2, (math.min(u77 * u76, #u80)) do
            v1 = u80[i2]
            v1.Parent = contents
            v1 = u80[i2]
            v1.LayoutOrder = i2 - v2 + 1
        end

        page.Text = u77 .. " / " .. u78
        left.arrow.ImageTransparency = if not (u77 > 1) then 0.5 else 0
        right.arrow.ImageTransparency = if not (u77 < u78) then 0.5 else 0
    end

    local function rebuildPages() -- Line: 170; upvalues: u77 (ref), showPage (val)
        u77 = 1
        showPage(1)
    end

    task.spawn(function()
        -- Line: 175
        -- upvalues: u74 (ref), u75 (ref), u76 (ref), UIGridLayout (val), u77 (ref), showPage (val)
        local isMobile, v1
        local v2 = u74

        while task.wait(1) do
            isMobile = shared.isMobile or _G.LAST_INPUT == Enum.UserInputType.Touch
            v1 = if not isMobile then 4 else 3

            if v1 ~= v2 then
                v2 = v1
                u74 = v1
                u75 = v1
                u76 = u74 * u75
                UIGridLayout.CellSize = UDim2.new(1 / u74, 0, 1 / u75, 0)
                u77 = 1

                showPage(1)
            end
        end
    end)

    local u95 = 0
    local _shared = shared
    local equipListWheelZones = shared.equipListWheelZones or {}
    _shared.equipListWheelZones = equipListWheelZones

    table.insert(
        shared.equipListWheelZones,
        function() -- Line: 194; upvalues: isOnScreen (upval), Parent (val), mouseIsOver (upval), buttons (val)
            return isOnScreen(Parent) and (mouseIsOver(Parent) or mouseIsOver(buttons))
        end
    )

    local function overModuleButton() -- Line: 198; upvalues: contents (val), mouseIsOver (upval)
        for i, v in ipairs(contents:GetChildren()) do
            if v:IsA("GuiObject") and v.Visible and mouseIsOver(v) then
                return true
            end
        end

        return false
    end

    local function onWheel(a1)
        -- Line: 207
        -- upvalues: isOnScreen (upval), Parent (val), mouseIsOver (upval), buttons (val), overModuleButton (val)
        -- upvalues: u95 (ref), showPage (val), u77 (ref)
        if a1.UserInputType ~= Enum.UserInputType.MouseWheel then
            return
        end

        local v1 = math.sign(a1.Position.Z)

        if v1 == 0 or not isOnScreen(Parent) then
            return
        end

        if not mouseIsOver(Parent) and not mouseIsOver(buttons) then
            return
        end

        if overModuleButton() then
            return
        end

        local v2 = os.clock()

        if v2 - u95 < 0.1 then
            return
        end

        u95 = v2
        showPage(u77 - v1)
    end

    ;(function()
        -- Line: 233
        -- upvalues: u81 (ref), left (val), showPage (val), u77 (ref), right (val), home (val), last (val), u78 (ref)
        -- upvalues: UserInputService (upval), onWheel (val)
        for i, v in ipairs(u81) do
            v:Disconnect()
        end

        u81 = {}
        local v1 = u81
        local v2 = #u81 + 1
        v1[v2] = (left.MouseButton1Click:Connect(function() -- Line: 238; upvalues: showPage (upval), u77 (upval)
            showPage(u77 - 1)
        end))
        v1 = u81
        v2 = #u81 + 1
        v1[v2] = (right.MouseButton1Click:Connect(function() -- Line: 239; upvalues: showPage (upval), u77 (upval)
            showPage(u77 + 1)
        end))
        v1 = u81
        v2 = #u81 + 1
        v1[v2] = (home.MouseButton1Click:Connect(function() -- Line: 240; upvalues: showPage (upval)
            showPage(1)
        end))
        v1 = u81
        v2 = #u81 + 1
        v1[v2] = (last.MouseButton1Click:Connect(function() -- Line: 241; upvalues: showPage (upval), u78 (upval)
            showPage(u78)
        end))
        v1 = u81
        v2 = #u81 + 1
        v1[v2] = (UserInputService.InputChanged:Connect(onWheel))
    end)()

    local function hookSearch(a1) -- Line: 246; upvalues: u77 (ref), showPage (val)
        if not a1 then
            return
        end

        ;(a1:GetPropertyChangedSignal("ContentText")):Connect(function()
            -- Line: 250
            -- upvalues: u77 (upval), showPage (upval)
            u77 = 1
            showPage(1)
        end)
    end

    local function mountFilter()
        -- Line: 256
        -- upvalues: u73 (ref), search (val), Parent (val), ModuleFilter (upval), u77 (ref), showPage (val)
        if not u73 and search.Value then
            local success, err = pcall(function()
                -- Line: 261
                -- upvalues: Parent (upval), ModuleFilter (upval), search (upval), u77 (upval), showPage (upval)
                -- upvalues: u73 (upval)
                local v1
                local Parent_2 = Parent.Parent
                local v2 = {}

                for i, v in ipairs({"Hulls", "Turrets", "Guns"}) do
                    v1 = Parent_2:FindFirstChild(v)

                    if v1 then
                        v2[#v2 + 1] = v1
                    end
                end

                local v3 = ModuleFilter.scope(search.Value)
                v3:mount({panel = Parent_2, equipFrames = v2})

                v3:onChanged(function() -- Line: 272; upvalues: u77 (upval), showPage (upval)
                    u77 = 1
                    showPage(1)
                end)

                u73 = v3
            end)

            if not success then
                warn("[FrameListCore] nation/era filter failed to mount: " .. tostring(err))
            end
        end
    end

    search.Changed:Connect(function()
        -- Line: 283
        -- upvalues: search (val), u77 (ref), showPage (val), u73 (ref), Parent (val), ModuleFilter (upval)
        local Value = search.Value

        if Value then
            (Value:GetPropertyChangedSignal("ContentText")):Connect(function()
                -- Line: 250
                -- upvalues: u77 (upval), showPage (upval)
                u77 = 1
                showPage(1)
            end)
        end

        if not u73 then
            if not search.Value then
                return
            end

            local success, err = pcall(function()
                -- Line: 261
                -- upvalues: Parent (upval), ModuleFilter (upval), search (upval), u77 (upval), showPage (upval)
                -- upvalues: u73 (upval)
                local v1
                local Parent_2 = Parent.Parent
                local v2 = {}

                for i, v in ipairs({"Hulls", "Turrets", "Guns"}) do
                    v1 = Parent_2:FindFirstChild(v)

                    if v1 then
                        v2[#v2 + 1] = v1
                    end
                end

                local v3 = ModuleFilter.scope(search.Value)
                v3:mount({panel = Parent_2, equipFrames = v2})

                v3:onChanged(function() -- Line: 272; upvalues: u77 (upval), showPage (upval)
                    u77 = 1
                    showPage(1)
                end)

                u73 = v3
            end)

            if not success then
                warn("[FrameListCore] nation/era filter failed to mount: " .. tostring(err))
            end
        end
    end)

    local Value = search.Value

    if Value then
        (Value:GetPropertyChangedSignal("ContentText")):Connect(function()
            -- Line: 250
            -- upvalues: u77 (ref), showPage (val)
            u77 = 1
            showPage(1)
        end)
    end

    if not u73 and search.Value then
        local success, err = pcall(function()
            -- Line: 261
            -- upvalues: Parent (val), ModuleFilter (upval), search (val), u77 (ref), showPage (val), u73 (ref)
            local v1
            local Parent_2 = Parent.Parent
            local v2 = {}

            for i, v in ipairs({"Hulls", "Turrets", "Guns"}) do
                v1 = Parent_2:FindFirstChild(v)

                if v1 then
                    v2[#v2 + 1] = v1
                end
            end

            local v3 = ModuleFilter.scope(search.Value)
            v3:mount({panel = Parent_2, equipFrames = v2})

            v3:onChanged(function() -- Line: 272; upvalues: u77 (upval), showPage (upval)
                u77 = 1
                showPage(1)
            end)

            u73 = v3
        end)

        if not success then
            warn("[FrameListCore] nation/era filter failed to mount: " .. tostring(err))
        end
    end

    local function enter(a1)
        -- Line: 290
        -- upvalues: TweenService (upval), LocalFuncs (upval), u8 (val), clearKeys (val), Choose (val), kind (val)
        local v1
        workspace.VehiclesSim:ClearAllChildren()

        for k, v in pairs(workspace.VehiclesGarage:GetChildren()) do
            if v:HasTag("fake") then
                v:Destroy()
            end
        end

        if workspace.ViewportF:FindFirstChild("Shrapnel") then
            for k2, i in pairs(workspace.ViewportF.Shrapnel:GetChildren()) do
                if not i:IsA("Highlight") then
                    i:Destroy()
                end
            end
        end

        _G.pensim = false
        local v2 = TweenService
        local pensimstart = _G.pensimstart
        local i1 = _G.i1
        local v3 = {}
        local c1 = _G.canstartsim and _G.c1 or _G.c2
        v3.BackgroundColor3 = c1

        v2:Create(pensimstart, i1, v3):Play()

        _G.pensimstart.Text = "Start"
        _G.clearpensim()
        LocalFuncs.PlaySound("Click")

        if shared[u8].Value == a1 then
            return
        end

        for i2, j in ipairs(clearKeys) do
            v1 = shared[j]
            v1.Value = "nil"
        end

        shared[u8].Value = a1
        Choose:FireServer(a1, kind)
    end

    local function rowBuilders(a1) -- Line: 320; upvalues: material_imgs (upval)
        local T_Divider = a1.T_Divider
        local T_Header = a1.T_Header
        local T_Row = a1.T_Row
        local T_MatRow = a1.T_MatRow
        local T_Desc = a1.T_Desc
        local u6 = 0

        return {
            nextOrder = function() -- Line: 328; upvalues: u6 (ref)
                u6 = u6 + 1
                return u6
            end,
            addDivider = function() -- Line: 333; upvalues: T_Divider (val), u6 (ref), a1 (val)
                local v1 = T_Divider:Clone()
                u6 = u6 + 1
                v1.LayoutOrder = u6
                v1.Visible = true
                v1.Parent = a1

                return v1
            end,
            addSectionHeader = function(a1_2) -- Line: 341; upvalues: T_Header (val), u6 (ref), a1 (val)
                local v1 = T_Header:Clone()
                v1.Text = a1_2
                u6 = u6 + 1
                v1.LayoutOrder = u6
                v1.Visible = true
                v1.Parent = a1

                return v1
            end,
            addRow = function(a1_2, a2) -- Line: 350; upvalues: T_Row (val), u6 (ref), a1 (val)
                local v1 = T_Row:Clone()
                v1.Label.Text = a1_2
                v1.Value.Text = tostring(a2)
                u6 = u6 + 1
                v1.LayoutOrder = u6
                v1.Visible = true
                v1.Parent = a1

                return v1
            end,
            addMaterials = function(a1_2)
                -- Line: 360
                -- upvalues: material_imgs (upval), T_Divider (val), u6 (ref), a1 (val), T_Header (val), T_MatRow (val)
                local v1, v2
                local v3 = false

                for k in pairs(material_imgs) do
                    if a1_2[k] then
                        v3 = true
                        break
                    end
                end

                if not v3 then
                    return
                end

                v3 = T_Divider:Clone()
                u6 = u6 + 1
                v3.LayoutOrder = u6
                v3.Visible = true
                v3.Parent = a1
                local v4 = T_Header:Clone()
                v4.Text = "Material Cost"
                u6 = u6 + 1
                v4.LayoutOrder = u6
                v4.Visible = true
                v4.Parent = a1

                for k2, v in pairs(material_imgs) do
                    v1 = a1_2[k2]

                    if v1 then
                        v2 = T_MatRow:Clone()
                        v2.Icon.Image = v
                        v2.Label.Text = k2:gsub("_", " ")
                        v2.Value.Text = tostring(v1)
                        u6 = u6 + 1
                        v2.LayoutOrder = u6
                        v2.Visible = true
                        v2.Parent = a1
                    end
                end
            end,
            addDescription = function(a1_2) -- Line: 387; upvalues: T_Divider (val), u6 (ref), a1 (val), T_Header (val), T_Desc (val)
                local v1 = T_Divider:Clone()
                u6 = u6 + 1
                v1.LayoutOrder = u6
                v1.Visible = true
                v1.Parent = a1
                v1 = T_Header:Clone()
                v1.Text = "Description"
                u6 = u6 + 1
                v1.LayoutOrder = u6
                v1.Visible = true
                v1.Parent = a1
                v1 = T_Desc:Clone()
                v1.Text = a1_2.Desc or "No Description"
                v1.TextSize = 14
                v1.Visible = true
                v1.Size = UDim2.new(1, 0, 0, 0)
                v1.AutomaticSize = Enum.AutomaticSize.Y
                u6 = u6 + 1
                v1.LayoutOrder = u6
                v1.Parent = a1
            end,
        }
    end

    local u176 = {kind = kind}
    u176.rendered = Instance.new("BindableEvent")

    function u176.buttons() -- Line: 414; upvalues: u79 (ref)
        return u79
    end

    local u184 = {}
    local u185 = nil

    local function makeCard(a1, a2)
        -- Line: 421
        -- upvalues: ReplicatedStorage (upval), template (val), aliasText (upval), ModuleFilter (upval)
        -- upvalues: rarity_colors (upval), LocalFuncs (upval), rowBuilders (val), enter (val)
        local v1 = a1[2]
        local u3 = a1[1]
        local v2 = ReplicatedStorage[template]:Clone()
        v2.Name = u3
        local Frame = v2.Frame
        Frame.ModuleName.Text = v1.DisplayName or u3
        Frame.Rarity.Text = v1.Rarity
        Frame.Tier.Text = "Tier " .. v1.Tier

        v2:SetAttribute("DisplayName", v1.DisplayName)
        v2:SetAttribute("SearchAlias", (aliasText(v1)))
        v2:SetAttribute("Nation", (ModuleFilter.canon("Nation", v1.Nation)))
        v2:SetAttribute("Era", (ModuleFilter.canon("Era", v1.Era)))
        v2:SetAttribute("Tier", (ModuleFilter.canon("Tier", v1.Tier)))

        local v3 = rarity_colors[v1.Rarity]

        if v3 then
            Frame.Rarity.TextColor3 = v3.text
            v2.BackgroundColor3 = v3.bg
            Frame.ModuleName.UIGradient.Color = v3.gradient
        end

        local ViewportFrame = v2.ViewportFrame
        local v4 = Instance.new("Camera", ViewportFrame)
        ViewportFrame.CurrentCamera = ViewportFrame:WaitForChild("Camera")
        v4.FieldOfView = 0.5

        if v1.ImageId then
            local ImageLabel = Instance.new("ImageLabel")
            ImageLabel.BackgroundTransparency = 1
            ImageLabel.BorderSizePixel = 0
            ImageLabel.ScaleType = Enum.ScaleType.Crop
            ImageLabel.Size = UDim2.new(1, 0, 0.7, 0)
            ImageLabel.ZIndex = -99
            ImageLabel.Image = "https://www.roblox.com/asset-thumbnail/image?assetId="
                .. v1.ImageId .. "&width=420&height=420&format=png"
            ImageLabel.Parent = v2
        end

        v2.MouseEnter:Connect(function() -- Line: 462; upvalues: LocalFuncs (upval)
            LocalFuncs.PlaySound("MouseOver")
        end)

        a2(
            v2,
            a1,
            rowBuilders(Frame.Frame.Container),
            function(a1) -- Line: 467
                return a1
            end
        )

        v2.MouseButton1Click:Connect(function() -- Line: 471; upvalues: enter (upval), u3 (val)
            _G.canswitchslots = false
            task.spawn(function() -- Line: 473
                task.wait(2)

                _G.canswitchslots = true
            end)

            enter(u3)
        end)

        return v2
    end

    local function renderRows(a1, a2, a3)
        -- Line: 485
        -- upvalues: u185 (ref), u184 (val), makeCard (val), u79 (ref), u73 (ref), kind (val), showPage (val), u77 (ref)
        -- upvalues: u176 (val)
        local v1, v2, v3
        table.sort(
            a1,
            function(a1, a2) -- Line: 486
                local v1 = tonumber(a1[2].Tier)
                return tonumber(a2[2].Tier) < v1
            end
        )

        u185 = {rows = a1, shouldInclude = a2, buildButton = a3}
        local v4 = {}
        local v5 = {}
        local v6 = {}

        for i, v in ipairs(a1) do
            v1 = v[1]
            v2 = u184[v1]

            if not v2 then
                u184[v1] = (makeCard(v, a3))
            end

            v2.LayoutOrder = i
            v4[i] = v2
            v6[v1] = true
            v3 = {
                Nation = v2:GetAttribute("Nation"),
                Era = v2:GetAttribute("Era"),
                Tier = v2:GetAttribute("Tier"),
            }
            v5[i] = v3
        end

        for k, i2 in pairs(u184) do
            if not v6[k] then
                u184[k] = nil
                i2:Destroy()
            end
        end

        u79 = v4

        if u73 then
            u73:setOptions(kind, v5)
        end

        showPage(u77)
        u176.rendered:Fire()
    end

    function u176.render(a1, a2, a3) -- Line: 525; upvalues: renderRows (val)
        local v1 = {}

        for k, v in pairs(a1) do
            if a2(v) and not v[2].special then
                v1[#v1 + 1] = v
            end
        end

        renderRows(v1, a2, a3)
    end

    task.spawn(function()
        -- Line: 536
        -- upvalues: ReplicatedStorage (upval), u185 (ref), kind (val), u184 (val), renderRows (val)
        (ReplicatedStorage:WaitForChild("NewModules")).OnClientEvent:Connect(function(a1)
            -- Line: 537
            -- upvalues: u185 (upval), kind (upval), u184 (upval), renderRows (upval)
            if not u185 then
                return
            end

            local v1 = table.clone(u185.rows)
            local v2 = false
            local _ipairs = ipairs
            local v3 = a1[kind] or {}

            for i, v in _ipairs(v3) do
                if u185.shouldInclude(v) and not v[2].special and not u184[v[1]] then
                    v1[#v1 + 1] = v
                    v2 = true
                end
            end

            if v2 then
                renderRows(v1, u185.shouldInclude, u185.buildButton)
            end
        end)
    end)

    local _shared_3 = shared
    local frameListCores = shared.frameListCores or {}
    _shared_3.frameListCores = frameListCores
    shared.frameListCores[kind] = u176

    return u176
end

return v1