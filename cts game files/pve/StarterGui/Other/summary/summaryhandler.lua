-- Script path: game:GetService("StarterGui").Other.summary.summaryhandler
-- Decompile time: 36.84 ms

local base, v1
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local material_imgs = require(ReplicatedStorage:WaitForChild("material_imgs"))
local material_colors = require(ReplicatedStorage:WaitForChild("material_colors"))
local modifier_data = require(ReplicatedStorage:WaitForChild("modifier_data"))
local challenge_modifier_req = require(ReplicatedStorage:WaitForChild("challenge_modifier_req"))
local challenge_crate_rewards = require(ReplicatedStorage:WaitForChild("challenge_crate_rewards"))
local Parent = script.Parent
local header = Parent:WaitForChild("header")
local header2 = Parent:WaitForChild("header2")
local header3 = Parent:WaitForChild("header3")
local results = Parent:WaitForChild("results")
local rewards = Parent:WaitForChild("rewards")
local u70 = Parent:WaitForChild("return")
local vote = Parent:WaitForChild("vote")
local defeat = Parent:WaitForChild("defeat")
local restart = Parent:WaitForChild("restart")

Parent:WaitForChild("earnings")

local failed_bg = Parent:WaitForChild("failed_bg")
local completed_bg = Parent:WaitForChild("completed_bg")
local failed = Parent:WaitForChild("failed")
local completed = Parent:WaitForChild("completed")
local bg = Parent:WaitForChild("bg")
local time = Parent:WaitForChild("time")
local modifiers = Parent:WaitForChild("modifiers")
local list = modifiers:WaitForChild("list")
local template = list:WaitForChild("template")
local cl = header3:WaitForChild("cl")
local normal = bg:WaitForChild("normal")
local complete = bg:WaitForChild("complete")
local failed_2 = bg:WaitForChild("failed")
local u143 = rewards:WaitForChild("yen")
local u148 = rewards:WaitForChild("xp")
local materials = rewards:WaitForChild("materials")
local u157 = rewards:WaitForChild("materials_none")
local u158 = {}
local u159 = false
local u164 = ReplicatedStorage:WaitForChild("restart_v")
local u169 = ReplicatedStorage:WaitForChild("defeat_v")
local restart_v2 = ReplicatedStorage:WaitForChild("restart_v2")
local u177 = 6608498361

if game.PlaceId == 9888471444 then
    u177 = 9888455725
end

local u178 = {
    compact = 700,
    margin = 0.03,
    tight = 2,
    title = 0.75,
    lines = 4,
    card = 2.4,
    on = false,
    gap = {0.012, 4},
    banner = {0.1, 36},
    time = {0.027, 13},
    head = {0.035, 18},
    row = {0.05, 26},
    btn = {0.04, 28},
    line = {0.04, 20},
    base = {},
}

for k2, v in pairs({
    completed,
    failed,
    completed_bg,
    failed_bg,
    time,
    header,
    results,
    header2,
    rewards,
    header3,
    modifiers,
    restart,
    defeat,
    vote,
    u70,
}) do
    base = u178.base
    v1 = {size = v.Size, pos = v.Position, mobile = v:GetAttribute("mobile")}
    base[v] = v1
end

local UIGridLayout = results:FindFirstChildOfClass("UIGridLayout")
u178.cell = UIGridLayout and UIGridLayout.CellSize

function tall(a1, a2) -- Line: 83
    return (math.max(a2 * a1[1], a1[2]))
end

function wide(a1) -- Line: 87; upvalues: u178 (val)
    local v1 = u178.base[a1]
    return v1.mobile or v1.size
end

function place(a1, a2, a3, a4, a5) -- Line: 93; upvalues: u178 (val)
    local v1 = u178.base[a1]
    local v2 = wide(a1)
    local v3 = a5 and UDim2.fromOffset(math.floor(a5), (math.floor(a3)))
        or UDim2.new(v2.X.Scale, v2.X.Offset, 0, (math.floor(a3)))
    a1.Size = v3
    a1.Position = UDim2.new(0.5, math.floor(a4 or 0), 0, (math.floor(a2 + a3 * 0.5)))

    if v1.mobile then
        a1:SetAttribute("mobile", v3)
    end
