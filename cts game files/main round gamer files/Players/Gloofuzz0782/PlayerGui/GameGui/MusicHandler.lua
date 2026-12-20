-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.Music.Visualiser.MusicHandler
-- Decompile time: 12.41 ms

local audioHandler
local u0 = {
    Default = {"rbxassetid://0", "rbxassetid://0"},
    ["Nuclear Winter"] = {"rbxassetid://14735816494", "rbxassetid://14735815582"},
    ["Red Desert"] = {"rbxassetid://14736443490", "rbxassetid://14736442759"},
    ["The Simulation"] = {"rbxassetid://106847118294821", "rbxassetid://100691484352544"},
    Arkane = {"rbxassetid://17180376838", "rbxassetid://17180377819"},
    ["The Square"] = {"rbxassetid://91548865869702", "rbxassetid://97890016886978"},
    Afghantis = {"rbxassetid://14920003325", "rbxassetid://14920004208"},
    ["Fields of Ae"] = {"rbxassetid://15000201006", "rbxassetid://15000202104"},
    Karelia = {"rbxassetid://16850021878", "rbxassetid://16850021116"},
    ["Arctic Sea"] = {"rbxassetid://16850048195", "rbxassetid://16850047335"},
    ["The Moon"] = {"rbxassetid://16850126041", "rbxassetid://16850111968"},
    ["Advance to Yew Kay"] = {"rbxassetid://127960867376975", "rbxassetid://86886869003977"},
    Industrial = {"rbxassetid://17394810699", "rbxassetid://17394809490"},
    Sinai = {"rbxassetid://17602094704", "rbxassetid://17602095824"},
    Frostbite = {"rbxassetid://18120016635", "rbxassetid://18120015591"},
    ["Sands of Steel"] = {"rbxassetid://18674514962", "rbxassetid://18674515978"},
}
local Calm = script:WaitForChild("Calm")
local Combat = script:WaitForChild("Combat")
local u59 = false
local MuteButton = script.Parent.Parent:WaitForChild("MuteButton")

local function syncMute() -- Line: 27; upvalues: u59 (ref)
    shared.musicmuted = u59

    if _G.onmusicmutestate then
        _G.onmusicmutestate(u59)
    end
end

local function mute() -- Line: 34; upvalues: MuteButton (val), Calm (val), Combat (val), u59 (ref)
    (game:GetService("TweenService")):Create(
        MuteButton.Cancel,
        TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, 0),
        {Size = UDim2.new(0, 2, 1.2, 0)}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        MuteButton,
        TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {TextColor3 = Color3.fromRGB(255, 97, 100)}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        Calm,
        TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {PlaybackSpeed = 0}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        Combat,
        TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {PlaybackSpeed = 0}
    ):Play()

    shared.musicmuted = u59

    if _G.onmusicmutestate then
        _G.onmusicmutestate(u59)
    end
end

local function unmute() -- Line: 43; upvalues: MuteButton (val), Calm (val), Combat (val), u59 (ref)
    (game:GetService("TweenService")):Create(
        MuteButton.Cancel,
        TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
        {Size = UDim2.new(0, 2, 0, 0)}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        MuteButton,
        TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {TextColor3 = Color3.fromRGB(200, 200, 200)}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        Calm,
        TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {PlaybackSpeed = 1}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        Combat,
        TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {PlaybackSpeed = 1}
    ):Play()

    shared.musicmuted = u59

    if _G.onmusicmutestate then
        _G.onmusicmutestate(u59)
    end
end

local function toggleMute() -- Line: 51; upvalues: u59 (ref), mute (val), unmute (val)
    u59 = not u59

    if u59 then
        mute()
        return
    end

    unmute()
end

game.ReplicatedStorage.MuteBtnRemote.OnClientEvent:Connect(function(a1) -- Line: 56; upvalues: u59 (ref), mute (val)
    u59 = true
    mute()
end)

MuteButton.MouseButton1Click:Connect(function() -- Line: 61; upvalues: u59 (ref), mute (val), unmute (val)
    u59 = not u59

    if not u59 then
        unmute()
    else
        mute()
    end

    game.ReplicatedStorage.MuteBtnRemote:FireServer(u59)
end)

