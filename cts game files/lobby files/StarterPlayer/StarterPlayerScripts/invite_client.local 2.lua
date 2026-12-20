-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["invite_client.local 2"]
-- Decompile time: 19.75 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local LocalPlayer = Players.LocalPlayer
local invitehandler = ReplicatedStorage:WaitForChild("invitehandler")
local u25 = script:WaitForChild("ping")
local Prompt = require(ReplicatedStorage:WaitForChild("Prompt"))
local THEME = ReplicatedStorage:WaitForChild("THEME")
local u36 = {Challenge2 = 20, Challenge3 = 50}
local u39 = {basic = "Challenge1", intermediate = "Challenge2", insane = "Challenge3"}
local u40 = {
    basic = "rbxassetid://136956926818022",
    intermediate = "rbxassetid://84264982653563",
    insane = "rbxassetid://76397197172915",
}

local function now() -- Line: 35
    return workspace:GetServerTimeNow()
end

local function playping() -- Line: 39; upvalues: u25 (val), SoundService (val)
    local u3 = u25:Clone()
    u3.Parent = SoundService

    local function cleanup() -- Line: 43; upvalues: u3 (ref)
        if u3 then
            u3:Destroy()

            u3 = nil
        end
    end

    u3.Ended:Once(cleanup)
    task.delay(10, cleanup)
    u3:Play()
end

local Sounds = ReplicatedStorage:FindFirstChild("Sounds")

local function playSoundOnce(a1) -- Line: 57; upvalues: Sounds (val)
    if not Sounds then
        return
    end

    local v1 = Sounds:FindFirstChild(a1)

    if v1 and v1:IsA("Sound") then
        v1:Play()
    end
end

local u48 = {}
local u49 = nil
local u50 = false
local u51 = nil
local u52 = nil
local u53 = false
local u54 = 0

local function startPendingFeedback() -- Line: 74; upvalues: Sounds (val), u54 (ref), u50 (ref)
    if Sounds then
        local BattleClick = Sounds:FindFirstChild("BattleClick")

        if BattleClick and BattleClick:IsA("Sound") then
            BattleClick:Play()
        end
    end

    u54 = u54 + 1
    local u15 = u54

    task.spawn(function() -- Line: 79; upvalues: u50 (upval), u54 (upval), u15 (val), Sounds (upval)
        local Tick
        task.wait(1.45)

        while u50 do
            if u54 ~= u15 then
                break
            end

            if Sounds then
                Tick = Sounds:FindFirstChild("Tick")

                if Tick and Tick:IsA("Sound") then
                    Tick:Play()
                end
            end

            task.wait(1)
        end
    end)
end

local function timerline(a1) -- Line: 88; upvalues: THEME (val)
    local v1 = math.max(0, (math.floor(a1 - (workspace:GetServerTimeNow()))))
    local Value = THEME.Value

    return (("<font color=\"%*\">Invite expires in %*:%*</font>"):format(("rgb(%*,%*,%*)"):format(math.floor(Value.R * 255 + 0.5), math.floor(Value.G * 255 + 0.5), (math.floor(Value.B * 255 + 0.5))), math.floor(v1 / 60), (string.format("%02d", v1 % 60))))
end

local function bodytext() -- Line: 95; upvalues: u49 (ref), timerline (val)
    if u49.single then
        return u49.text
    end

    return (("%*\n%*"):format(u49.text, (timerline(u49.expires))))
end

local function settext() -- Line: 103; upvalues: u49 (ref), u50 (ref), u51 (ref), timerline (val), u52 (ref)
    if u49 and not u50 and u51 then
        local text = if not u49.single then
            ("%*\n%*"):format(u49.text, (timerline(u49.expires)))
        else
            u49.text

        if text ~= u52 then
            u52 = text
            u51:Update({Text = text})
        end
    end
end

