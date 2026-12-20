-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.votekick
-- Decompile time: 12.72 ms

local show
local LocalPlayer = game:GetService("Players").LocalPlayer
local Prompt = require(game.ReplicatedStorage:WaitForChild("Prompt"))
local vkr = game.ReplicatedStorage.vkr
local u17 = false
local u18 = {}
local u19 = {}
local u20 = nil
local u21 = nil
local u22 = nil

local function now() -- Line: 18
    return workspace:GetServerTimeNow()
end

local function title(a1) -- Line: 22; upvalues: u18 (val)
    if #u18 > 1 then
        return (("Kick Vote %*/%*"):format(table.find(u18, a1), #u18))
    end

    return "Kick Vote"
end

local function hide() -- Line: 30; upvalues: u22 (ref), u20 (ref), u21 (ref)
    if u22 then
        task.cancel(u22)

        u22 = nil
    end

    if u20 then
        u20:Close()

        u20 = nil
    end

    u21 = nil
end

function show()
    -- Line: 44
    -- upvalues: u18 (val), u21 (ref), u20 (ref), u22 (ref), show (val), Prompt (val), u19 (val), vkr (val)
    local v1
    local u0 = nil
    local v2 = u18
    local v3 = nil

    for i, j in v2, nil, v3 do
        if not j.answered then
            u0 = j
            break
        end
    end

    if u0 and u0 == u21 then
        v2 = u20
        v3 = {}
        v1 = u0
        v3.Title = if not (#u18 > 1) then
            "Kick Vote"
        else
            ("Kick Vote %*/%*"):format(table.find(u18, v1), #u18)

        v2:Update(v3)

        return
    end

    if u22 then
        task.cancel(u22)

        u22 = nil
    end

    if u20 then
        u20:Close()

        u20 = nil
    end

    u21 = nil

    if not u0 then
        return
    end

    v2 = math.min(25, u0.deadline - (workspace:GetServerTimeNow()))

    if v2 < 1 then
        u0.answered = true
        show()

        return
    end

    u21 = u0
    local Send = Prompt.Send
    v3 = {
        Icon = "rbxassetid://135600021689311",
        Duration = (1 / 0),
        Button1 = "Agree",
        Button2 = "Disagree",
        Dock = true,
    }
    v1 = u0
    v3.Title = if not (#u18 > 1) then
        "Kick Vote"
    else
        ("Kick Vote %*/%*"):format(table.find(u18, v1), #u18)
    v3.Text = ("%* has initiated a votekick against %* (@%*) for: %*"):format(u0.speaker, u0.disname, u0.name, u0.reason)

    function v3.Callback(a1)
        -- Line: 81
        -- upvalues: u21 (upval), u0 (ref), u19 (upval), u18 (upval), vkr (upval), show (upval)
        if u21 ~= u0 then
            return
        end

        u0.answered = true

        if a1 == "Agree" then
            u19[u0.name] = true

            for i, j in u18 do
                if j.name == u0.name then
                    j.answered = true
                end
            end
        end

        vkr:FireServer(math.random(), a1, u0.target)
        show()
    end

    v3.Short = ("%*: %*"):format(u0.disname, u0.reason)
    u20 = Send(v3)
    u22 = task.delay(
        v2,
        function() -- Line: 108; upvalues: u22 (upval), u0 (ref), show (upval)
            u22 = nil
            u0.answered = true

            show()
        end
    )
end

local function forget(a1) -- Line: 115; upvalues: u18 (val), u19 (val), show (val)
    local v1 = table.find(u18, a1)

    if not v1 then
        return
    end

    table.remove(u18, v1)

    if a1.timer then
        task.cancel(a1.timer)

        a1.timer = nil
    end

    v1 = false

    for i, j in u18 do
        if j.name == a1.name then
            v1 = true
            break
        end
    end

    if not v1 then
        u19[a1.name] = nil
    end

    show()
end

vkr.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 145
    -- upvalues: u19 (val), u18 (val), forget (val), show (val), Prompt (val), u17 (ref)
    if a1 == "kick" then
        local u9 = {
            id = a8,
            speaker = a2,
            disname = a3,
            name = a4,
            target = a6,
            reason = a7,
        }
        u9.deadline = a9 or workspace:GetServerTimeNow() + 25
        u9.answered = u19[a4] == true

        table.insert(u18, u9)

        u9.timer = task.delay(
            math.max(u9.deadline - workspace:GetServerTimeNow(), 0),
            function() -- Line: 160; upvalues: u9 (val), forget (upval)
                u9.timer = nil
                forget(u9)
            end
        )
        show()

        return
    end

    if a1 == "ended" then
        for i, j in u18 do
            if j.id == a2 then
                forget(j)
                return
            end
        end

        return
    end

    if a1 == "wait" then
        Prompt.Send({
            Title = "hol up",
            Icon = "rbxassetid://9441432403",
            Duration = 5,
            Dock = true,
            Text = if a2 ~= "own" then
                "Please wait until a current vote has finished"
            else
                "Please wait until your current vote has finished",
        })
        return
    end

    if a1 == "success" then
        Prompt.Send({
            Title = "Kicked",
            Icon = "rbxassetid://10401964905",
            Duration = 5,
            Dock = true,
            Text = a3 .. " (@" .. a4 .. ") has been kicked",
        })
        return
    end

    if a1 == "uhoh" then
        Prompt.Send({
            Title = "Naughty",
            Text = "Kicking a dev is a very serious offense.",
            Duration = 5,
            Dock = true,
        })
        return
    end

    if a1 == "like" and not u17 then
        u17 = true
        Prompt.Send({
            Title = "Well played!",
            Text = "Consider liking the game if you enjoy it!",
            Icon = "rbxassetid://4370033185",
            Duration = 10,
            Button1 = "Ok",
        })
    end
end)