local __G = _G

function __G.togglemusicmute() -- Line: 66; upvalues: u59 (ref), mute (val), unmute (val)
    u59 = not u59

    if not u59 then
        unmute()
    else
        mute()
    end

    game.ReplicatedStorage.MuteBtnRemote:FireServer(u59)
end

shared.musicmuted = u59

if _G.onmusicmutestate then
    _G.onmusicmutestate(u59)
end

local Parent = script.Parent.Parent
local u96 = 0

function audioHandler(a1)
    -- Line: 77
    -- upvalues: u96 (ref), Calm (val), Combat (val), u0 (val), Parent (val), audioHandler (val)
    u96 = u96 + 1
    local u290 = u96
    Calm.Playing = false
    Combat.Playing = false
    local u296 = false
    local v1 = a1

    if a1 == "The Square (Full)" then
        a1 = "The Square"
    elseif a1 == "Middle East" or a1 == "Advance to Middle East" then
        a1 = "Sands of Steel"
    elseif a1 == "Arctic Base" then
        a1 = "Frostbite"
    elseif a1 == "Broken Arrow" then
        a1 = "Fields of Ae"
    elseif a1 == "3Fort" then
        a1 = "Arkane"
    elseif a1 == "Point Alpha" or a1 == "Point Beta" then
        a1 = "Karelia"
    elseif a1 == "[BASEPLATE]" then
        a1 = "The Simulation"
    elseif a1 == "Production Line" or a1 == "Garage" then
        a1 = "Industrial"
    end

    local v2 = a1

    if not v2 then
        return
    end

    local MapName = script.Parent.Parent:WaitForChild("MapName")
    MapName.Text = "  " .. v2 .. " "

    if u0[v2] and u0[v2][1] then
        local Folder, v3, v4, v5, v6, v7
        Calm.SoundId = u0[v2][1]
        Combat.SoundId = u0[v2][2]

        game.Players:SetAttribute("CombatState", 0)

        Calm.SoundGroup = game.SoundService.Unaffected
        Combat.SoundGroup = game.SoundService.Unaffected
        local LocalPlayer = game.Players.LocalPlayer

        task.defer(function()
            -- Line: 109
            -- upvalues: u96 (upval), u290 (val), Calm (upval), Combat (upval), u296 (ref), LocalPlayer (val)
            -- upvalues: Parent (upval)
            local v1

            repeat
                task.wait(0.2)
            until workspace.Map:FindFirstChildWhichIsA("Folder") or u96 ~= u290

            if u96 ~= u290 then
                return
            end

            local Folder = workspace.Map:FindFirstChildWhichIsA("Folder")

            while true do
                if not Calm.IsLoaded then
                    if u96 ~= u290 then
                        break
                    end
                elseif Combat.IsLoaded or u96 ~= u290 then
                    break
                end

                task.wait()
            end

            if u96 ~= u290 then
                return
            end

            Calm.TimePosition = 0
            Combat.TimePosition = 0
            Calm.Playing = true
            Combat.Playing = true

            ;(game:GetService("TweenService")):Create(
                Calm,
                TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {Volume = shared.MusicVolume}
            ):Play()

            while task.wait(0.2) do
                if u96 ~= u290 then
                    return
                end

                if workspace.Map:FindFirstChildWhichIsA("Folder")
                    and Folder == workspace.Map:FindFirstChildWhichIsA("Folder") then
                    v1 = workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)

                    if not v1 then
                        game.Players:SetAttribute("CombatState", 0)
                    end

                    ;(game:GetService("TweenService")):Create(
                        Calm,
                        TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {Volume = shared.MusicVolume}
                    ):Play()

                    if not v1 then
                        (game:GetService("TweenService")):Create(
                            Combat,
                            TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {Volume = 0}
                        ):Play()

                        if Parent.Visible then
                            for i = 1, 7 do
                                (game:GetService("TweenService")):Create(
                                    script.Parent["Level" .. i].Frame,
                                    TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                    {BackgroundColor3 = Color3.fromRGB(200, 200, 200)}
                                ):Play()
                            end
                        end
                    elseif not (0 < (game.Players:GetAttribute("CombatState"))) then
                        (game:GetService("TweenService")):Create(
                            Combat,
                            TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {Volume = 0}
                        ):Play()

                        if Parent.Visible then
                            for j = 1, 7 do
                                (game:GetService("TweenService")):Create(
                                    script.Parent["Level" .. j].Frame,
                                    TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                    {BackgroundColor3 = Color3.fromRGB(200, 200, 200)}
                                ):Play()
                            end
                        end
                    else
                        (game:GetService("TweenService")):Create(
                            Combat,
                            TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {Volume = shared.MusicVolume}
                        ):Play()

                        game.Players:SetAttribute("CombatState", (game.Players:GetAttribute("CombatState")) - 0.2)

                        if Parent.Visible then
                            for k = 1, 7 do
                                (game:GetService("TweenService")):Create(
                                    script.Parent["Level" .. k].Frame,
                                    TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                    {BackgroundColor3 = Color3.fromRGB(255, 97, 100)}
                                ):Play()
                            end
                        end
                    end

                    continue
                end

                ;(game:GetService("TweenService")):Create(
                    Calm,
                    TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {Volume = 0}
                ):Play()

                ;(game:GetService("TweenService")):Create(
                    Combat,
                    TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {Volume = 0}
                ):Play()

                for n = 1, 7 do
                    (game:GetService("TweenService")):Create(
                        script.Parent["Level" .. n],
                        TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {Size = UDim2.new(0, 4, 0, 0)}
                    ):Play()

                    ;(game:GetService("TweenService")):Create(
                        script.Parent["Level" .. n].Frame,
                        TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {BackgroundColor3 = Color3.fromRGB(200, 200, 200)}
                    ):Play()
                end

                task.wait(5)

                ;(game:GetService("TweenService")):Create(
                    Calm,
                    TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {Volume = shared.MusicVolume}
                ):Play()

                u296 = true

                return
            end
        end)

        v2 = require(script[v2]).returnAudioFile()

        while task.wait(0.1) do
            if u96 ~= u290 then
                return
            end

            Folder = workspace.Map:FindFirstChildWhichIsA("Folder")

            if Folder and Folder.Name ~= v1 then
                u296 = true
                task.spawn(audioHandler, Folder.Name)

                return
            end

            if u296 then
                return
            end

            if Parent.Visible then
                v6 = math.floor(Calm.TimePosition * 10 + 0.5)
                v7 = 1 - (shared.MusicVolume - Combat.Volume) / shared.MusicVolume

                if Calm.PlaybackSpeed == 0 then
                    for k = 1, 7 do
                        (game:GetService("TweenService")):Create(
                            script.Parent["Level" .. k],
                            TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {Size = UDim2.new(0, 4, 0, 2)}
                        ):Play()
                    end
                elseif not (v6 < v2[3]) then
                    for i = 1, 7 do
                        (game:GetService("TweenService")):Create(
                            script.Parent["Level" .. i],
                            TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {Size = UDim2.new(0, 4, 0, 2)}
                        ):Play()
                    end
                else
                    for j = 1, 7 do
                        v3 = v2[1]["Level" .. j][v6]
                        v4 = v2[2]["Level" .. j][v6]

                        if v3 and v4 then
                            v5 = math.sqrt((math.min((v3 + v4 * v7) / 36, 1)))

                            if v5 ~= v5 then
                                v5 = 0
                            end

                            ;(game:GetService("TweenService")):Create(
                                script.Parent["Level" .. j],
                                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {Size = UDim2.new(0, 4, v5, 2)}
                            ):Play()
                        end
                    end
                end
            end
        end
    end
end

if workspace.Map:FindFirstChildWhichIsA("Folder") then
    task.spawn(audioHandler, workspace.Map:FindFirstChildWhichIsA("Folder").Name)
end

workspace.Map.ChildAdded:Connect(function(a1) -- Line: 204; upvalues: audioHandler (val)
    if a1:IsA("Folder") then
        audioHandler(a1.Name)
    end
end)

task.defer(function() -- Line: 210; upvalues: Combat (val), Calm (val)
    while task.wait(10) do
        Combat.TimePosition = Calm.TimePosition
    end
end)