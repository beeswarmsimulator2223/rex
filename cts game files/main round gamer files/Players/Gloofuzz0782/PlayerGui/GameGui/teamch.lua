-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.teamcf.teamch
-- Decompile time: 9.64 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Teams = game:GetService("Teams")
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent
local contents = Parent:WaitForChild("contents")
local msg = contents:WaitForChild("msg")
local confirm = contents:WaitForChild("confirm")
local cancel = contents:WaitForChild("cancel")
local v1 = (Parent:WaitForChild("topbar")):WaitForChild("close")
local Intermission = ReplicatedStorage:WaitForChild("Intermission")
local PreMatchTimer = ReplicatedStorage:WaitForChild("PreMatchTimer")
local u65 = Color3.fromRGB(0, 128, 240)
local u70 = Color3.fromRGB(240, 70, 70)
local u75 = Color3.fromRGB(170, 174, 186)
local u76 = {state = "ok", cooldown = 60, noreward = 300}
local BackgroundColor3 = confirm.BackgroundColor3
local u78 = nil
local u79 = 0
local u80 = 0
local u81 = false

function otherteam() -- Line: 37; upvalues: Teams (val), LocalPlayer (val)
    local v1 = Teams:FindFirstChild("Team 1")
    local v2 = Teams:FindFirstChild("Team 2")

    if v1 and v2 then
        return not (LocalPlayer.Team ~= v1) and v2 or v1
    end

    return nil
end

function tint(a1, a2) -- Line: 45
    return (("<font color=\"#%*\">%*</font>"):format(a1:ToHex(), a2))
end

function plural(a1, a2) -- Line: 49
    return (("%* %*%*"):format(a1, a2, if a1 ~= 1 then "s" else ""))
end

function duration(a1) -- Line: 53
    if a1 % 60 == 0 then
        return plural(a1 // 60, "minute")
    end

    return plural(a1, "second")
end

function hasvehicle() -- Line: 61; upvalues: LocalPlayer (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v1 = Vehicles and Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name)))
    local v2 = false

    if v1 ~= nil then
        v2 = not v1:GetAttribute("Dead")
    end

    return v2
end

function setconfirm(a1, a2) -- Line: 68; upvalues: confirm (val), BackgroundColor3 (val), cancel (val)
    confirm.Text = a2 or "Switch"
    confirm.Interactable = a1
    confirm.BackgroundColor3 = a1 and BackgroundColor3 or cancel.BackgroundColor3
    confirm.TextTransparency = if not a1 then 0.45 else 0
end

function countdown(a1, a2) -- Line: 75; upvalues: u79 (ref), Parent (val), u75 (val), msg (val)
    local v1

    while u79 == a1 do
        if not Parent.Visible then
            break
        end

        v1 = math.ceil(a2 - (os.clock()))

        if v1 <= 0 then
            refresh()
            return
        end

        msg.Text = ("You changed teams recently.\n%*"):format((tint(u75, (("You can switch again in %*s."):format(v1)))))
        setconfirm(false, (("%*s"):format(v1)))
        task.wait(0.2)
    end
end