local function close() -- Line: 113; upvalues: u49 (ref), u50 (ref), u51 (ref), u52 (ref), u53 (ref)
    if not u49 then
        return
    end

    u49 = nil
    u50 = false

    if not u51 then
        return
    end

    u51:Close()

    u51 = nil
    u52 = nil

    if not u53 then
        _G.PROMPT_SHOWING = false
    end
end

local function choose(a1, a2)
    -- Line: 130
    -- upvalues: u49 (ref), u51 (ref), u50 (ref), u52 (ref), u53 (ref), Sounds (val), u54 (ref), invitehandler (val)
    if u49 == a1 and u51 and not u50 then
        if a2 == "Accept"
            and not a1.single
            and not (a1.expires <= (workspace:GetServerTimeNow())) then
            u50 = true
            u52 = "Joining..."

            u51:Update({Button1 = false, Button2 = false, Text = u52})

            if Sounds then
                local BattleClick = Sounds:FindFirstChild("BattleClick")

                if BattleClick and BattleClick:IsA("Sound") then
                    BattleClick:Play()
                end
            end

            u54 = u54 + 1
            local u34 = u54

            task.spawn(function() -- Line: 79; upvalues: u50 (upval), u54 (upval), u34 (val), Sounds (upval)
                local Tick
                task.wait(1.45)

                while u50 do
                    if u54 ~= u34 then
                        break
                    end

                    if Sounds then
                        Tick = Sounds:FindFirstChild("Tick")

                        if Tick and Tick:IsA("Sound") then
                            Tick:Play()
                        end
                    end

                    task.wait(1)
                end
            end)

            invitehandler:FireServer("accept", a1.id)

            task.delay(
                12,
                function()
                    -- Line: 145
                    -- upvalues: u49 (upval), a1 (val), u50 (upval), u51 (upval), u52 (upval), u53 (upval)
                    if u49 == a1 and u50 then
                        if not u49 then
                            return
                        end

                        u49 = nil
                        u50 = false

                        if not u51 then
                            return
                        end

                        u51:Close()

                        u51 = nil
                        u52 = nil

                        if not u53 then
                            _G.PROMPT_SHOWING = false
                        end
                    end
                end
            )

            return
        end

        if not u49 then
            return
        end

        u49 = nil
        u50 = false

        if not u51 then
            return
        end

        u51:Close()

        u51 = nil
        u52 = nil

        if not u53 then
            _G.PROMPT_SHOWING = false
        end
    end
end

local function show()
    -- Line: 152
    -- upvalues: u49 (ref), u53 (ref), u52 (ref), timerline (val), u51 (ref), Prompt (val), choose (val)
    local u0 = u49
    u53 = not not _G.PROMPT_SHOWING
    _G.PROMPT_SHOWING = true
    u51 = Prompt.Send({
        Duration = (1 / 0),
        RichText = true,
        KeepOpen = true,
        Focus = true,
        Text = if not u49.single then
            ("%*\n%*"):format(u49.text, (timerline(u49.expires)))
        else
            u49.text,
        Icon = u0.icon,
        Button1 = if not u0.single then "Accept" else "OK",
        Button2 = if u0.single then nil else "Decline",
        Callback = function(a1) -- Line: 168; upvalues: choose (upval), u0 (val)
            choose(u0, a1)
        end,
    })
end

local function push(a1) -- Line: 174; upvalues: u48 (val), playping (val)
    a1.expires = workspace:GetServerTimeNow() + 60
    table.insert(u48, a1)
    playping()
end

