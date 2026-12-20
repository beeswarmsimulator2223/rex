-- Script path: game:GetService("StarterGui").GameGui.vkf.vkfh
-- Decompile time: 15.29 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent
local main = Parent:WaitForChild("main")
local topbar = main:WaitForChild("topbar")
local contents = main:WaitForChild("contents")
local v1 = topbar:WaitForChild("right")
local v2 = v1:WaitForChild("close")
local search = v1:WaitForChild("search")
v1 = contents:WaitForChild("players")
local list = v1:WaitForChild("list")
local template = list:WaitForChild("template")
local noplrs = v1:WaitForChild("noplrs")
v1 = contents:WaitForChild("reason")
local u65 = v1:WaitForChild("selected")
local reason = v1:WaitForChild("reason")
local reasons = reason:WaitForChild("reasons")
local template_2 = reasons:WaitForChild("template")
local detail = v1:WaitForChild("detail")
local send = v1:WaitForChild("send")
local u90 = ReplicatedStorage:WaitForChild("THEME")
local u91 = {"Exploiting", "Griefing", "Farming", "Spamming", "Chats", "Other"}
local u98 = nil
local u99 = nil
local u100 = {}
local u101 = {}
local u102 = {}
local BackgroundColor3 = template.BackgroundColor3
local reasons_2 = send:FindFirstChild("reasons")

if reasons_2 then
    reasons_2.Visible = false
end

function disconnect(a1) -- Line: 53
    for k, v in pairs(a1) do
        v:Disconnect()

        a1[k] = nil
    end
end

function clear(a1) -- Line: 60
    for k, v in pairs(a1:GetChildren()) do
        if v:GetAttribute("vk_clone") then
            v:Destroy()
        end
    end
end

function eligible() -- Line: 68; upvalues: Players (val), LocalPlayer (val)
    local v1 = {}

    for k, v in pairs(Players:GetPlayers()) do
        if v ~= LocalPlayer and not v:GetAttribute("zonky") then
            table.insert(v1, v)
        end
    end

    return v1
end

function fuzzy(a1, a2) -- Line: 80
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

function score(a1, a2) -- Line: 113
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

function fill(a1, a2) -- Line: 124
    local img = a1:FindFirstChild("img")
    local name = a1:FindFirstChild("name")
    local displayname = a1:FindFirstChild("displayname")

    if img then
        img.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=420&h=420"):format(a2.UserId)
    end

    if name then
        name.Text = a2.Name
    end

    if displayname then
        displayname.Text = ("@%*"):format(a2.DisplayName)
    end
end

function highlight() -- Line: 137; upvalues: u100 (val), u98 (ref), u90 (val), BackgroundColor3 (val)
    local Value

    for k, v in pairs(u100) do
        Value = not (k ~= u98) and u90.Value or BackgroundColor3
        v.BackgroundColor3 = Value
    end
end

function refreshreason()
    -- Line: 143
    -- upvalues: u98 (ref), u65 (val), detail (val), reason (val), reasons (val), u99 (ref)
    local v1
    u65.Visible = u98 ~= nil
    detail.Visible = v1
    reason.Visible = v1

    if not v1 then
        reasons.Visible = false
    end

    reason.Text = u99 or "..."
end

function setselected(a1) -- Line: 157; upvalues: u98 (ref), u65 (val), u99 (ref), reasons (val)
    u98 = a1

    if not a1 then
        u99 = nil
        reasons.Visible = false
    else
        fill(u65, a1)
    end

    highlight()
    refreshreason()
end

function rebuild()
    -- Line: 171
    -- upvalues: u101 (val), list (val), u100 (val), search (val), template (val), u98 (ref), noplrs (val)
    local v1
    disconnect(u101)
    clear(list)
    table.clear(u100)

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
        function(a1, a2) -- Line: 187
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
        u100[p] = v1

        table.insert(
            u101,
            (v1.MouseButton1Click:Connect(function() -- Line: 207; upvalues: u98 (upval), p (val)
                setselected(p)
            end))
        )
    end

    noplrs.Visible = #v3 == 0

    if u98 and not u100[u98] then
        setselected(nil)
        return
    end

    highlight()
end

function buildreasons() -- Line: 221; upvalues: u102 (val), reasons (val), u91 (val), template_2 (val), u99 (ref)
    local v1
    disconnect(u102)
    clear(reasons)

    for k, v in pairs(u91) do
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
            u102,
            (v1.MouseButton1Click:Connect(function() -- Line: 237; upvalues: u99 (upval), v (val), reasons (upval)
                u99 = v
                reasons.Visible = false

                refreshreason()
            end))
        )
    end
end

function reset() -- Line: 246; upvalues: search (val)
    search.Text = ""
    setselected(nil)
    rebuild()
end

v2.MouseButton1Click:Connect(function() -- Line: 252; upvalues: Parent (val)
    Parent.Visible = false
end)

reason.MouseButton1Click:Connect(function() -- Line: 256; upvalues: u98 (ref), reasons (val)
    if not u98 then
        return
    end

    reasons.Visible = not reasons.Visible
end)

send.MouseButton1Click:Connect(function()
    -- Line: 262
    -- upvalues: u98 (ref), u99 (ref), Players (val), ReplicatedStorage (val), Parent (val)
    if u98 and u99 then
        if typeof(u98) == "Instance" and u98:IsDescendantOf(Players) then
            ReplicatedStorage.startvote:FireServer(u98, u99)

            Parent.Visible = false
        end
    end
end)

;(search:GetPropertyChangedSignal("Text")):Connect(rebuild)

;(Parent:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 273; upvalues: Parent (val)
    if Parent.Visible then
        rebuild()
        return
    end

    reset()
end)

Players.PlayerRemoving:Connect(function(a1) -- Line: 281; upvalues: u98 (ref), u100 (val)
    if u98 == a1 then
        setselected(nil)
    end

    u100[a1] = nil
    task.defer(rebuild)
end)

Players.PlayerAdded:Connect(function(a1) -- Line: 291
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