end

function unplace() -- Line: 106; upvalues: results (val), u178 (val)
    local mobile, mobile_2
    local UIGridLayout = results:FindFirstChildOfClass("UIGridLayout")

    for k2, v in pairs(u178.base) do
        mobile_2 = v.mobile and not (_G.PLATFORM ~= "mobile") and v.mobile or v.size
        k2.Size = mobile_2
        k2.Position = v.pos

        if v.mobile then
            mobile = v.mobile
            k2:SetAttribute("mobile", mobile)
        end
    end

    if UIGridLayout and u178.cell then
        UIGridLayout.CellSize = u178.cell
    end
end

function fitsummary()
    -- Line: 123
    -- upvalues: Parent (val), u178 (val), time (val), modifiers (val), results (val), list (val), restart (val)
    -- upvalues: defeat (val), vote (val), u70 (val), template (val), completed_bg (val), failed_bg (val)
    -- upvalues: completed (val), failed (val), header (val), header2 (val), rewards (val), header3 (val)
    local X = Parent.AbsoluteSize.X
    local Y = Parent.AbsoluteSize.Y

    if not (X <= 0) and not (Y <= 0) then
        local _place, _place_2, v1, v2

        if u178.compact <= Y then
            if u178.on then
                u178.on = false
                unplace()
            end

            return
        end

        u178.on = true
        local v3 = tall(u178.gap, Y)
        local v4 = tall(u178.banner, Y)
        local v5 = time.Visible and tall(u178.time, Y) or 0
        local v6 = tall(u178.head, Y)
        local v7 = tall(u178.row, Y)
        local v8 = tall(u178.btn, Y)
        local v9 = tall(u178.line, Y)
        local v10 = X * wide(modifiers).X.Scale
        local v11 = results:FindFirstChildOfClass("UIGridLayout")
        local Offset = v11 and v11.CellPadding.Y.Offset or 0
        local UIPadding = list:FindFirstChildOfClass("UIPadding")
        local v12 = UIPadding
            and UIPadding.PaddingTop.Offset + UIPadding.PaddingBottom.Offset
            or 0
        local v13 = {}

        for k2, v in pairs({restart, defeat, vote, u70}) do
            if v.Visible then
                table.insert(v13, v)
            end
        end

        local v14 = Y * u178.margin
        local v15 = Y - v14 * 2 - v4 - v5 - v6 * 3 - u178.tight * 3 - v7 - v8
            - v3 * 4
        local v16 = math.clamp(v15 - (u178.lines * v9 + (u178.lines - 1) * Offset), 0, v10 * template.Size.X.Scale / u178.card + v12)
        v12 = (v10 - math.max(#v13 - 1, 0) * v3) / math.max(#v13, 1)
        local v17 = math.max(v15 - v16, v9)

        for k3, i in pairs({completed_bg, failed_bg}) do
            place(i, v14, v4)
        end

        for k4, j in pairs({completed, failed}) do
            _place_2 = place
            v1 = v14 + v4 * (1 - u178.title) * 0.5

            _place_2(j, v1, v4 * u178.title)
        end

        v14 = v14 + v4

        if v5 > 0 then
            place(time, v14, v5)

            v14 = v14 + v5
        end

        v14 = v14 + v3
        place(header, v14, v6)

        v14 = v14 + (v6 + u178.tight)
        place(results, v14, v17)

        v14 = v14 + (v17 + v3)
        place(header2, v14, v6)

        v14 = v14 + (v6 + u178.tight)
        place(rewards, v14, v7)

        v14 = v14 + (v7 + v3)
        place(header3, v14, v6)

        v14 = v14 + (v6 + u178.tight)
        place(modifiers, v14, v16)

        v14 = v14 + (v16 + v3)

        if v11 then
            v11.CellSize = UDim2.new(v11.CellSize.X.Scale, v11.CellSize.X.Offset, 0, (math.floor(v9)))
        end

        for k5, k6 in pairs(v13) do
            _place = place
            v2 = -v10 * 0.5 + (k5 - 1) * (v12 + v3) + v12 * 0.5

            _place(k6, v14, v8, v2, v12)
        end
    end
end

function show(a1)
    -- Line: 211
    -- upvalues: failed (val), failed_bg (val), failed_2 (val), u70 (val), completed_bg (val), completed (val)
    -- upvalues: complete (val), normal (val), restart (val), u159 (ref)
    local v1 = {failed, failed_bg, failed_2, u70}
    local v2 = {completed_bg, completed, complete, u70}

    if not a1 then
        local v3 = v1
        v1 = v2
        v2 = v3
    end

    normal.Enabled = false

    for k2, v in pairs(v1) do
        if v:IsA("GuiObject") then
            v.Visible = false
        elseif v:IsA("UIGradient") then
            v.Enabled = false
        end
    end

    for k3, i in pairs(v2) do
        if i:IsA("GuiObject") then
            i.Visible = true
        elseif i:IsA("UIGradient") then
            i.Enabled = true
        end
    end

    restart.Visible = not a1
    restart.text.Text = ("RESTART FROM WAVE %*"):format((math.clamp(workspace:GetAttribute("wave_abs"), 1, (workspace:GetAttribute("waves_total")) - 2)))
    u159 = true
end

function comma_value(a1) -- Line: 245
    local v1, v2
    local v3 = a1

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        k = v2
        v3 = v1
    until k == 0

    return v3
end

function upd() -- Line: 256; upvalues: Players (val), vote (val), defeat (val)
    local v1 = 0
    local v2 = 0

    for k2, v in pairs(Players:GetPlayers()) do
        if v:GetAttribute("vote_restart") then
            v1 = v1 + 1
        end
    end

    for k3, i in pairs(Players:GetPlayers()) do
        if i:GetAttribute("vote_defeat") then
            v2 = v2 + 1
        end
    end

    local v3 = #Players:GetPlayers()
    vote.text.Text = ("Vote to Restart [%* / %*]"):format(math.clamp(v1, 0, v3), v3)
    defeat.text.Text = ("Accept Defeat [%* / %*]"):format(math.clamp(v2, 0, v3), v3)
end

vote.MouseButton1Click:Connect(function() -- Line: 278; upvalues: u164 (val)
    u164:InvokeServer()
    upd()
end)

defeat.MouseButton1Click:Connect(function() -- Line: 284; upvalues: u169 (val)
    u169:InvokeServer()
    upd()
end)

restart.MouseButton1Click:Connect(function() -- Line: 290; upvalues: restart_v2 (val)
    restart_v2:InvokeServer()
    upd()
end)

local u327 = false
u70.MouseButton1Click:Connect(function()
    -- Line: 298
    -- upvalues: u327 (ref), ReplicatedStorage (val), u70 (val), TeleportService (val), u177 (ref)
    if u327 then
        return
    end

    u327 = true
    local u2 = false

    ;(ReplicatedStorage:WaitForChild("RTB")).OnClientEvent:Once(function() -- Line: 306; upvalues: u2 (ref)
        u2 = true
    end)

    ReplicatedStorage.RTB:FireServer()

    local text = u70:FindFirstChild("text")

    if text then
        text.Text = "SAVING..."
    end

    local v1 = tick() + 15

    repeat
        task.wait(0.1)
    until u2 or v1 < tick()

    TeleportService:Teleport(u177)
end)

function Format(a1) -- Line: 326
    return string.format("%01i", a1)
end

function convertToHMS(a1) -- Line: 330
    local v1 = (a1 - a1 % 60) / 60
    local v2 = a1 - v1 * 60
    local v3 = (v1 - v1 % 60) / 60
    v1 = v1 - v3 * 60
    local v4 = Format(v3)

    return (("%* %*m %*s"):format(v4 and tonumber(v4) and 0 < (tonumber(v4)) and ("%*h"):format(v4) or "", Format(v1), (Format(v2))))
end

game.ReplicatedStorage.SummaryRE.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 342
    -- upvalues: Parent (val), header2 (val), ReplicatedStorage (val), time (val), u143 (val), u148 (val), results (val)
    -- upvalues: materials (val), u158 (ref), Players (val), material_imgs (val), material_colors (val)
    -- upvalues: challenge_crate_rewards (val), u157 (val), list (val), template (val), modifier_data (val)
    -- upvalues: modifiers (val), challenge_modifier_req (val), cl (val), vote (val), defeat (val)
    local cl_3, v1, v2, v3, v4, v5
    local materials_2 = a5.materials
    Parent.Visible = true
    local v6 = false

    if not a4 or a4 == "Draw" then
        show()
    else
        show(true)

        v6 = true
    end

    local v7 = if not v6 then
        "<font color=\"rgb(203, 203, 203)\">REWARDS</font>"
    else
        "<font color=\"rgb(62, 148, 86)\">REWARDS</font>"
    header2.t.Text = v7

    if not a5 or not a5.maincurr then
        a5 = a5 or {}
        a5.maincurr = 0
        a5.xp = 0
    end

    local success, err = pcall(function() -- Line: 365; upvalues: ReplicatedStorage (upval)
        return ReplicatedStorage:WaitForChild("get_modifier_totals"):InvokeServer()
    end)

    if not success or typeof(err) ~= "table" then
        err = {0, 0}
    end

    if not v6 then
        err = {0, 0}
        time.Text = ("<font color=\"rgb(255, 69, 69)\">%*</font>"):format((convertToHMS(a7)))
        time.Visible = true
    elseif a7 then
        local v8 = if not a8 then "" else " | <font color=\"rgb(255, 85, 181)\">NEW PERSONAL BEST!</font>"
        time.Text = ("COMPLETED IN: %*%*"):format(convertToHMS(a7), v8)
        time.Visible = true
    end

    u143.Text = ("%*"):format((comma_value((math.floor(a5.maincurr + a6[1] + (err[1] or 0))))))
    u148.Text = ("%*"):format((comma_value((math.floor(a5.xp + a6[2] + (err[2] or 0))))))

    for k2, v in pairs(results:GetChildren()) do
        if v:IsA("Frame") and v.Name ~= "template" then
            v:Destroy()
        end
    end

    for k3, i in pairs(materials:GetChildren()) do
        if i:IsA("Frame") and i.Name ~= "template" then
            i:Destroy()
        end
    end

    for k4, j in pairs(u158) do
        j:Disconnect()
    end

    u158 = {}
    results.template.Visible = false
    materials.template.Visible = false
    local _pairs = pairs

    for k5, k6 in _pairs(
        a1 or {}
    ) do
        if k5 == "Team1" then
            table.sort(
                k6,
                function(a1, a2) -- Line: 409
                    return a2.kills < a1.kills
                end
            )

            v7 = 0

            for k7, n2 in pairs(k6) do
                if not n2.name:find("BOT__") then
                    v7 = v7 + 1
                    local u659 = results.template:Clone()
                    u659.Name = n2.name
                    u659.n.Text = ("%*"):format(n2.name)
                    u659.k.Text = ("%*"):format(n2.kills)
                    u659.a.Text = ("%*"):format(n2.assists)
                    u659.d.Text = ("%*"):format(n2.deaths)
                    u659.r.Text = ("%*"):format(n2.respawns)
                    u659.LayoutOrder = v7
                    local u695 = Players:FindFirstChild(n2.name)

                    if u695 then
                        u659.img.Image = "https://www.roblox.com/headshot-thumbnail/image?userId="
                            .. (tostring(u695.UserId)) .. "&width=420&height=420&format=png"
                        v5 = (u695:GetAttributeChangedSignal("vote_restart")):Connect(function()
                            -- Line: 436
                            -- upvalues: u659 (val), u695 (val)
                            u659.restart.Visible = u695:GetAttribute("vote_restart")
                            upd()
                        end)

                        table.insert(u158, v5)

                        v5 = (u695:GetAttributeChangedSignal("vote_defeat")):Connect(function()
                            -- Line: 443
                            -- upvalues: u659 (val), u695 (val)
                            u659.defeat.Visible = u695:GetAttribute("vote_defeat")
                            upd()
                        end)
                        table.insert(u158, v5)
                    end

                    u659.Parent = results
                    u659.Visible = true
                end
            end
        end
    end

    local _pairs_2 = pairs
    local v9 = materials_2 or {}

    for k8, m in _pairs_2(v9) do
        if material_imgs[k8] then
            v1 = materials.template:Clone()
            v1.Name = k8
            v1.img.Image = material_imgs[k8]
            v1.amt.TextColor3 = material_colors[k8]
            v5 = if v6 then "" else "</s>"
            v1.amt.Text = ("%*%*%*"):format(if v6 then "" else "<s>", comma_value(m), v5)
            v1.Parent = materials
            v1.Visible = true
        end
    end

    local crates = a5.crates

    if crates and crates.amount then
        v9 = materials.template:Clone()
        v9.Name = ("Crates%*"):format(crates.type and ("_%*"):format(crates.type) or "")
        local v10 = challenge_crate_rewards.make_icon(crates.type, v9.img)

        if v10 then
            v9.img.Visible = false
            v10.Parent = v9
        end

        local v11 = if v6 then "" else "</s>"
        v9.amt.Text = ("%*%*%*"):format(if v6 then "" else "<s>", comma_value(crates.amount), v11)
        v9.Parent = materials
        v9.Visible = true
    end

    if not materials_2 then
        if not crates then
            u157.Visible = true
        elseif crates.amount then
            u157.Visible = false
        else
            u157.Visible = true
        end
    elseif next(materials_2) then
        u157.Visible = false
    elseif not crates then
        u157.Visible = true
    elseif crates.amount then
        u157.Visible = false
    else
        u157.Visible = true
    end

    for k9, i5 in pairs(list:GetChildren()) do
        if i5:IsA("GuiObject") and i5.Name ~= "template" then
            i5:Destroy()
        end
    end

    template.Visible = false
    local v12 = 0
    local v13 = workspace:FindFirstChild("modifiers")
    local _pairs_3 = pairs

    for k10, i6 in _pairs_3(
        v13 and v13:GetChildren() or {}
    ) do
        v2 = modifier_data[i6.Name]
        v12 = v12 + (v2 and v2.cl or 0)
        v3 = template:Clone()
        v3.Name = i6.Name
        v3.txt.Text = i6.Name
        v3.img.Image = v2 and v2.img or ""
        v3.cl.RichText = true
        cl_3 = v3.cl
        v4 = v2
            and v2.cl
                and ("<font color=\"rgb(%*)\">♦ %*</font>"):format(v2.cl_c or "255, 255, 255", (comma_value(v2.cl)))
            or ""
        cl_3.Text = v4
        v3.glow.Visible = v6
        v3.UIShadow.Enabled = v6
        v3.Parent = list
        v3.Visible = true
    end

    modifiers.Visible = true
    v6 = challenge_modifier_req[workspace:GetAttribute("challenge") or "Challenge1"]
    cl.Text = ("♦ %* / %*"):format(comma_value(v12), v6 and comma_value(v6.chal_req) or "?")
    v12 = 0
    v6 = 0

    for k11, i7 in pairs(Players:GetPlayers()) do
        if i7:GetAttribute("vote_restart") then
            v12 = v12 + 1
        end
    end

    for k12, i8 in pairs(Players:GetPlayers()) do
        if i8:GetAttribute("vote_defeat") then
            v6 = v6 + 1
        end
    end

    v13 = #Players:GetPlayers()
    vote.text.Text = ("Vote to Restart [%* / %*]"):format(math.clamp(v12, 0, v13), v13)
    defeat.text.Text = ("Accept Defeat [%* / %*]"):format(math.clamp(v6, 0, v13), v13)

    fitsummary()
end)

;(Parent:GetPropertyChangedSignal("AbsoluteSize")):Connect(fitsummary)

for k3, i in pairs({time, restart, defeat, vote, u70}) do
    (i:GetPropertyChangedSignal("Visible")):Connect(fitsummary)
end

results.template.Visible = false
materials.template.Visible = false
template.Visible = false

fitsummary()

while task.wait(0.1) do
    if workspace:GetAttribute("game_over") then
        Parent.Visible = true
    end
end