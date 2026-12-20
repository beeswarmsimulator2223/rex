-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.TeamLabels
-- Decompile time: 35.60 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
;(game:GetService("StarterGui")):SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)

local RunService = game:GetService("RunService")
local TextChatService = game:GetService("TextChatService")

local function fmtName(a1) -- Line: 6
    return (tostring(a1 or ""):gsub("BOT__", "🤖 "))
end

local u28 = RaycastParams.new()
u28.FilterType = Enum.RaycastFilterType.Exclude
u28.RespectCanCollide = false
local u31 = {}
local u32 = 0

local function registerTeamLabel(a1, a2, a3, a4) -- Line: 18; upvalues: u31 (val)
    table.insert(
        u31,
        {chassis = a1, attach = a2, label = a3, title = a4}
    )
end

RunService.Heartbeat:Connect(function() -- Line: 22; upvalues: u31 (val), LocalPlayer (val), u28 (val), u32 (ref)
    local WorldPosition, v1, v2, v3
    local v4 = #u31

    if v4 == 0 then
        return
    end

    local Position = workspace.CurrentCamera.CFrame.Position
    local v5 = workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
    u28.FilterDescendantsInstances = v5 and {v5} or {}

    for i = 1, (math.ceil(v4 / 3)) do
        if #u31 == 0 then
            break
        end

        u32 = u32 + 1
        v1 = u32

        if #u31 < v1 then
            u32 = 1
        end

        v5 = u31[u32]

        if not v5.label.Parent or not v5.chassis.Parent then
            v1 = #u31
            u31[u32] = u31[v1]
            u31[v1] = nil
            u32 = u32 - 1
        elseif v5.chassis:FindFirstChild("HullNode") then
            WorldPosition = v5.attach.WorldPosition
            v2 = workspace:Raycast(Position, WorldPosition - Position, u28)
            v3 = if not v2 then 0 else 0.65
            v5.label.TextTransparency = v3

            if v5.title then
                v3 = if not v2 then 0 else 0.65
                v5.title.TextTransparency = v3
            end
        else
            v1 = #u31
            u31[u32] = u31[v1]
            u31[v1] = nil
            u32 = u32 - 1
        end
    end
end)

