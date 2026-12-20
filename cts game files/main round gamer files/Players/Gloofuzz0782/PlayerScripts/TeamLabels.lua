-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.TeamLabels
-- Decompile time: 20.06 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
;(game:GetService("StarterGui")):SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)

local RunService = game:GetService("RunService")
local TextChatService = game:GetService("TextChatService")

local function fmtName(a1) -- Line: 6
    return (tostring(a1 or ""):gsub("BOT__", "🤖 "))
end

local function ownChassisName() -- Line: 10; upvalues: LocalPlayer (val)
    local Attribute = LocalPlayer:GetAttribute("CrewChassis")

    if type(Attribute) == "string" and Attribute ~= "" then
        return Attribute
    end

    return "Chassis" .. LocalPlayer.Name
end

local function clearOwnLabel() -- Line: 18; upvalues: LocalPlayer (val)
    local Vehicles = workspace.Vehicles
    local Attribute = LocalPlayer:GetAttribute("CrewChassis")
    local v1 = Vehicles:FindFirstChild(if type(Attribute) ~= "string" then "Chassis" .. LocalPlayer.Name else if Attribute == "" then "Chassis" .. LocalPlayer.Name else Attribute)
    local HullNode = v1 and v1:FindFirstChild("HullNode")
    v1 = HullNode and HullNode:FindFirstChild("yom")

    if v1 then
        v1:Destroy()
    end
end

;(LocalPlayer:GetAttributeChangedSignal("CrewChassis")):Connect(function() -- Line: 27; upvalues: clearOwnLabel (val)
    task.defer(clearOwnLabel)
end)

local u38 = RaycastParams.new()
u38.FilterType = Enum.RaycastFilterType.Exclude
u38.RespectCanCollide = false
local u41 = {}
local u42 = 0

local function registerTeamLabel(a1, a2, a3, a4) -- Line: 39; upvalues: u41 (val)
    table.insert(
        u41,
        {chassis = a1, attach = a2, label = a3, title = a4}
    )
end

RunService.Heartbeat:Connect(function() -- Line: 43; upvalues: u41 (val), LocalPlayer (val), u38 (val), u42 (ref)
    local WorldPosition, v1, v2, v3
    local v4 = #u41

    if v4 == 0 then
        return
    end

    local Position = workspace.CurrentCamera.CFrame.Position
    local v5 = workspace.Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name)
    u38.FilterDescendantsInstances = v5 and {v5} or {}

    for i = 1, (math.ceil(v4 / 3)) do
        if #u41 == 0 then
            break
        end

        u42 = u42 + 1
        v1 = u42

        if #u41 < v1 then
            u42 = 1
        end

        v5 = u41[u42]

        if not v5.label.Parent or not v5.chassis.Parent then
            v1 = #u41
            u41[u42] = u41[v1]
            u41[v1] = nil
            u42 = u42 - 1
        elseif v5.chassis:FindFirstChild("HullNode") then
            WorldPosition = v5.attach.WorldPosition
            v2 = workspace:Raycast(Position, WorldPosition - Position, u38)
            v3 = if not v2 then 0 else 0.65
            v5.label.TextTransparency = v3

            if v5.title then
                v3 = if not v2 then 0 else 0.65
                v5.title.TextTransparency = v3
            end
        else
            v1 = #u41
            u41[u42] = u41[v1]
            u41[v1] = nil
            u42 = u42 - 1
        end
    end
end)