function render(a1)
    -- Line: 95
    -- upvalues: u79 (ref), u78 (ref), LocalPlayer (val), u65 (val), u70 (val), msg (val), u75 (val), u81 (ref)
    -- upvalues: UserInputService (val), GuiService (val), confirm (val), cancel (val)
    local v1, v2, v3
    u79 = u79 + 1
    u78 = a1 and a1.state
    local Team = LocalPlayer.Team
    local v4 = otherteam()

    if not Team then
        v1 = "your team"
    else
        local _tint = tint
        local allycolor = _G.allycolor or u65
        v1 = _tint(allycolor, Team.Name) or "your team"
    end

    if not v4 then
        v2 = "the other team"
    else
        local _tint_2 = tint
        local enemycolor = _G.enemycolor or u70
        v2 = _tint_2(enemycolor, v4.Name) or "the other team"
    end

    local v5 = Team and ("Switch from %* to %*?"):format(v1, v2) or ("Switch to %*?"):format(v2)

    if u78 == "ok" then
        v3 = {}

        if hasvehicle() then
            table.insert(v3, "Your vehicle will be destroyed.")
        end

        if 0 < (a1.noreward or 0) then
            table.insert(v3, (("No winning rewards for %*."):format((duration(a1.noreward)))))
        end

        if 0 < (a1.cooldown or 0) then
            table.insert(v3, (("You can't switch back for %*."):format((duration(a1.cooldown)))))
        end

        local v6 = #v3 > 0 and ("%*\n%*"):format(v5, (tint(u75, (table.concat(v3, "\n")))))
            or v5
        msg.Text = v6

        setconfirm(true)
    elseif u78 == "cooldown" then
        task.spawn(countdown, u79, os.clock() + (a1.wait or 0))
    else
        if u78 == "imbalance" then
            v3 = Team and #Team:GetPlayers() or 0
            local v7 = v4 and #v4:GetPlayers() or 0
            msg.Text = ("Switching now would unbalance the teams.\n%*"):format((tint(u75, (("%* has %*, %* has %*.\nYou can switch once %* has more."):format(v1, plural(v3, "player"), v2, v7, v1)))))
        elseif u78 == "locked" then
            msg.Text = "Teams can't be changed until the round starts."
        elseif u78 ~= "boss" then
            msg.Text = v5
        else
            msg.Text = "Teams can't be changed in Boss mode."
        end

        setconfirm(false)
    end

    if u81 and u78 then
        u81 = false

        if UserInputService.GamepadEnabled
            and (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            GuiService.SelectedObject = not (u78 ~= "ok") and confirm or cancel
            return
        end

        return
    end

    if u78 ~= "ok" and GuiService.SelectedObject == confirm then
        GuiService.SelectedObject = cancel
    end
end

function refresh() -- Line: 157; upvalues: u80 (ref), Parent (val), ReplicatedStorage (val), u76 (val)
    u80 = u80 + 1
    local u2 = u80

    task.defer(function()
        -- Line: 162
        -- upvalues: u2 (val), u80 (upval), Parent (upval), ReplicatedStorage (upval), u76 (upval)
        if u2 == u80 and Parent.Visible then
            local canchangeteam = ReplicatedStorage:WaitForChild("canchangeteam", 5)
            local v1 = false
            local v2 = nil

            if canchangeteam then
                local success, err = pcall(canchangeteam.InvokeServer, canchangeteam)
                v1 = success
                v2 = err
            end

            if u2 == u80 and Parent.Visible then
                render(v1 and not (type(v2) ~= "table") and v2 or u76)
            end
        end
    end)
end

;(Parent:GetPropertyChangedSignal("Visible")):Connect(function()
    -- Line: 178
    -- upvalues: Parent (val), u79 (ref), u80 (ref), GuiService (val), UserInputService (val), u81 (ref)
    if not Parent.Visible then
        u79 = u79 + 1
        u80 = u80 + 1

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(Parent) then
            GuiService.SelectedObject = nil
        end

        return
    end

    if not UserInputService.TouchEnabled or UserInputService.MouseEnabled then
        Parent.Size = UDim2.new(0.26, 0, 0.2, 0)
    else
        Parent.Size = UDim2.new(0.5, 0, 0.4, 0)
    end

    u81 = true
    render(nil)
    refresh()
end)

confirm.MouseButton1Click:Connect(function() -- Line: 202; upvalues: u78 (ref), Parent (val), ReplicatedStorage (val)
    if u78 ~= "ok" then
        return
    end

    Parent.Visible = false
    ReplicatedStorage:WaitForChild("ChangeTeam"):FireServer()
end)

cancel.MouseButton1Click:Connect(function() -- Line: 210; upvalues: Parent (val)
    Parent.Visible = false
end)

v1.MouseButton1Click:Connect(function() -- Line: 214; upvalues: Parent (val)
    Parent.Visible = false
end)

;(LocalPlayer:GetPropertyChangedSignal("Team")):Connect(function() -- Line: 218; upvalues: Parent (val)
    Parent.Visible = false
end)

for k, v in pairs(Teams:GetChildren()) do
    v.PlayerAdded:Connect(refresh)
    v.PlayerRemoved:Connect(refresh)
end

Players.PlayerRemoving:Connect(refresh)
Intermission.Changed:Connect(refresh)
PreMatchTimer.Changed:Connect(refresh)
;(workspace:GetAttributeChangedSignal("gamemode")):Connect(refresh)