invitehandler.OnClientEvent:Connect(function(a1, ...)
    -- Line: 180
    -- upvalues: Prompt (val), u36 (val), u39 (val), u48 (val), playping (val), u40 (val)
    local v1, v2
    local v3 = {...}

    if not a1 then
        v1 = v3[1]
        v2 = v3[2]

        table.insert(
            u48,
            {
                single = true,
                icon = "rbxassetid://3944668821",
                text = ("Your current tier must be <b>%*-%*</b> to join <b>%*</b>'s PvE challenge!"):format(v2[1], v2[2], (Prompt.Escape(v1))),
                expires = workspace:GetServerTimeNow() + 60,
            }
        )

        playping()

        return
    end

    v1 = v3[1]
    v2 = v3[2]
    local v4 = v3[3]
    local v5 = Prompt.Escape(v1)
    v1 = v4 and v4:lower() or nil
    local v6 = v1 and u36[u39[v1] or ""]

    if v6 and shared.level and shared.level < v6 then
        table.insert(
            u48,
            {
                single = true,
                icon = "rbxassetid://3944668821",
                text = ("You must be at least <b>level %*</b> to join <b>%*</b>'s PvE challenge!"):format(v6, v5),
                expires = workspace:GetServerTimeNow() + 60,
            }
        )

        playping()

        return
    end

    v6 = v1 and " " .. (v1:sub(1, 1):upper()) .. v1:sub(2) or ""
    local v7 = {id = v2}
    v7.icon = v1 and u40[v1] or "rbxassetid://111074959397446"
    v7.text = ("<b>%*</b> invited you to %*%* PvE challenge, do you want to join?"):format(v5, if v1 ~= "basic" then if not v1 then "a" else "an" else "a", v6)
    v7.expires = workspace:GetServerTimeNow() + 60

    table.insert(u48, v7)
    playping()
end)

task.spawn(function()
    -- Line: 217
    -- upvalues: ReplicatedStorage (val), u49 (ref), u50 (ref), u51 (ref), u52 (ref), u53 (ref)
    local JoinFailed = ReplicatedStorage:WaitForChild("JoinFailed", 30)

    if not JoinFailed then
        return
    end

    JoinFailed.OnClientEvent:Connect(function()
        -- Line: 221
        -- upvalues: u49 (upval), u50 (upval), u51 (upval), u52 (upval), u53 (upval)
        if u49 and u50 then
            if not u49 then
                return
            end

            u49 = nil
            u50 = false

            if not u51 then
                return
            end

            u51:Close()

            u51 = nil
            u52 = nil

            if not u53 then
                _G.PROMPT_SHOWING = false
            end
        end
    end)
end)

task.spawn(function()
    -- Line: 228
    -- upvalues: u51 (ref), u49 (ref), u50 (ref), u52 (ref), u53 (ref), show (val), timerline (val), u48 (val)
    local ServerTimeNow, text, v1

    while true do
        if u51 and not u51:IsOpen() then
            u51 = nil
            u49 = nil
            u50 = false
            u52 = nil

            if not u53 then
                _G.PROMPT_SHOWING = false
            end
        end

        if not u49 then
            v1 = #u48

            if v1 > 0 then
                v1 = table.remove(u48, 1)

                if (workspace:GetServerTimeNow()) < v1.expires then
                    u49 = v1

                    if not _G.PVE_REJOIN_SHOWING then
                        show()
                    end
                end
            end
        elseif not u50 then
            ServerTimeNow = workspace:GetServerTimeNow()

            if not (u49.expires <= ServerTimeNow) then
                if u51 then
                    if u49 and not u50 and u51 then
                        text = if not u49.single then
                            ("%*\n%*"):format(u49.text, (timerline(u49.expires)))
                        else
                            u49.text

                        if text ~= u52 then
                            u52 = text
                            u51:Update({Text = text})
                        end
                    end
                elseif not _G.PVE_REJOIN_SHOWING then
                    show()
                end
            elseif u49 then
                u49 = nil
                u50 = false

                if u51 then
                    u51:Close()

                    u51 = nil
                    u52 = nil

                    if not u53 then
                        _G.PROMPT_SHOWING = false
                    end
                end
            end
        elseif u51 then
            if u49 and not u50 and u51 then
                text = if not u49.single then
                    ("%*\n%*"):format(u49.text, (timerline(u49.expires)))
                else
                    u49.text

                if text ~= u52 then
                    u52 = text
                    u51:Update({Text = text})
                end
            end
        elseif not _G.PVE_REJOIN_SHOWING then
            show()
        end

        task.wait(0.5)
    end
end)