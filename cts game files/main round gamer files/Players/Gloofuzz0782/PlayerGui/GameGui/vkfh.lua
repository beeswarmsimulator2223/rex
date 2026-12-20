-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.vkf.vkfh
-- Decompile time: 24.60 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent
local main = Parent:WaitForChild("main")
local topbar = main:WaitForChild("topbar")
local contents = main:WaitForChild("contents")
local right = topbar:WaitForChild("right")
local v1 = right:WaitForChild("close")
local search = right:WaitForChild("search")
local u42 = contents:WaitForChild("players")
local list = u42:WaitForChild("list")
local template = list:WaitForChild("template")
local noplrs = u42:WaitForChild("noplrs")
local reason = contents:WaitForChild("reason")
local u63 = reason:WaitForChild("selected")
local reason_2 = reason:WaitForChild("reason")
local reasons = reason_2:WaitForChild("reasons")
local template_2 = reasons:WaitForChild("template")
local detail = reason:WaitForChild("detail")
local send = reason:WaitForChild("send")
local THEME = ReplicatedStorage:WaitForChild("THEME")
local Parent_2 = Parent.Parent
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local UIGridLayout = list:WaitForChild("UIGridLayout")
local UIPadding = search:WaitForChild("UIPadding")
local UIPadding_2 = u63:WaitForChild("UIPadding")
local UIPadding_3 = template_2:WaitForChild("UIPadding")
local u113 = Color3.fromRGB(10, 10, 10)
local u114 = {{"gameplay", "top"}}
local u118 = {{"QConsole", "Contents"}}
local u122 = {"Exploiting", "Griefing", "Farming", "Spamming", "Chats", "Other"}
local u129 = nil
local u130 = nil
local u131 = {}
local u132 = {}
local u133 = {}
local BackgroundColor3 = template.BackgroundColor3
local u135 = nil
local u136 = 0
local u137 = {
    msize = main.Size,
    players = u42.Size,
    rpos = reason.Position,
    rsize = reason.Size,
    cell = UIGridLayout.CellSize,
    noplrs = noplrs.Size,
    spad = UIPadding.PaddingTop,
    selpad = UIPadding_2.PaddingTop,
    dn = template.displayname.Size,
    seldn = u63.displayname.Size,
    drop = reasons.Size,
    droppos = reasons.Position,
    droprow = template_2.Size,
    droppad = UIPadding_3.PaddingTop,
}
local reasons_2 = send:FindFirstChild("reasons")

if reasons_2 then
    reasons_2.Visible = false
end

function disconnect(a1) -- Line: 94
    for k, v in pairs(a1) do
        v:Disconnect()

        a1[k] = nil
    end
end

function clear(a1) -- Line: 101
    for k, v in pairs(a1:GetChildren()) do
        if v:GetAttribute("vk_clone") then
            v:Destroy()
        end
    end
end

function eligible() -- Line: 109; upvalues: Players (val), LocalPlayer (val)
    local v1 = {}

    for k, v in pairs(Players:GetPlayers()) do
        if v ~= LocalPlayer and not v:GetAttribute("zonky") then
            table.insert(v1, v)
        end
    end

    return v1
end

