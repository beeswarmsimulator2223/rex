-- Script path: game:GetService("ReplicatedFirst").contentprovider2_
-- Decompile time: 13.99 ms

local RunService = game:GetService("RunService")

if not (game:GetService("UserInputService")).GamepadEnabled then end

shared.scoutedTanks = {}
local u15 = {
    "> \"Mom I want Wart Hunder > \"We have Wart Hunder at home\" > Wart Hunder at home:",
    "BRITISH BIAS",
    "Forfeit all mortal possessions to the CEO",
    "This is fine.",
    "No quid?",
    "Please do not commit any traffic violations!",
    "Roses are red, violets are blue, I'm stuck on tier 9-10, AND SO ARE YOU!",
    "Are you worried about the warranty? Just fix the tank yourself by holding 'F'...",
    ":3",
    "Jeek ~ First-class battle taxi.",
    "Man... how are these cameramen soo good at following your tanks?",
    "The game was rigged from the start...",
    "Remember to look both ways before crossing!",
    "Haha Puma go zoom",
    ":)",
    "Coal prices have gone up by 50%!",
    "HHRA is not cheese, stop eating it",
    "The garage is filled with a lot of details and a fair bit of secrets, take a break and appreciate the work that was put into it",
    "Not feeling motivated? That's okay, we all feel it from time to time :')",
    "\"Honey, its time for your obligatory dose of grinding tanmk dailies!\"",
    "The sun is a deadly laser!",
    "Muh...muh tanmk...",
    "Remember that not every problem has to be solved with brute force",
    "The enemy spawns are not a safe place",
    "Every 60 seconds a minute passes",
    "Remember to get some decors in the customize menu and prepare yourself for the upcoming drip check!",
    "Remember to check descriptions of the items you want to get at the store! They contain close to zero useful knowledge!",
    "Does anyone even read these things?",
    "Like drifting? Try the bagelpanzer!",
    "Please don't fall into any holes...",
    "Take your time and learn all the tanks in your tier ~ you'll be unstoppable!",
    "Your teammates are valuable... until they let you down...",
    "Did you know that you can use armour piercing rounds to shoot through some obstacles?",
    "You should buy some quid... NOW!",
    "It's tanmking time!",
    "nah nvm.",
    "Intruder Alert! An enemy tank is in the base!",
    "*wiggles your suspension*",
    "If you start a fight in chat you better win!",
    "Catastrophic levels of :3",
    "If your're having a hard time, take a break and cool off",
    "The range finder assists your aim at longer ranges.",
    "You can use your binoculars to get an advantage",
    "Smoke grenades do not cover, they only conceal.",
    "Make sure to repair your modules before a fight... Oh wait, we don't do repair costs...",
    "You can trade crates for other crates, or use the purple currency called Quid!",
    "Watch your 6.",
    "Know your map and position yourself to your playstyle or tank",
    "Sound is important, headphones are recommended to hear incoming enemies...",
    "HEAT/HESH can deal with tough angles, keep this in mind!",
    "Make sure you have a planned out an escape if you're in trouble.",
    "Don't forget to wave at the bushes. They might be watching.",
    "Did you know tank tracks are just really aggressive roller skates?",
    "It's not camping, it's tactical resting.",
    "Be the tank you wish to see in the world.",
    "Is it a tank? Is it a pancake? It's a... tanckcake!",
    "When in doubt, pew pew it out!",
    "Caution: Objects in your rearview mirror may be sniping you.",
    "Why did the tank go to therapy? It had too many issues.",
    "Remember, it's just a game... until you're on a 10-round losing streak.",
    "Every tank has a soft side. It's called the underbelly.",
    "If you can dodge a wrench, you can dodge a shell... hopefully.",
    "Cats have nine lives; tanks have just one. Play wisely.",
    "When life gives you lemons, trade them for coal.",
    "Tantrum: what you have when your tank gets destroyed by artillery.",
    "Why did the tank blush? Because it saw the enemy's camouflage.",
    "Speed limits are just suggestions for cars, not tanks.",
    "Why do tanks make bad comedians? Their jokes lack impact.",
    "Tanksgiving: the feast after a victorious battle.",
    "Driving tanks is like a box of chocolates; you never know what you're gonna blow up.",
    "Does your tank come with an espresso maker? Because I need a shot of adrenaline.",
    "If tanks could dance, would they do the tan-go?",
    "Knock, knock. Who's there? Tank. Tank who? TANMK YOU for playing!",
    "Tanks are like fine wine. They improve with age, until they explode.",
    "What's a tank's favorite game? Hide and BOOM!",
    "Keep your friends close and your armor closer.",
    "Keep calm and carry... your NPC team...",
    "Shells are just big metal hugs, waiting to be given.",
    "Be a tank you'd want to be stuck in traffic with.",
    "When in doubt, blame it on lag.",
    "Tanks have tracks, but they're always on the right track.",
    "Keep calm and roll out!",
    "Why did the tank go to the gym? It wanted to build some shellf-esteem.",
    "Tank you for joining the battlefield!",
    "Keep your tracks on the ground and your sights on the enemy.",
    "Why do tanks love poetry? They appreciate the power of shellf-expression.",
    "Why did the tank start a book club? It wanted to discuss shell-shocking stories.",
    ">:3",
    "Keep calm and tanmk on!",
    "Don't worry, even tanks have their off days.",
    "Why did the NPC cross the road? To get stuck on the other side.",
    "Remember, it's not about the destination; it's about the explosions along the way.",
    "A wise player once said... nothing. They were too busy dominating the battlefield.",
    "They say laughter is the best medicine, but a well-aimed shot is a close second.",
}
local u119 = game:GetService("ContentProvider")