local function whatsup(a1) -- Line: 76; upvalues: LocalPlayer (val), u41 (val)
    if a1:FindFirstChild("HullNode") then
        local v1 = a1:FindFirstChild("TopPoint", true)

        if v1 then
            local Name = a1.Name
            local Attribute = LocalPlayer:GetAttribute("CrewChassis")
            local v2 = if type(Attribute) ~= "string" then
                "Chassis" .. LocalPlayer.Name
            else
                if Attribute == "" then "Chassis" .. LocalPlayer.Name else Attribute

            if Name ~= v2
                and LocalPlayer.Name ~= a1.HullNode:GetAttribute("Owner")
                and not a1.HullNode:FindFirstChild("yom") then
                local v3
                local v4 = Instance.new("Attachment", a1.HullNode)
                v4.Name = "yom"
                v4.Position = Vector3.new(0, a1.HullNode.CFrame:ToObjectSpace(v1.CFrame).Position.Y + 2, 0)
                local Attribute_2 = a1.HullNode:GetAttribute("Owner")
                local v5 = os.clock()

                while true do
                    if not (os.clock() - v5 < 10) then
                        break
                    end

                    v3 = game.Players:FindFirstChild(Attribute_2)

                    if LocalPlayer.Team then
                        if a1:GetAttribute("BOT") then
                            break
                        end

                        if v3 and v3.Team then
                            break
                        end
                    end

                    task.wait(0.25)
                end

                if a1.Parent and v4.Parent then
                    local DisplayName_2, allycolor, enemycolor, refreshLabel, u399, u420, u428, u436
                    v5 = a1:FindFirstChild("Hull") or a1

                    if not v5:FindFirstChild("FollowHzXD") then
                        v2 = Instance.new("Part", v5)
                        v2.CollisionGroup = "1IGNORED"
                        v2.CanCollide = false
                        v2.CanQuery = false
                        v2.CanTouch = false
                        v2.Transparency = 1
                        v2.Position = v4.WorldPosition
                        v2.Name = "FollowHzXD"
                        v3 = Instance.new("WeldConstraint", v2)
                        v3.Part0 = a1.HullNode
                        v3.Part1 = v2
                    end

                    if not (a1:FindFirstChild("Hull") or a1):FindFirstChild("BubbleAnchor") then
                        v5 = Instance.new("Part", a1:FindFirstChild("Hull") or a1)
                        v5.CollisionGroup = "1IGNORED"
                        v5.CanCollide = false
                        v5.CanQuery = false
                        v5.CanTouch = false
                        v5.Transparency = 1
                        v5.Massless = true
                        v5.Position = v4.WorldPosition + Vector3.new(0, 3, 0)
                        v5.Name = "BubbleAnchor"
                        v3 = Instance.new("WeldConstraint", v5)
                        v3.Part0 = a1.HullNode
                        v3.Part1 = v5
                    end

                    local BillboardGui = Instance.new("BillboardGui")
                    BillboardGui.Size = UDim2.new(5, 0, 1, 0)
                    BillboardGui.Adornee = v4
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
                    local u205 = Instance.new("TextLabel", ImageLabel)
                    u205.BackgroundTransparency = 1
                    local u217 = game.Players:FindFirstChild((a1.HullNode:GetAttribute("Owner")))
                    local DisplayName = u217 and u217.DisplayName
                        or a1.HullNode:GetAttribute("Owner")
                    u205.Text = "  " .. tostring(DisplayName or ""):gsub("BOT__", "🤖 ") .. "  "
                    u205.TextStrokeTransparency = 0.8
                    u205.TextYAlignment = Enum.TextYAlignment.Center
                    u205.Size = UDim2.new(1, 0, 1, 0)
                    u205.AnchorPoint = Vector2.new(0.5, 0.5)
                    u205.Position = UDim2.new(0.5, 0, 0.5, 0)
                    u205.BackgroundColor3 = Color3.new(0, 0, 0)
                    u205.Font = Enum.Font.GothamBold
                    u205.TextScaled = true
                    u205.AutoLocalize = false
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
                    local u299 = UDim.new(5, 0)
                    local u300 = 1
                    local u301 = 0
                    local u302 = 1
                    local u303 = false

                    local function applyRows()
                        -- Line: 174
                        -- upvalues: u302 (ref), u303 (ref), BillboardGui (val), u299 (ref), u300 (ref), u301 (ref)
                        -- upvalues: ImageLabel (val), TextLabel (val)
                        local v1 = u302 + (if not u303 then 0 else 0.62)
                        BillboardGui.Size = UDim2.new(u299.Scale, u299.Offset, u300 * v1, u301)
                        ImageLabel.Size = UDim2.new(1, 0, u302 / v1, 0)
                        TextLabel.Size = UDim2.new(1, 0, 0.62 / v1, 0)
                    end

                    local function refreshTitle()
                        -- Line: 181
                        -- upvalues: u217 (val), u303 (ref), TextLabel (val), applyRows (val)
                        local Attribute = u217 and u217:GetAttribute("title")
                        local v1 = not (type(Attribute) ~= "string") and Attribute:sub(1, 20) or nil
                        local v2 = false

                        if v1 ~= nil then
                            v2 = false

                            if v1 ~= "" then
                                v2 = v1 ~= "No Title"
                            end
                        end

                        u303 = v2

                        if u303 then
                            TextLabel.Text = v1
                        end

                        TextLabel.Visible = u303
                        applyRows()
                    end

                    if u217 then
                        local u317 = (u217:GetAttributeChangedSignal("title")):Connect(refreshTitle)
                        TextLabel.Destroying:Once(function() -- Line: 194; upvalues: u317 (val)
                            u317:Disconnect()
                        end)
                    end

                    if not a1:GetAttribute("BOT") or not LocalPlayer.Team then
                        if not u217
                            or not LocalPlayer.Team
                            or u217.Team ~= LocalPlayer.Team then
                            enemycolor = _G.enemycolor or Color3.new(0.941176, 0.27451, 0.27451)
                            u205.TextColor3 = enemycolor

                            task.delay(
                                5,
                                function() -- Line: 244; upvalues: u205 (val)
                                    if u205.Parent and _G.enemycolor then
                                        u205.TextColor3 = _G.enemycolor
                                    end
                                end
                            )

                            BillboardGui.MaxDistance = 357
                        else
                            u299 = (UDim.new(10, 80))
                            u300 = 2
                            u301 = 16

                            applyRows()

                            allycolor = _G.allycolor or Color3.new(0, 0.501961, 0.941176)
                            u205.TextColor3 = allycolor

                            task.delay(
                                5,
                                function() -- Line: 205; upvalues: u205 (val)
                                    if u205.Parent and _G.allycolor then
                                        u205.TextColor3 = _G.allycolor
                                    end
                                end
                            )

                            BillboardGui.AlwaysOnTop = true
                            DisplayName_2 = u217 and u217.DisplayName
                                or a1.HullNode:GetAttribute("Owner")
                            u399 = (tostring(DisplayName_2 or ""):gsub("BOT__", "🤖 "))

                            function refreshLabel()
                                -- Line: 213
                                -- upvalues: a1 (val), u205 (val), u399 (val), u302 (ref), applyRows (val)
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
                                    u205.Text = "  " .. u399 .. "  "
                                    u302 = 1
                                else
                                    u205.Text = "  "
                                        .. u399 .. "\n" .. (table.concat(v1, "   ")) .. "  "
                                    u302 = 1.7
                                end

                                applyRows()
                            end

                            u420 = (a1:GetAttributeChangedSignal("FireTimeLeft")):Connect(refreshLabel)
                            u428 = (a1:GetAttributeChangedSignal("RepairTimeLeft")):Connect(refreshLabel)
                            u436 = (a1:GetAttributeChangedSignal("CrewTimeLeft")):Connect(refreshLabel)

                            u205.Destroying:Once(function() -- Line: 233; upvalues: u420 (val), u428 (val), u436 (val)
                                u420:Disconnect()
                                u428:Disconnect()
                                u436:Disconnect()
                            end)

                            refreshLabel()

                            table.insert(
                                u41,
                                {chassis = a1, attach = v4, label = u205, title = TextLabel}
                            )
                        end
                    elseif (a1:GetAttribute("team")) == LocalPlayer.Team.Name then
                        u299 = (UDim.new(10, 80))
                        u300 = 2
                        u301 = 16

                        applyRows()

                        allycolor = _G.allycolor or Color3.new(0, 0.501961, 0.941176)
                        u205.TextColor3 = allycolor

                        task.delay(
                            5,
                            function() -- Line: 205; upvalues: u205 (val)
                                if u205.Parent and _G.allycolor then
                                    u205.TextColor3 = _G.allycolor
                                end
                            end
                        )

                        BillboardGui.AlwaysOnTop = true
                        DisplayName_2 = u217 and u217.DisplayName
                            or a1.HullNode:GetAttribute("Owner")
                        u399 = (tostring(DisplayName_2 or ""):gsub("BOT__", "🤖 "))

                        function refreshLabel()
                            -- Line: 213
                            -- upvalues: a1 (val), u205 (val), u399 (val), u302 (ref), applyRows (val)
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
                                u205.Text = "  " .. u399 .. "  "
                                u302 = 1
                            else
                                u205.Text = "  " .. u399 .. "\n" .. (table.concat(v1, "   ")) .. "  "
                                u302 = 1.7
                            end

                            applyRows()
                        end

                        u420 = (a1:GetAttributeChangedSignal("FireTimeLeft")):Connect(refreshLabel)
                        u428 = (a1:GetAttributeChangedSignal("RepairTimeLeft")):Connect(refreshLabel)
                        u436 = (a1:GetAttributeChangedSignal("CrewTimeLeft")):Connect(refreshLabel)

                        u205.Destroying:Once(function() -- Line: 233; upvalues: u420 (val), u428 (val), u436 (val)
                            u420:Disconnect()
                            u428:Disconnect()
                            u436:Disconnect()
                        end)

                        refreshLabel()

                        table.insert(
                            u41,
                            {chassis = a1, attach = v4, label = u205, title = TextLabel}
                        )
                    elseif not u217 or not LocalPlayer.Team or u217.Team ~= LocalPlayer.Team then
                        enemycolor = _G.enemycolor or Color3.new(0.941176, 0.27451, 0.27451)
                        u205.TextColor3 = enemycolor

                        task.delay(
                            5,
                            function() -- Line: 244; upvalues: u205 (val)
                                if u205.Parent and _G.enemycolor then
                                    u205.TextColor3 = _G.enemycolor
                                end
                            end
                        )

                        BillboardGui.MaxDistance = 357
                    else
                        u299 = (UDim.new(10, 80))
                        u300 = 2
                        u301 = 16

                        applyRows()

                        allycolor = _G.allycolor or Color3.new(0, 0.501961, 0.941176)
                        u205.TextColor3 = allycolor

                        task.delay(
                            5,
                            function() -- Line: 205; upvalues: u205 (val)
                                if u205.Parent and _G.allycolor then
                                    u205.TextColor3 = _G.allycolor
                                end
                            end
                        )

                        BillboardGui.AlwaysOnTop = true
                        DisplayName_2 = u217 and u217.DisplayName
                            or a1.HullNode:GetAttribute("Owner")
                        u399 = (tostring(DisplayName_2 or ""):gsub("BOT__", "🤖 "))

                        function refreshLabel()
                            -- Line: 213
                            -- upvalues: a1 (val), u205 (val), u399 (val), u302 (ref), applyRows (val)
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
                                u205.Text = "  " .. u399 .. "  "
                                u302 = 1
                            else
                                u205.Text = "  " .. u399 .. "\n" .. (table.concat(v1, "   ")) .. "  "
                                u302 = 1.7
                            end

                            applyRows()
                        end

                        u420 = (a1:GetAttributeChangedSignal("FireTimeLeft")):Connect(refreshLabel)
                        u428 = (a1:GetAttributeChangedSignal("RepairTimeLeft")):Connect(refreshLabel)
                        u436 = (a1:GetAttributeChangedSignal("CrewTimeLeft")):Connect(refreshLabel)

                        u205.Destroying:Once(function() -- Line: 233; upvalues: u420 (val), u428 (val), u436 (val)
                            u420:Disconnect()
                            u428:Disconnect()
                            u436:Disconnect()
                        end)

                        refreshLabel()

                        table.insert(
                            u41,
                            {chassis = a1, attach = v4, label = u205, title = TextLabel}
                        )
                    end

                    refreshTitle()

                    BillboardGui.Parent = v4
                end
            end
        end
    end