function fuzzy(a1, a2) -- Line: 121
    if a1 == "" then
        return 0
    end

    if a2 and a2 ~= "" then
        local v1 = a1:lower()
        local v2 = a2:lower()
        local v3 = v2:find(v1, 1, true)

        if v3 then
            return 10000 - v3 * 10 - (#v2 - #v1)
        end

        local v4 = 1
        local v5 = 0
        local v6 = 0
        local v7 = #v2

        for i = 1, v7 do
            if #v1 < v4 then
                break
            end

            if (v2:sub(i, i)) ~= v1:sub(v4, v4) then
                v6 = 0
            else
                v6 = v6 + 1
                v5 = v5 + (v6 * 6 + 12)

                if i == 1 then
                    v5 = v5 + 25
                end

                v4 = v4 + 1
            end
        end

        if v4 <= #v1 then
            return nil
        end

        return v5 - (#v2 - #v1)
    end

    return nil
end

function score(a1, a2) -- Line: 154
    if a2 == "" then
        return 0
    end

    local v1 = fuzzy(a2, a1.Name)
    local v2 = fuzzy(a2, a1.DisplayName)

    if not v1 and not v2 then
        return nil
    end

    return (math.max(v1 or (-1 / 0), v2 or (-1 / 0)))
end

function fill(a1, a2) -- Line: 165
    local img = a1:FindFirstChild("img")
    local name = a1:FindFirstChild("name")
    local displayname = a1:FindFirstChild("displayname")

    if img then
        img.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=420&h=420"):format(a2.UserId)
    end

    if name then
        name.Text = a2.DisplayName
    end

    if displayname then
        displayname.Text = ("@%*"):format(a2.Name)
    end
end

function bright(a1) -- Line: 178
    local function lin(a1) -- Line: 179
        return a1 <= 0.04045 and a1 / 12.92 or ((a1 + 0.055) / 1.055) ^ 2.4
    end

    local R = a1.R
    local v1 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
    local v2 = 0.2126 * v1
    local G = a1.G
    local v3 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
    local v4 = v2 + 0.7152 * v3
    local B = a1.B
    v1 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

    return 0.18 < v4 + 0.0722 * v1
end

function paint(a1, a2) -- Line: 186; upvalues: THEME (val), BackgroundColor3 (val), template (val), u113 (val)
    local v1, v2
    local Value = THEME.Value
    local v3 = a2 and bright(Value)
    a1.BackgroundColor3 = a2 and Value or BackgroundColor3

    for k, v in pairs({"name", "displayname"}) do
        v2 = a1:FindFirstChild(v)
        v1 = template:FindFirstChild(v)

        if v2 and v1 then
            v2.TextColor3 = v3 and u113 or v1.TextColor3
        end
    end
end

function highlight() -- Line: 201; upvalues: u131 (val), u129 (ref)
    local _paint, v1

    for k, v in pairs(u131) do
        _paint = paint
        v1 = k == u129

        _paint(v, v1)
    end
end

function refreshreason()
    -- Line: 207
    -- upvalues: u129 (ref), u63 (val), detail (val), reason_2 (val), reasons (val), u130 (ref)
    local v1
    u63.Visible = u129 ~= nil
    detail.Visible = v1
    reason_2.Visible = v1

    if not v1 then
        reasons.Visible = false
    end

    reason_2.Text = u130 or "..."
end

function setselected(a1) -- Line: 221; upvalues: u129 (ref), u63 (val), u130 (ref), reasons (val)
    u129 = a1

    if not a1 then
        u130 = nil
        reasons.Visible = false
    else
        fill(u63, a1)
    end

    highlight()
    refreshreason()
end

function rebuild()
    -- Line: 235
    -- upvalues: u132 (val), list (val), u131 (val), search (val), template (val), u129 (ref), noplrs (val)
    local v1
    disconnect(u132)
    clear(list)
    table.clear(u131)

    local v2 = search.Text or ""
    local v3 = {}

    for k, v in pairs(eligible()) do
        v1 = score(v, v2)

        if v1 then
            table.insert(
                v3,
                {p = v, s = v1}
            )
        end
    end

    table.sort(
        v3,
        function(a1, a2) -- Line: 251
            if a1.s ~= a2.s then
                return a2.s < a1.s
            end

            return (a1.p.Name:lower()) < a2.p.Name:lower()
        end
    )

    for k2, i in pairs(v3) do
        local p = i.p
        v1 = template:Clone()

        v1:SetAttribute("vk_clone", true)

        v1.Name = p.Name
        fill(v1, p)

        v1.Visible = true
        v1.Parent = list
        u131[p] = v1

        table.insert(
            u132,
            (v1.MouseButton1Click:Connect(function() -- Line: 271; upvalues: u129 (upval), p (val)
                setselected(p)
            end))
        )
    end

    noplrs.Visible = #v3 == 0

    if u129 and not u131[u129] then
        setselected(nil)
        return
    end

    highlight()
end

function buildreasons() -- Line: 285; upvalues: u133 (val), reasons (val), u122 (val), template_2 (val), u130 (ref)
    local v1
    disconnect(u133)
    clear(reasons)

    for k, v in pairs(u122) do
        v1 = template_2:Clone()
        v1:SetAttribute("vk_clone", true)

        v1.Name = tostring(k)
        v1.AnchorPoint = Vector2.new(0, 0)
        v1.Position = UDim2.new()
        v1.LayoutOrder = k
        v1.Text = v
        v1.Visible = true
        v1.Parent = reasons

        table.insert(
            u133,
            (v1.MouseButton1Click:Connect(function() -- Line: 301; upvalues: u130 (upval), v (val), reasons (upval)
                u130 = v
                reasons.Visible = false

                refreshreason()
            end))
        )
    end
end

function reset() -- Line: 310; upvalues: search (val)
    search.Text = ""
    setselected(nil)
    rebuild()
end

function shown(a1) -- Line: 316
    local Parent

    while a1 do
        if a1:IsA("LayerCollector") then
            return a1.Enabled
        end

        if a1:IsA("GuiObject") and not a1.Visible then
            return false
        end

        Parent = a1.Parent
    end

    return false
end

function draws(a1) -- Line: 330
    if not a1:IsA("TextLabel") and not a1:IsA("TextButton") then
        if not a1:IsA("ImageLabel") and not a1:IsA("ImageButton") then
            return a1.BackgroundTransparency < 1
        end

        if a1.Image ~= "" and a1.ImageTransparency < 1 then
            return true
        end

        return a1.BackgroundTransparency < 1
    end

    if a1.Text ~= "" and a1.TextTransparency < 1 then
        return true
    end

    if not a1:IsA("ImageLabel") and not a1:IsA("ImageButton") then
        return a1.BackgroundTransparency < 1
    end

    if a1.Image ~= "" and a1.ImageTransparency < 1 then
        return true
    end

    return a1.BackgroundTransparency < 1
end

function find(a1) -- Line: 340; upvalues: PlayerGui (val)
    local v1 = PlayerGui

    for i, v in ipairs(a1) do
        v1 = v1 and v1:FindFirstChild(v)
    end

    return v1 and v1:IsA("GuiObject") and shown(v1) and v1
end

function ceiling(a1, a2) -- Line: 350; upvalues: u114 (val)
    local AbsolutePosition, AbsoluteSize, v1
    local v2 = 0
    local v3, v4 = a1, a2

    for k, v in pairs(u114) do
        v1 = find(v)

        if v1 then
            for k2, i in pairs(v1:GetDescendants()) do
                if i:IsA("GuiObject") then
                    AbsolutePosition = i.AbsolutePosition
                    AbsoluteSize = i.AbsoluteSize

                    if 0 < AbsoluteSize.X
                        and 0 < AbsoluteSize.Y
                        and AbsolutePosition.X < v4
                        and v3 < AbsolutePosition.X + AbsoluteSize.X
                        and draws(i)
                        and shown(i) then
                        v2 = math.max(v2, AbsolutePosition.Y + AbsoluteSize.Y)
                    end
                end
            end
        end
    end

    return v2
end

function floor(a1, a2) -- Line: 372; upvalues: Parent_2 (val), u118 (val)
    local AbsolutePosition, AbsoluteSize, v1
    local v2 = Parent_2.AbsolutePosition.Y + Parent_2.AbsoluteSize.Y
    local v3 = Parent_2.AbsolutePosition.Y + Parent_2.AbsoluteSize.Y / 2

    for k, v in pairs(u118) do
        v1 = find(v)

        if v1 then
            AbsolutePosition = v1.AbsolutePosition
            AbsoluteSize = v1.AbsoluteSize

            if v3 < AbsolutePosition.Y
                and AbsolutePosition.X < a2
                and a1 < AbsolutePosition.X + AbsoluteSize.X then
                v2 = math.min(v2, AbsolutePosition.Y)
            end
        end
    end

    return v2
end

function drop() -- Line: 391; upvalues: reason_2 (val), reasons (val), u137 (val)
    local v1
    local X = reason_2.AbsolutePosition.X
    local v2 = reason_2.AbsolutePosition.Y + reason_2.AbsoluteSize.Y + 5
        + reasons.AbsoluteSize.Y
    reasons.AnchorPoint = Vector2.new(0.5, if not (floor(X, X + reasons.AbsoluteSize.X) - 8 < v2) then 0 else 1)
    local droppos = v1 and UDim2.new(0.5, 0, 0, -15) or u137.droppos
    reasons.Position = droppos
end

function fit()
    -- Line: 400
    -- upvalues: Parent_2 (val), Parent (val), u137 (val), main (val), u135 (ref), u42 (val), reason (val)
    -- upvalues: UIGridLayout (val), noplrs (val), UIPadding (val), UIPadding_2 (val), template (val), u63 (val)
    -- upvalues: reasons (val), template_2 (val), UIPadding_3 (val)
    local AbsoluteSize = Parent_2.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local v1 = AbsoluteSize.Y < 540
        local AbsolutePosition = Parent.AbsolutePosition
        local AbsoluteSize_2 = Parent.AbsoluteSize
        local v2 = math.min(640, AbsoluteSize.X - 16)
        local v3 = v1 and v2
            or math.max(AbsoluteSize_2.X * u137.msize.X.Scale, v2)
        v2 = AbsolutePosition.X + AbsoluteSize_2.X / 2
        local v4 = math.min(ceiling(v2 - v3 / 2, v2 + v3 / 2), Parent_2.AbsolutePosition.Y + AbsoluteSize.Y / 3)
            + 8
        local v5 = floor(v2 - v3 / 2, v2 + v3 / 2) - 8
        v2 = math.min(if not v1 then AbsoluteSize_2.Y * u137.msize.Y.Scale else (1 / 0), v5 - v4)
        local v6 = math.clamp(AbsolutePosition.Y + (AbsoluteSize_2.Y - v2) / 2, v4, (math.max(v4, v5 - v2)))
        main.Size = UDim2.fromOffset(v3, v2)
        main.Position = UDim2.fromOffset(AbsoluteSize_2.X / 2, v6 - AbsolutePosition.Y + v2 / 2)

        if v1 == u135 then
            return
        end

        u135 = v1
        local players = v1 and UDim2.new(1, 0, 1, -58) or u137.players
        u42.Size = players
        local rpos = v1 and UDim2.new(0, 0, 1, -53) or u137.rpos
        reason.Position = rpos
        local rsize = v1 and UDim2.new(1, 0, 0, 48) or u137.rsize
        reason.Size = rsize
        local cell = v1
            and UDim2.new(u137.cell.X.Scale, u137.cell.X.Offset, 0, 44)
            or u137.cell
        UIGridLayout.CellSize = cell
        local noplrs_2 = v1
            and UDim2.new(u137.noplrs.X.Scale, u137.noplrs.X.Offset, 0, 16)
            or u137.noplrs
        noplrs.Size = noplrs_2
        local spad = v1 and UDim.new(0, 8) or u137.spad
        UIPadding.PaddingTop = spad
        UIPadding.PaddingBottom = UIPadding.PaddingTop
        local selpad = v1 and UDim.new(0, 3) or u137.selpad
        UIPadding_2.PaddingTop = selpad
        UIPadding_2.PaddingBottom = UIPadding_2.PaddingTop
        local displayname = template.displayname
        local dn = v1
            and UDim2.new(u137.dn.X.Scale, u137.dn.X.Offset, u137.dn.Y.Scale, -2)
            or u137.dn
        displayname.Size = dn
        local displayname_2 = u63.displayname
        local seldn = v1
            and UDim2.new(u137.seldn.X.Scale, u137.seldn.X.Offset, u137.seldn.Y.Scale, -2)
            or u137.seldn
        displayname_2.Size = seldn
        local drop_2 = v1
            and UDim2.new(u137.drop.X.Scale, u137.drop.X.Offset, 0, 140)
            or u137.drop
        reasons.Size = drop_2
        local droprow = v1 and UDim2.new(1, 0, 0, 34) or u137.droprow
        template_2.Size = droprow
        local droppad = v1 and UDim.new(0, 8) or u137.droppad
        UIPadding_3.PaddingTop = droppad
        UIPadding_3.PaddingBottom = UIPadding_3.PaddingTop

        buildreasons()
        rebuild()
    end
end

v1.MouseButton1Click:Connect(function() -- Line: 442; upvalues: Parent (val)
    Parent.Visible = false
end)

reason_2.MouseButton1Click:Connect(function() -- Line: 446; upvalues: u129 (ref), reasons (val)
    if not u129 then
        return
    end

    if not reasons.Visible then
        drop()
    end

    reasons.Visible = not reasons.Visible
end)

send.MouseButton1Click:Connect(function()
    -- Line: 454
    -- upvalues: u129 (ref), u130 (ref), Players (val), ReplicatedStorage (val), Parent (val)
    if u129 and u130 then
        if typeof(u129) == "Instance" and u129:IsDescendantOf(Players) then
            ReplicatedStorage.startvote:FireServer(u129, u130)

            Parent.Visible = false
        end
    end
end)

;(search:GetPropertyChangedSignal("Text")):Connect(rebuild)

;(Parent:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 465; upvalues: Parent (val), u136 (ref)
    if not Parent.Visible then
        reset()
        return
    end

    fit()
    rebuild()

    u136 = u136 + 1
    local u8 = u136

    task.spawn(function() -- Line: 474; upvalues: Parent (upval), u136 (upval), u8 (val)
        while Parent.Visible do
            if u136 ~= u8 then
                break
            end

            task.wait(0.5)
            fit()
        end
    end)
end)

Players.PlayerRemoving:Connect(function(a1) -- Line: 485; upvalues: u129 (ref), u131 (val)
    if u129 == a1 then
        setselected(nil)
    end

    u131[a1] = nil
    task.defer(rebuild)
end)

Players.PlayerAdded:Connect(function(a1) -- Line: 495
    (a1:GetAttributeChangedSignal("zonky")):Connect(rebuild)
    rebuild()
end)

for k, v in pairs(Players:GetPlayers()) do
    (v:GetAttributeChangedSignal("zonky")):Connect(rebuild)
end

template.Visible = false
template_2.Visible = false
reasons.Active = true
reasons.ZIndex = 10
reasons.ScrollingDirection = Enum.ScrollingDirection.Y
reasons.Visible = false

buildreasons()
reset()
fit()
THEME.Changed:Connect(highlight)
;(Parent_2:GetPropertyChangedSignal("AbsoluteSize")):Connect(fit)