os.clock()

local u122 = {"rbxassetid://16658237174"}
local LocalPlayer = game.Players.LocalPlayer
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local NumberValue = Instance.new("NumberValue")
NumberValue.Value = 3.141592653589793
local NumberValue_2 = Instance.new("NumberValue")
NumberValue_2.Value = 0
local LoadingGui = game.ReplicatedFirst.LoadingGui
LoadingGui.Background.GamepadIcon.Visible = false

if LoadingGui then
    LoadingGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    ReplicatedFirst:RemoveDefaultLoadingScreen()
end

local u157 = Instance.new("IntValue")
LoadingGui.Enabled = true
local u160 = nil
local u161 = nil
u160 = u157.Changed:Connect(function()
    -- Line: 139
    -- upvalues: LocalPlayer (val), u157 (val), u122 (val), u161 (ref), u160 (ref)
    local ProgressCont = (((LocalPlayer.PlayerGui:WaitForChild("LoadingGui")):WaitForChild("Background")):WaitForChild("Bar")):WaitForChild("ProgressCont")
    ProgressCont.Size = UDim2.new(u157.Value / #u122, 0, 1, 0)
    local Value = u157.Value

    if not (#u122 - 3 <= Value) then
        local Loading = ((LocalPlayer.PlayerGui:WaitForChild("LoadingGui")):WaitForChild("Background")):WaitForChild("Loading")
        Loading.Text = "Loading asset " .. (tostring(u157.Value)) .. "/" .. tostring(#u122)

        return
    end

    if u161 then
        u161:Disconnect()
    end

    if LocalPlayer.PlayerGui:FindFirstChild("LoadingGui") then
        task.wait(0.5)

        ;(game:GetService("TweenService")):Create(
            LocalPlayer.PlayerGui.LoadingGui.Background,
            TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {GroupTransparency = 1}
        ):Play()

        task.wait(1)
        u160:Disconnect()

        if LocalPlayer.PlayerGui:FindFirstChild("LoadingGui") then
            LocalPlayer.PlayerGui.LoadingGui:Destroy()
        end
    end
end)

task.defer(function() -- Line: 159; upvalues: LocalPlayer (val), u15 (val)
    local v1

    while LocalPlayer.PlayerGui:FindFirstChild("LoadingGui") do
        if not LocalPlayer.PlayerGui.LoadingGui.Parent then
            break
        end

        v1 = math.random(1, #u15)
        LocalPlayer.PlayerGui.LoadingGui.Background.Hints.Text = u15[v1]

        table.remove(u15, v1)
        task.wait(5)
    end
end)

game.Loaded:Once(function()
    -- Line: 168
    -- upvalues: u122 (val), u119 (val), u157 (val), RunService (val), LocalPlayer (val), u161 (ref), u160 (ref)
    local _next = next
    local Descendants, Descendants_2 = game:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if v:IsA("MeshPart") then
            if not table.find(u122, v.MeshId) then
                table.insert(u122, v.MeshId)
            end

            if v.TextureID and not table.find(u122, v.TextureID) then
                table.insert(u122, v.TextureID)
            end
        elseif not v:IsA("Sound") then
            if v:IsA("Texture") and not table.find(u122, v.Texture) then
                table.insert(u122, v.Texture)
            end
        elseif not table.find(u122, v.SoundId) then
            table.insert(u122, v.SoundId)
        end
    end

    for k2, i in next, u122 do
        task.defer(function() -- Line: 191; upvalues: u119 (upval), i (val), u157 (upval)
            u119:PreloadAsync({i})

            local v1 = u157
            v1.Value = v1.Value + 1
        end)
    end

    task.defer(function() -- Line: 197; upvalues: RunService (upval), LocalPlayer (upval), u161 (upval), u160 (upval)
        if not RunService:IsStudio() then
            task.wait(10)
        end

        if LocalPlayer.PlayerGui:FindFirstChild("LoadingGui") then
            LocalPlayer.PlayerGui.LoadingGui.Background.Skip.Visible = true
            u161 = LocalPlayer.PlayerGui.LoadingGui.Background.Skip.MouseButton1Click:Connect(function()
                -- Line: 201
                -- upvalues: u160 (upval), LocalPlayer (upval)
                u160:Disconnect()

                ;(game:GetService("TweenService")):Create(
                    LocalPlayer.PlayerGui.LoadingGui.Background,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.In, 0, false, 0),
                    {GroupTransparency = 1}
                ):Play()

                task.wait(1)

                if LocalPlayer.PlayerGui:FindFirstChild("LoadingGui") then
                    LocalPlayer.PlayerGui.LoadingGui:Destroy()
                end
            end)
        end

        return nil
    end)

    return nil
end)