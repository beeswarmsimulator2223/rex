-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.spawn.crewteam
-- Decompile time: 16.92 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Parent = script.Parent
local team = (Parent:WaitForChild("side")):WaitForChild("team")
local finder = team:WaitForChild("info"):WaitForChild("finder")
local u37 = finder:WaitForChild("inv")
local team_2 = finder:WaitForChild("team")
local u46 = team_2:WaitForChild("noteam")
local list = team_2:WaitForChild("list")
local u55 = list:WaitForChild("template")
local right = team:WaitForChild("right")
local ready = right:WaitForChild("ready")
local txt = ready:WaitForChild("txt")
local leave = right:WaitForChild("leave")
local u76 = Parent:WaitForChild("invite")
local main = u76:WaitForChild("main")
local topbar = main:WaitForChild("topbar")
local close = (topbar:WaitForChild("right")):WaitForChild("close")
local search = (topbar:WaitForChild("right")):WaitForChild("search")
local v1 = (main:WaitForChild("contents")):WaitForChild("players")
local u114 = v1:WaitForChild("list")
local template = u114:WaitForChild("template")
local noplrs = v1:WaitForChild("noplrs")
local u127 = Parent:WaitForChild("prompt")
local v2 = u127:WaitForChild("main")
local title = (v2:WaitForChild("topbar")):WaitForChild("title")
local prompt = (v2:WaitForChild("contents")):WaitForChild("prompt")
local opts = v2:WaitForChild("opts")
v2 = opts:WaitForChild("no")
local yes = opts:WaitForChild("yes")
local u168 = require(ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (PlayerGui:WaitForChild("Notifications")):WaitForChild("Notifications")
local u182 = ReplicatedStorage:WaitForChild("CrewTeam", 60)
local Crews = ReplicatedStorage:WaitForChild("Crews", 60)
local u193 = Color3.fromRGB(255, 190, 70)
local u198 = Color3.fromRGB(255, 82, 47)
local u203 = Color3.fromRGB(120, 230, 150)
local u208 = Color3.fromRGB(38, 92, 60)
local BackgroundColor3 = ready.BackgroundColor3
local u214 = Color3.fromRGB(40, 40, 40)
local u215 = {}
local u216 = {}
local u217 = {}
local u218 = {}
local u219 = nil
local u220 = nil
local u221 = nil

local function say(a1, a2) -- Line: 60; upvalues: u168 (val), Notifications (val), u193 (val)
    u168.New(
        Notifications,
        a1,
        false,
        {TextColor3 = a2 or u193}
    )
end

local function enabled() -- Line: 64; upvalues: u182 (val), Crews (val)
    local v1 = false

    if workspace:GetAttribute("testcrew") == true then
        v1 = false

        if u182 ~= nil then
            v1 = Crews ~= nil
        end
    end

    return v1
end

local function mycrew() -- Line: 68; upvalues: Crews (val), LocalPlayer (val)
    if not Crews then
        return nil
    end

    for k, v in pairs(Crews:GetChildren()) do
        if (v:GetAttribute("leader")) ~= LocalPlayer.Name
            and (v:GetAttribute("member")) ~= LocalPlayer.Name then
            continue
        end

        return v
    end

    return nil
end

local function crewof(a1) -- Line: 80; upvalues: Crews (val)
    for k, v in pairs(Crews:GetChildren()) do
        if v:GetAttribute("leader") ~= a1 and v:GetAttribute("member") ~= a1 then
            continue
        end

        return v
    end

    return nil
end

local function showprompt(a1, a2, a3) -- Line: 90; upvalues: title (val), prompt (val), u219 (ref), u127 (val)
    title.Text = a1
    prompt.Text = a2
    u219 = a3
    u127.Visible = true
end

local function hideprompt() -- Line: 97; upvalues: u127 (val), u219 (ref)
    u127.Visible = false
    u219 = nil
end

local function clearrows() -- Line: 102; upvalues: u215 (ref)
    for k, v in pairs(u215) do
        v:Destroy()
    end

    u215 = {}
end

local function addrow(a1, a2, a3)
    -- Line: 110
    -- upvalues: Players (val), u55 (val), u214 (val), list (val), u182 (val), title (val), prompt (val), u219 (ref)
    -- upvalues: u127 (val), u215 (ref)
    local v1 = Players:FindFirstChild(a1)
    local u11 = u55:Clone()
    u11.Name = a1
    u11.plr.Image = ("rbxthumb://type=AvatarHeadShot&id=%s&w=420&h=420"):format(v1 and v1.UserId or 1)
    u11.name.Text = v1 and v1.DisplayName or a1
    local v2 = a3 or u214
    u11.name.BackgroundColor3 = v2
    u11.kick.Visible = a2
    u11.Visible = true
    u11.LayoutOrder = if not a2 then 1 else 2
    u11.Parent = list

    if a2 then
        u11.kick.MouseButton1Click:Connect(function()
            -- Line: 124
            -- upvalues: u11 (val), u182 (upval), title (upval), prompt (upval), u219 (upval), u127 (upval)
            local v1 = ("Kick %*?"):format(u11.name.Text)
            title.Text = "KICK"
            prompt.Text = v1

            function u219() -- Line: 125; upvalues: u182 (upval)
                u182:FireServer("kick")
            end

            u127.Visible = true
        end)
    end

    table.insert(u215, u11)
end

local function refresh()
    -- Line: 134
    -- upvalues: u182 (val), Crews (val), team (val), clearrows (val), mycrew (val), u46 (val), u37 (val), leave (val)
    -- upvalues: ready (val), LocalPlayer (val), u214 (val), Players (val), u55 (val), list (val), u215 (ref)
    -- upvalues: addrow (val), u208 (val), BackgroundColor3 (val), txt (val)
    local v1 = false

    if workspace:GetAttribute("testcrew") == true then
        v1 = false

        if u182 ~= nil then
            v1 = Crews ~= nil
        end
    end

    team.Visible = v1

    if not v1 then
        return
    end

    clearrows()

    v1 = mycrew()

    if not v1 then
        u46.Visible = true
        u37.Visible = true
        leave.Visible = false
        ready.Visible = false

        return
    end

    local Attribute = v1:GetAttribute("leader")
    local Attribute_2 = v1:GetAttribute("member")
    local v2 = Attribute == LocalPlayer.Name
    u46.Visible = false
    u37.Visible = false
    leave.Visible = true
    ready.Visible = true
    local v3 = v1:GetAttribute("memberReady") == true
    v1 = Players:FindFirstChild(Attribute)
    local v4 = u55:Clone()
    v4.Name = Attribute
    v4.plr.Image = ("rbxthumb://type=AvatarHeadShot&id=%s&w=420&h=420"):format(v1 and v1.UserId or 1)
    v4.name.Text = v1 and v1.DisplayName or Attribute
    v4.name.BackgroundColor3 = u214 or u214
    v4.kick.Visible = false
    v4.Visible = true
    v4.LayoutOrder = 1
    v4.Parent = list

    table.insert(u215, v4)

    if Attribute_2 and Attribute_2 ~= "" then
        addrow(Attribute_2, v2, v3 and u208 or BackgroundColor3)
    end

    if not v2 then
        txt.Text = if not v3 then "NOT READY" else "READY"
    else
        txt.Text = if not v3 then "MATE NOT READY" else "MATE READY"
    end

    ready.BackgroundColor3 = v3 and u208 or BackgroundColor3
    ready.Active = not v2
    ready.AutoButtonColor = not v2
end

local function clearinvites() -- Line: 195; upvalues: u217 (ref), u216 (ref)
    for k, v in pairs(u217) do
        v:Disconnect()
    end

    u217 = {}

    for k2, i in pairs(u216) do
        i:Destroy()
    end

    u216 = {}
end

local function fillinvites()
    -- Line: 209
    -- upvalues: clearinvites (val), search (val), Players (val), LocalPlayer (val), crewof (val), template (val)
    -- upvalues: u114 (val), u217 (ref), u182 (val), u76 (val), u216 (ref), noplrs (val)
    local v1
    clearinvites()

    local v2 = search.Text:lower()
    local v3 = 0

    for k, v in pairs(Players:GetPlayers()) do
        if v ~= LocalPlayer and v.Team == LocalPlayer.Team and not crewof(v.Name) then
            if v2 == ""
                or v.Name:lower():find(v2, 1, true)
                or v.DisplayName:lower():find(v2, 1, true) then
                v1 = template:Clone()
                v1.Name = v.Name
                v1.img.Image = ("rbxthumb://type=AvatarHeadShot&id=%s&w=420&h=420"):format(v.UserId)
                v1.name.Text = v.DisplayName
                v1.displayname.Text = ("@%*"):format(v.Name)
                v1.Visible = true
                v1.Parent = u114

                table.insert(
                    u217,
                    (v1.MouseButton1Click:Connect(function() -- Line: 231; upvalues: u182 (upval), v (val), u76 (upval)
                        u182:FireServer("invite", v)

                        u76.Visible = false
                    end))
                )

                table.insert(u216, v1)

                v3 = v3 + 1
            end
        end
    end

    noplrs.Visible = v3 == 0
end

local __G = _G

function __G.crewCanDeploy()
    -- Line: 251
    -- upvalues: u182 (val), Crews (val), mycrew (val), u168 (val), Notifications (val), u193 (val), LocalPlayer (val)
    local v1 = false

    if workspace:GetAttribute("testcrew") == true then
        v1 = false

        if u182 ~= nil then
            v1 = Crews ~= nil
        end
    end

    if not v1 then
        return true
    end

    v1 = mycrew()

    if not v1 then
        u168.New(
            Notifications,
            "Crew mode is on: team up with another player to deploy",
            false,
            {TextColor3 = u193}
        )
        return false
    end

    if (v1:GetAttribute("leader")) ~= LocalPlayer.Name then
        u168.New(
            Notifications,
            "Only the team leader can deploy the tank",
            false,
            {TextColor3 = u193}
        )
        return false
    end

    if v1:GetAttribute("memberReady") == true then
        return true
    end

    u168.New(
        Notifications,
        "Your teammate is not ready yet",
        false,
        {TextColor3 = u193}
    )

    return false
end

u37.MouseButton1Click:Connect(function()
    -- Line: 243
    -- upvalues: u182 (val), Crews (val), mycrew (val), search (val), fillinvites (val), u76 (val)
    local v1 = false

    if workspace:GetAttribute("testcrew") == true then
        v1 = false

        if u182 ~= nil then
            v1 = Crews ~= nil
        end
    end

    if v1 and not mycrew() then
        search.Text = ""
        fillinvites()

        u76.Visible = true
    end
end)

close.MouseButton1Click:Connect(function() -- Line: 276; upvalues: u76 (val)
    u76.Visible = false
end)

;(search:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 280; upvalues: u76 (val), fillinvites (val)
    if u76.Visible then
        fillinvites()
    end
end)

leave.MouseButton1Click:Connect(function()
    -- Line: 286
    -- upvalues: mycrew (val), u182 (val), title (val), prompt (val), u219 (ref), u127 (val)
    if not mycrew() then
        return
    end

    title.Text = "LEAVE"
    prompt.Text = "Leave the team?"

    function u219() -- Line: 289; upvalues: u182 (upval)
        u182:FireServer("leave")
    end

    u127.Visible = true
end)

ready.MouseButton1Click:Connect(function() -- Line: 294; upvalues: mycrew (val), LocalPlayer (val), u182 (val)
    local v1 = mycrew()

    if v1 and (v1:GetAttribute("member")) == LocalPlayer.Name then
        u182:FireServer("ready", v1:GetAttribute("memberReady") ~= true)
    end
end)

yes.MouseButton1Click:Connect(function() -- Line: 302; upvalues: u219 (ref), u127 (val)
    local v1 = u219
    u127.Visible = false
    u219 = nil

    if v1 then
        v1()
    end
end)

v2.MouseButton1Click:Connect(function() -- Line: 310; upvalues: u220 (ref), u127 (val), u219 (ref)
    local v1 = u220
    u127.Visible = false
    u219 = nil
    u220 = nil

    if v1 then
        v1()
    end
end)

if u182 then
    u182.OnClientEvent:Connect(function(a1, a2)
        -- Line: 320
        -- upvalues: u221 (ref), u220 (ref), u182 (val), title (val), prompt (val), u219 (ref), u127 (val), u203 (val)
        -- upvalues: u168 (val), Notifications (val), u193 (val), u198 (val)
        if a1 == "invite" then
            if typeof(a2) ~= "Instance" then
                return
            end

            u221 = a2

            function u220() -- Line: 325; upvalues: u182 (upval)
                u182:FireServer("decline")
            end

            local v1 = ("Team up with %*?"):format(a2.DisplayName)
            title.Text = "INVITE"
            prompt.Text = v1

            function u219() -- Line: 329; upvalues: u182 (upval)
                u182:FireServer("accept")
            end

            u127.Visible = true

            return
        end

        if a1 == "sent" then
            u168.New(
                Notifications,
                ("Invite sent to %*"):format(a2 and a2.DisplayName or "?"),
                false,
                {TextColor3 = u203 or u193}
            )
            return
        end

        if a1 == "declined" then
            u168.New(
                Notifications,
                ("%* declined your invite"):format(a2 and a2.DisplayName or "They"),
                false,
                {TextColor3 = u193}
            )
            return
        end

        if a1 == "expired" then
            if u127.Visible and u221 == a2 then
                u127.Visible = false
                u219 = nil
                u220 = nil
            end

            u168.New(
                Notifications,
                "Team invite expired",
                false,
                {TextColor3 = u193}
            )

            return
        end

        if a1 == "formed" then
            u168.New(
                Notifications,
                "Team formed! The leader deploys once you are ready",
                false,
                {TextColor3 = u203 or u193}
            )
            return
        end

        if a1 ~= "dissolved" then
            if a1 == "deny" then
                u168.New(
                    Notifications,
                    tostring(a2),
                    false,
                    {TextColor3 = u198 or u193}
                )
            end

            return
        end

        local v2 = {TextColor3 = u198 or u193}
        u168.New(Notifications, if a2 ~= "kicked" then if a2 ~= "left" then if a2 ~= "playerleft" then if a2 ~= "teamchange" then "Team disbanded" else "Team disbanded: sides changed" else "Your teammate left the game" else "Team disbanded" else "You were removed from the team", false, v2)

        u127.Visible = false
        u219 = nil
    end)
end

if Crews then
    Crews.ChildAdded:Connect(function(a1) -- Line: 181; upvalues: u218 (val), refresh (val)
        u218[a1] = (a1.AttributeChanged:Connect(refresh))
        refresh()
    end)

    Crews.ChildRemoved:Connect(function(a1) -- Line: 186; upvalues: u218 (val), refresh (val)
        if u218[a1] then
            u218[a1]:Disconnect()

            u218[a1] = nil
        end

        refresh()
    end)

    for k, v in pairs(Crews:GetChildren()) do
        u218[v] = (v.AttributeChanged:Connect(refresh))
        refresh()
    end
end

Players.PlayerAdded:Connect(function() -- Line: 369; upvalues: u76 (val), fillinvites (val)
    if u76.Visible then
        fillinvites()
    end
end)

Players.PlayerRemoving:Connect(function() -- Line: 373; upvalues: u76 (val), fillinvites (val)
    if u76.Visible then
        fillinvites()
    end
end)

;(LocalPlayer:GetPropertyChangedSignal("Team")):Connect(function()
    -- Line: 377
    -- upvalues: u76 (val), fillinvites (val), refresh (val)
    if u76.Visible then
        fillinvites()
    end

    refresh()
end)

;(workspace:GetAttributeChangedSignal("testcrew")):Connect(refresh)

u76.Visible = false
u127.Visible = false

refresh()