end

TextChatService.MessageReceived:Connect(function(a1)
    -- Line: 257
    -- upvalues: LocalPlayer (val), TextChatService (val)
    -- types: a1: userdata
    if a1.TextSource then
        if a1.TextSource.UserId == LocalPlayer.UserId then
            return
        end

        local PlayerByUserId = (game:GetService("Players")):GetPlayerByUserId(a1.TextSource.UserId)
        local Attribute = PlayerByUserId and PlayerByUserId:GetAttribute("CrewChassis")

        if type(Attribute) ~= "string" or Attribute == "" then
            Attribute = "Chassis" .. a1.TextSource.Name
        end

        local v1 = workspace.Vehicles:FindFirstChild(Attribute)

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
    task.defer(function() -- Line: 283; upvalues: whatsup (val), v (val)
        whatsup(v)
        return nil
    end)
end

game.ReplicatedStorage.Ready.OnClientEvent:Connect(function(a1) -- Line: 289; upvalues: whatsup (val)
    task.defer(function() -- Line: 290; upvalues: whatsup (upval), a1 (val)
        whatsup(a1)
        return nil
    end)
end)

;(game.ReplicatedStorage:WaitForChild("Leaderboard")).OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 296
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
            task.defer(function() -- Line: 304; upvalues: whatsup (upval), i (val)
                whatsup(i)
                return nil
            end)
        end
    end
end)