local function whatsup(a1) -- Line: 55; upvalues: LocalPlayer (val), u31 (val)
    if a1:FindFirstChild("HullNode") then
        local v1 = a1:FindFirstChild("TopPoint", true)

        if v1
            and LocalPlayer.Name ~= a1.HullNode:GetAttribute("Owner")
            and not a1.HullNode:FindFirstChild("yom") then
            local v2
            local v3 = Instance.new("Attachment", a1.HullNode)
            v3.Name = "yom"
            v3.Position = Vector3.new(0, a1.HullNode.CFrame:ToObjectSpace(v1.CFrame).Position.Y + 2, 0)
            local Attribute = a1.HullNode:GetAttribute("Owner")
            local v4 = os.clock()

            while true do
                if not (os.clock() - v4 < 10) then
                    break
                end

                v2 = game.Players:FindFirstChild(Attribute)

                if LocalPlayer.Team then
                    if a1:GetAttribute("BOT") then
                        break
                    end

                    if v2 and v2.Team then
                        break
                    end
                end

                task.wait(0.25)
            end

            if a1.Parent and v3.Parent then
                local DisplayName_2, allycolor, enemycolor, refreshLabel, u378, u399, u407, u415
                v4 = a1:FindFirstChild("Hull") or a1

                if not v4:FindFirstChild("FollowHzXD") then
                    local v5 = Instance.new("Part", v4)
                    v5.CollisionGroup = "1IGNORED"
                    v5.CanCollide = false
                    v5.CanQuery = false
                    v5.CanTouch = false
                    v5.Transparency = 1
                    v5.Position = v3.WorldPosition
                    v5.Name = "FollowHzXD"
                    v2 = Instance.new("WeldConstraint", v5)
                    v2.Part0 = a1.HullNode
                    v2.Part1 = v5
                end

                if not (a1:FindFirstChild("Hull") or a1):FindFirstChild("BubbleAnchor") then
                    v4 = Instance.new("Part", a1:FindFirstChild("Hull") or a1)
                    v4.CollisionGroup = "1IGNORED"
                    v4.CanCollide = false
                    v4.CanQuery = false
                    v4.CanTouch = false
                    v4.Transparency = 1
                    v4.Massless = true
                    v4.Position = v3.WorldPosition + Vector3.new(0, 3, 0)
                    v4.Name = "BubbleAnchor"
                    v2 = Instance.new("WeldConstraint", v4)
                    v2.Part0 = a1.HullNode
                    v2.Part1 = v4
                end

                local BillboardGui = Instance.new("BillboardGui")
                BillboardGui.Size = UDim2.new(5, 0, 1, 0)
                BillboardGui.Adornee = v3
                local ImageLabel = Instance.new("ImageLabel")
                ImageLabel.Size = UDim2.new(1, 0, 1, 0)
                ImageLabel.AnchorPoint = Vector2.new(0.5, 0)
                ImageLabel.Position = UDim2.new(0.5, 0, 0, 0)
                ImageLabel.Image = "rbxassetid://15419953087"
                ImageLabel.BackgroundTransparency = 1
                ImageLabel.AutomaticSize = Enum.AutomaticSize.X
                ImageLabel.ScaleType = Enum.ScaleType.Slice
                ImageLabel.SliceCenter = Rect.new(100, 100, 100, 100)
                ImageLabel.ImageTransparency = 1
                ImageLabel.Parent = BillboardGui
                local u184 = Instance.new("TextLabel", ImageLabel)
                u184.BackgroundTransparency = 1
                local u196 = game.Players:FindFirstChild((a1.HullNode:GetAttribute("Owner")))
                local DisplayName = u196 and u196.DisplayName or a1.HullNode:GetAttribute("Owner")
                u184.Text = "  " .. tostring(DisplayName or ""):gsub("BOT__", "🤖 ") .. "  "
                u184.TextStrokeTransparency = 0.8
                u184.TextYAlignment = Enum.TextYAlignment.Center
                u184.Size = UDim2.new(1, 0, 1, 0)
                u184.AnchorPoint = Vector2.new(0.5, 0.5)
                u184.Position = UDim2.new(0.5, 0, 0.5, 0)
                u184.BackgroundColor3 = Color3.new(0, 0, 0)
                u184.Font = Enum.Font.GothamBold
                u184.TextScaled = true
                u184.AutoLocalize = false
                local TextLabel = Instance.new("TextLabel")
                TextLabel.Name = "Title"
                TextLabel.BackgroundTransparency = 1
                TextLabel.AnchorPoint = Vector2.new(0.5, 1)
                TextLabel.Position = UDim2.new(0.5, 0, 1, 0)
                TextLabel.Font = Enum.Font.Gotham
                TextLabel.TextColor3 = Color3.fromRGB(219, 219, 219)
                TextLabel.TextStrokeTransparency = 0.8
                TextLabel.TextScaled = true
                TextLabel.AutoLocalize = false
                TextLabel.Visible = false
                TextLabel.Parent = BillboardGui
                local u278 = UDim.new(5, 0)
                local u279 = 1
                local u280 = 0
                local u281 = 1
                local u282 = false

                local function applyRows()
                    -- Line: 153
                    -- upvalues: u281 (ref), u282 (ref), BillboardGui (val), u278 (ref), u279 (ref), u280 (ref)
                    -- upvalues: ImageLabel (val), TextLabel (val)
                    local v1 = u281 + (if not u282 then 0 else 0.62)
                    BillboardGui.Size = UDim2.new(u278.Scale, u278.Offset, u279 * v1, u280)
                    ImageLabel.Size = UDim2.new(1, 0, u281 / v1, 0)
                    TextLabel.Size = UDim2.new(1, 0, 0.62 / v1, 0)
                end

                local function refreshTitle()
                    -- Line: 160
                    -- upvalues: u196 (val), u282 (ref), TextLabel (val), applyRows (val)
                    local Attribute = u196 and u196:GetAttribute("title")
                    local v1 = not (type(Attribute) ~= "string") and Attribute:sub(1, 20) or nil
                    local v2 = false

                    if v1 ~= nil then
                        v2 = false

                        if v1 ~= "" then
                            v2 = v1 ~= "No Title"
                        end
                    end

                    u282 = v2

                    if u282 then
                        TextLabel.Text = v1
                    end

                    TextLabel.Visible = u282
                    applyRows()
                end

                if u196 then
                    local u296 = (u196:GetAttributeChangedSignal("title")):Connect(refreshTitle)
                    TextLabel.Destroying:Once(function() -- Line: 173; upvalues: u296 (val)
                        u296:Disconnect()
                    end)
                end

                if not a1:GetAttribute("BOT") or not LocalPlayer.Team then
                    if not u196 or not LocalPlayer.Team or u196.Team ~= LocalPlayer.Team then
                        enemycolor = _G.enemycolor or Color3.new(0.941176, 0.27451, 0.27451)
                        u184.TextColor3 = enemycolor

                        task.delay(
                            5,
                            function() -- Line: 223; upvalues: u184 (val)
                                if u184.Parent and _G.enemycolor then
                                    u184.TextColor3 = _G.enemycolor
                                end
                            end
                        )

                        BillboardGui.MaxDistance = 357
                    else
                        u278 = (UDim.new(10, 80))
                        u279 = 2
                        u280 = 16

                        applyRows()

                        allycolor = _G.allycolor or Color3.new(0, 0.501961, 0.941176)
                        u184.TextColor3 = allycolor

                        task.delay(
                            5,
                            function() -- Line: 184; upvalues: u184 (val)
                                if u184.Parent and _G.allycolor then
                                    u184.TextColor3 = _G.allycolor
                                end
                            end
                        )

                        BillboardGui.AlwaysOnTop = true
                        DisplayName_2 = u196 and u196.DisplayName
                            or a1.HullNode:GetAttribute("Owner")
                        u378 = (tostring(DisplayName_2 or ""):gsub("BOT__", "🤖 "))

                        function refreshLabel()
                            -- Line: 192
                            -- upvalues: a1 (val), u184 (val), u378 (val), u281 (ref), applyRows (val)
                            local Attribute = a1:GetAttribute("FireTimeLeft")
                            local Attribute_2 = a1:GetAttribute("RepairTimeLeft")
                            local Attribute_3 = a1:GetAttribute("CrewTimeLeft")
                            local v1 = {}

                            if Attribute then
                                table.insert(v1, "🧯 " .. (math.round(Attribute)) .. "s")
                            end

                            if Attribute_2 then
                                table.insert(v1, "🛠️ " .. (math.round(Attribute_2)) .. "s")
                            end

                            if Attribute_3 then
                                table.insert(v1, "👤 " .. (math.round(Attribute_3)) .. "s")
                            end

                            if not (#v1 > 0) then
                                u184.Text = "  " .. u378 .. "  "
                                u281 = 1
                            else
                                u184.Text = "  " .. u378 .. "\n" .. (table.concat(v1, "   ")) .. "  "
                                u281 = 1.7
                            end

                            applyRows()
                        end

                        u399 = (a1:GetAttributeChangedSignal("FireTimeLeft")):Connect(refreshLabel)
                        u407 = (a1:GetAttributeChangedSignal("RepairTimeLeft")):Connect(refreshLabel)
                        u415 = (a1:GetAttributeChangedSignal("CrewTimeLeft")):Connect(refreshLabel)

                        u184.Destroying:Once(function() -- Line: 212; upvalues: u399 (val), u407 (val), u415 (val)
                            u399:Disconnect()
                            u407:Disconnect()
                            u415:Disconnect()
                        end)

                        refreshLabel()

                        table.insert(
                            u31,
                            {chassis = a1, attach = v3, label = u184, title = TextLabel}
                        )
                    end
                elseif (a1:GetAttribute("team")) == LocalPlayer.Team.Name then
                    u278 = (UDim.new(10, 80))
                    u279 = 2
                    u280 = 16

                    applyRows()

                    allycolor = _G.allycolor or Color3.new(0, 0.501961, 0.941176)
                    u184.TextColor3 = allycolor

                    task.delay(
                        5,
                        function() -- Line: 184; upvalues: u184 (val)
                            if u184.Parent and _G.allycolor then
                                u184.TextColor3 = _G.allycolor
                            end
                        end
                    )

                    BillboardGui.AlwaysOnTop = true
                    DisplayName_2 = u196 and u196.DisplayName or a1.HullNode:GetAttribute("Owner")
                    u378 = (tostring(DisplayName_2 or ""):gsub("BOT__", "🤖 "))

                    function refreshLabel()
                        -- Line: 192
                        -- upvalues: a1 (val), u184 (val), u378 (val), u281 (ref), applyRows (val)
                        local Attribute = a1:GetAttribute("FireTimeLeft")
                        local Attribute_2 = a1:GetAttribute("RepairTimeLeft")
                        local Attribute_3 = a1:GetAttribute("CrewTimeLeft")
                        local v1 = {}

                        if Attribute then
                            table.insert(v1, "🧯 " .. (math.round(Attribute)) .. "s")
                        end

                        if Attribute_2 then
                            table.insert(v1, "🛠️ " .. (math.round(Attribute_2)) .. "s")
                        end

                        if Attribute_3 then
                            table.insert(v1, "👤 " .. (math.round(Attribute_3)) .. "s")
                        end

                        if not (#v1 > 0) then
                            u184.Text = "  " .. u378 .. "  "
                            u281 = 1
                        else
                            u184.Text = "  " .. u378 .. "\n" .. (table.concat(v1, "   ")) .. "  "
                            u281 = 1.7
                        end

                        applyRows()
                    end

                    u399 = (a1:GetAttributeChangedSignal("FireTimeLeft")):Connect(refreshLabel)
                    u407 = (a1:GetAttributeChangedSignal("RepairTimeLeft")):Connect(refreshLabel)
                    u415 = (a1:GetAttributeChangedSignal("CrewTimeLeft")):Connect(refreshLabel)

                    u184.Destroying:Once(function() -- Line: 212; upvalues: u399 (val), u407 (val), u415 (val)
                        u399:Disconnect()
                        u407:Disconnect()
                        u415:Disconnect()
                    end)

                    refreshLabel()

                    table.insert(
                        u31,
                        {chassis = a1, attach = v3, label = u184, title = TextLabel}
                    )
                elseif not u196 or not LocalPlayer.Team or u196.Team ~= LocalPlayer.Team then
                    enemycolor = _G.enemycolor or Color3.new(0.941176, 0.27451, 0.27451)
                    u184.TextColor3 = enemycolor

                    task.delay(
                        5,
                        function() -- Line: 223; upvalues: u184 (val)
                            if u184.Parent and _G.enemycolor then
                                u184.TextColor3 = _G.enemycolor
                            end
                        end
                    )

                    BillboardGui.MaxDistance = 357
                else
                    u278 = (UDim.new(10, 80))
                    u279 = 2
                    u280 = 16

                    applyRows()

                    allycolor = _G.allycolor or Color3.new(0, 0.501961, 0.941176)
                    u184.TextColor3 = allycolor

                    task.delay(
                        5,
                        function() -- Line: 184; upvalues: u184 (val)
                            if u184.Parent and _G.allycolor then
                                u184.TextColor3 = _G.allycolor
                            end
                        end
                    )

                    BillboardGui.AlwaysOnTop = true
                    DisplayName_2 = u196 and u196.DisplayName or a1.HullNode:GetAttribute("Owner")
                    u378 = (tostring(DisplayName_2 or ""):gsub("BOT__", "🤖 "))

                    function refreshLabel()
                        -- Line: 192
                        -- upvalues: a1 (val), u184 (val), u378 (val), u281 (ref), applyRows (val)
                        local Attribute = a1:GetAttribute("FireTimeLeft")
                        local Attribute_2 = a1:GetAttribute("RepairTimeLeft")
                        local Attribute_3 = a1:GetAttribute("CrewTimeLeft")
                        local v1 = {}

                        if Attribute then
                            table.insert(v1, "🧯 " .. (math.round(Attribute)) .. "s")
                        end

                        if Attribute_2 then
                            table.insert(v1, "🛠️ " .. (math.round(Attribute_2)) .. "s")
                        end

                        if Attribute_3 then
                            table.insert(v1, "👤 " .. (math.round(Attribute_3)) .. "s")
                        end

                        if not (#v1 > 0) then
                            u184.Text = "  " .. u378 .. "  "
                            u281 = 1
                        else
                            u184.Text = "  " .. u378 .. "\n" .. (table.concat(v1, "   ")) .. "  "
                            u281 = 1.7
                        end

                        applyRows()
                    end

                    u399 = (a1:GetAttributeChangedSignal("FireTimeLeft")):Connect(refreshLabel)
                    u407 = (a1:GetAttributeChangedSignal("RepairTimeLeft")):Connect(refreshLabel)
                    u415 = (a1:GetAttributeChangedSignal("CrewTimeLeft")):Connect(refreshLabel)

                    u184.Destroying:Once(function() -- Line: 212; upvalues: u399 (val), u407 (val), u415 (val)
                        u399:Disconnect()
                        u407:Disconnect()
                        u415:Disconnect()
                    end)

                    refreshLabel()

                    table.insert(
                        u31,
                        {chassis = a1, attach = v3, label = u184, title = TextLabel}
                    )
                end

                refreshTitle()

                BillboardGui.Parent = v3
            end
        end
    end
end

TextChatService.MessageReceived:Connect(function(a1)
    -- Line: 236
    -- upvalues: LocalPlayer (val), TextChatService (val)
    -- types: a1: userdata
    if a1.TextSource then
        if a1.TextSource.UserId == LocalPlayer.UserId then
            return
        end

        local v1 = workspace.Vehicles:FindFirstChild("Chassis" .. a1.TextSource.Name)

        if v1 then
            local BubbleAnchor = v1:FindFirstChild("BubbleAnchor", true)
                or (v1:FindFirstChild("Hull") or v1):FindFirstChild("FollowHz", true)
                    or v1:FindFirstChild("FollowHz", true) or v1:FindFirstChild("HullNode")

            if BubbleAnchor then
                TextChatService:DisplayBubble(BubbleAnchor, a1.Text)
            end
        end
    end
end)

local _next = next
local Children, Children_2 = workspace.Vehicles:GetChildren()

for k, v in _next, Children, Children_2 do
    task.defer(function() -- Line: 257; upvalues: whatsup (val), v (val)
        whatsup(v)
        return nil
    end)
end

game.ReplicatedStorage.Ready.OnClientEvent:Connect(function(a1) -- Line: 263; upvalues: whatsup (val)
    task.defer(function() -- Line: 264; upvalues: whatsup (upval), a1 (val)
        whatsup(a1)
        return nil
    end)
end)

;(game.ReplicatedStorage:WaitForChild("Leaderboard")).OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 270
    -- upvalues: whatsup (val)
    if a2 == "clear" then
        local _next = next
        local Descendants, Descendants_2 = workspace.Vehicles:GetDescendants()

        for k, v in _next, Descendants, Descendants_2 do
            if v.Name == "yom" then
                v:Destroy()
            end
        end

        local _next_2 = next
        local Children, Children_2 = workspace.Vehicles:GetChildren()

        for k2, i in _next_2, Children, Children_2 do
            task.defer(function() -- Line: 278; upvalues: whatsup (upval), i (val)
                whatsup(i)
                return nil
            end)
        end
    end
end)