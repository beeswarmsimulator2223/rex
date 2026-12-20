-- Script path: game:GetService("ReplicatedFirst").contentprovider2
-- Decompile time: 34.10 ms

game:GetService("RunService")

if not (game:GetService("UserInputService")).GamepadEnabled then end

local TweenService = game:GetService("TweenService")
local u18 = {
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
    "Like drifting? Try the Battlepass CEO!",
    "Please don't fall into any holes...",
    "Take your time and learn all the tanks in your tier ~ you'll be unstoppable!",
    "Your teammates are valuable... until they let you down...",
    "Did you know that you can use armour piercing rounds to shoot through some obstacles?",
    "You should buy some quid... NOW!",
    "It's tanmking time!",
    "nah nvm.",
    "Intruder Alert! An enemy tank is in the base!",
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
    "Remember, it's just a game... until you're on a 10-round losing streak.",
    "Keep calm and carry... your NPC team...",
    "Sometimes the best armor is... not being seen at all.",
    "Premium tanks sold separately. Just kidding, we don't do that here!",
    "Pro tip: Enemies can't kill you if they're already dead.",
    "60% of the time, it works every time.",
    "Skill issue detected.",
    "Have you tried turning it off and on again?",
    "Your tank's extended warranty has expired.",
    "Enemy spotted! ...nevermind, you're just blind.",
    "You miss 100% of the shots you don't take... and about 90% of the ones you do.",
    "When in doubt, blame lag.",
    "Instructions unclear: got tank stuck in tree.",
    "Tanks for playing!",
    "If plan A doesn't work, remember there are 25 more letters in the alphabet.",
    "Press Alt+F4 for instant victory! Wait, don't actually--",
    "Task failed successfully.",
    "'Tis but a scratch!",
    "Remember: it's not camping, it's 'tactical waiting'.",
    "Don't panic! ...Actually, maybe panic a little.",
    "Life is like a box of crates - you never know what you're gonna unbox.",
    "Warning: Physics engine has encountered reality and is confused.",
    "Congratulations! Your tank has evolved into a burning wreck!",
    "No tanks were harmed in the making of this game... oh wait, yes they were.",
    "That wasn't an explosion, that was a rapid unplanned disassembly.",
    "Plot twist: You were the NPC all along.",
    "Error 404: Strategy not found.",
    "The cake is a lie, and so are the repair costs.",
    "Friendships have been ruined for less.",
    "Loading... please wait... or don't, we can't tell you what to do.",
    "The grind is real, but so are your tears.",
    "Is that an enemy or just a particularly menacing bush?",
    "just blame lag bro",
    "Stealth is optional... and so is your survival.",
    "If at first you don't succeed, respawn and try again.",
    "Remember to touch grass... after you finish grinding.",
    "Loading extra polygons for your viewing pleasure...",
    "Tank fact #42: Most tanks don't actually float. Find out for yourself!",
    "If you're reading this, you could be capturing the objective instead.",
    "Shoot first, ask questions while reloading.",
    "Tank go forward, tank go backward, tank go boom.",
    "Gun depression? I think you mean emotional depression after missing that shot.",
    "The grind builds character... and carpal tunnel.",
    "Remember, it's not spawn camping if you call it 'tactical zone control'.",
    "Due to budget cuts, your respawn timer has been extended indefinitely.",
    "Legends say if you spin your turret fast enough, you can take off like a helicopter.",
    "Who needs therapy when you have a 38cm bomb launcher?",
    "\"Gullible\" is a code you can use.",
    "Over Top Attack (OTA) ATGMs do not need to directly hit tanks to deal damage.",
    "HEAT, HE, and HESH shells can all deal damage with near hits to the ground.",
    "Wheeled hulls tend to be faster, but handle worse than tracked ones at high speed.",
    "APHE shells can still deal a small amount of explosive damage upon a non-penetration.",
    "Make sure to change your ammo count before spawning, high amounts of ammo can get you killed!",
    "Blowout ammo racks will not ammo rack your tank upon being destroyed, but will remove all of the ammo from that rack.",
    "Active Protection Systems (APS) only work against shells that will directly hit you.",
    "Make sure to inspect the armour of a vehicle before using it, tanks have varied and intricate armour layouts!",
    "Scouting (V key) can provide invaluable information about enemy locations.",
    "Weapon Systems are turrets that already come with a gun pre-installed, no need to buy one!",
    "Turretless tanks are any tank where you can only mount a gun (this includes some hulls that have a fully rotatable turret by default though!)",
    "Stars, sometimes referred to as \"tokens\", can be used to purchase old daily reward parts or decors from previous months.",
    "Pay attention! Always make sure to check your map and your surroundings, it could tell you important information.",
    "Higher penetration doesn't always mean better, sometimes a lower penetration round can require more careful aiming, but reward you with more destructive power.",
    "Turrets with clips will always take priority over guns with clips.",
    "Higher tier vehicles will typically offer great protection against HEAT, HE, or HESH rounds.",
    "A larger reload multiplier is needed to more efficiently reload a big gun compared to a small gun.",
    "The 106mm Recoilless Rifle has a 12.7mm ranging rifle that has the same velocity as the main gun, and can be used to find range without a rangefinder.",
    "The more damaged your radiator is, the more likely it is that a hit to the engine will catch fire.",
    "The Centaur Cromwell was the first tank ever made for tanmk game.",
    "The Renault FT-17 is the oldest tank in the game, first being made in 1917!",
    "The XM800T is a predecessor to the infamous Bradley IFV.",
    "The AMX-50 and Lorraine 40t hull both use the same T.O.A. 100 turret, called Lorraine 40t in game.",
    "The Cottage is modeled after the ISU-152-1 in game.",
    "The 2S7 Pion has the largest currently in service gun on a tracked vehicle.",
    "The IS-3 is a very small tank, even compared to medium tanks of the time.",
    "The B1 Centauro completely stripped down is amphibious!",
    "The M1128 Stryker MGS in initial production had a monochromatic TV display for the commander, not even a CITV.",
    "The KPz-70 and Strv 103A/C are capable of operating with just one crew member.",
    "The newest vehicle in game is the T-90M, being first designed in 2016.",
    "The 2A82-1M is one of the largest guns ever put on a tank by weight and size, but is still a 125mm gun.",
    "The IS-7 is a design from 1945, making it even older than some M26 Pershing upgrades.",
    "Be sure to check the stats of a part before you buy it, Joe doesn't do refunds!",
    "You can press RMB to rangefind enemy tanks.",
    "Does your tank have an ATGM or rocket launcher? You can fire it by pressing R!",
    "Need to deploy your smoke grenades? Press G.",
    "Blueprint parts are usually better than those found in Joe's Shack.",
    "Some blueprint parts may need a certain part from Joe's Shack before you can purchase them. Watch for red numbers!",
    "Losing a loader hurts, tanks with autoloaders don't care about that.",
    "Reload multiplier affects how fast certain turrets can reload certain guns.",
    "Having a hard time with a certain map? Memorize it in a custom server!",
    "The higher a guns caliber, the more its reload is negatively affected by low reload multiplier",
    "Radar can be useful for spotting targets for yourself just as much as your teammates.",
    "Just because a tank doesn't have any armor doesn't mean it isn't dangerous.",
    "Medium tanks are solid all-rounders that can do almost everything decently.",
    "Heavy tanks are great at taking fire for their team while staying alive.",
    "TDs excel at using larger guns and striking the enemy from range.",
    "Light tanks are good at scouting and tend to be the fastest in the game.",
    "Don't forget to do your dailies, you get rewards for each one completed!",
    "Tokens you earn from the calendar can be used to buy daily rewards or sets from prior months.",
    "Flipped? Don't worry, your tank will flip back over after a few seconds.",
    "Damaged parts perform far worse than undamaged ones, fix any damage you take!",
    "Tank damaged? Hold F to start the repair process, hold F again if you need to cancel it.",
    "Your crew take damage if your tank is submerged in water, no submarining!",
    "Hulls are affected by weight. Light hulls are prone to flipping if overloaded.",
    "Traverse angles can be limited by large guns in small turrets.",
    "Some turrets have magazine reloading, and can fire their guns much faster than others!",
    "Magazine turrets have extremely long reloads once they're empty, make sure you're ready for the downtime!",
    "Out of ammo? You can get more from friendly caps or reload zones by your spawns!",
    "You'll have to bring lower tier parts if you want to downtier higher tier ones, too.",
    "Guns affect tier weight the most, hulls affect it the least.",
    "Velocity is important, travel time can make the difference between a hit or a miss!",
    "CE ammo generally travels slower than AP ammo.",
    "The votekick is a sacred power, use it wisely.",
    "Remember to play fair, and don't be a poor sport.",
    "If a tank has blowout racks, it can survive those racks being detonated!",
    "Blowout racks can't be refilled once they're detonated, you may be out of ammo.",
    "Shooting the gun of an enemy tank is always a valid strategy.",
    "A tank with its tracks shot out isn't going anywhere anytime soon.",
    "Hull aim can allow your tank to shoot much lower or higher than it could normally!",
    "Can't turn your turret fast enough? Consider traversing your hull too.",
    "Absolutely stuck and unable to do anything? Hold J to abandon your tank and respawn.",
    "Never J out until you've exhausted all other options.",
    "A stabilizer eliminates gun drift and allows you to fire accurately on the move, even at full speed!",
    "An unstabilized tank usually needs to slow down or stop to accurately fire at an enemy, especially over rough terrain.",
    "Armor, speed, firepower, the three core focuses to make a build around.",
    "Sometimes your team doesn't need another bootleg arty, what it needs is a medium tank.",
    "Remember, if you're playing a light you can probably be MG'd, be careful who you're fighting!",
    "Putting the 183MM on the Humvee is a bad idea.",
    "Some vehicles are amphibious and can traverse bodies of water. Not all of them, though!",
    "A lot of tracked hulls have neutral traverse, wheeled hulls tend to lack this.",
    "Double tap ALT and click on the map with your cursor to ping a spot for your teammates.",
    "Pay attention to map pings!",
}
local u205 = os.clock()
local LocalPlayer = game.Players.LocalPlayer
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local LoadingGui = game.ReplicatedFirst.LoadingGui
LoadingGui.Background.GamepadIcon.Visible = false

if LoadingGui then
    LoadingGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    ReplicatedFirst:RemoveDefaultLoadingScreen()
end

LoadingGui.Enabled = true
local u229 = false

local function dismissLoadingScreen() -- Line: 214; upvalues: u229 (ref), LocalPlayer (val), TweenService (val)
    local v1

    if u229 then
        return
    end

    u229 = true
    _G._loaded = true

    if not LocalPlayer.PlayerGui:FindFirstChild("LoadingGui") then
        return
    end

    local _next = next
    local Descendants, Descendants_2 = LocalPlayer.PlayerGui.LoadingGui:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if v:IsA("ImageLabel") then
            v1 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0)
            TweenService:Create(
                v,
                v1,
                {BackgroundTransparency = 1, ImageTransparency = 1}
            ):Play()
        elseif v:IsA("Frame") then
            v1 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0)
            TweenService:Create(
                v,
                v1,
                {BackgroundTransparency = 1}
            ):Play()
        elseif v:IsA("TextLabel") or v:IsA("TextButton") then
            v1 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0)
            TweenService:Create(
                v,
                v1,
                {BackgroundTransparency = 1, TextTransparency = 1, TextStrokeTransparency = 1}
            ):Play()
        elseif v:IsA("CanvasGroup") then
            v1 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0)
            TweenService:Create(
                v,
                v1,
                {GroupTransparency = 1}
            ):Play()
        elseif v:IsA("UIStroke") then
            v1 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0)
            TweenService:Create(
                v,
                v1,
                {Transparency = 1}
            ):Play()
        end
    end

    task.wait(1)

    if LocalPlayer.PlayerGui:FindFirstChild("LoadingGui") then
        LocalPlayer.PlayerGui.LoadingGui:Destroy()
    end
end

local v1 = (LocalPlayer.PlayerGui:WaitForChild("LoadingGui")):WaitForChild("Background")
local Loading = v1:FindFirstChild("Loading")

if Loading then
    Loading.Text = "Loading..."
end

local Bar = v1:FindFirstChild("Bar")
v1 = Bar and Bar:FindFirstChild("ProgressCont")

if v1 then
    v1.Visible = false
end

task.defer(function() -- Line: 256; upvalues: LocalPlayer (val), u18 (val), TweenService (val)
    local v1

    while LocalPlayer.PlayerGui:FindFirstChild("LoadingGui") do
        if not LocalPlayer.PlayerGui.LoadingGui.Parent then
            break
        end

        v1 = math.random(1, #u18)
        table.remove(u18, v1)

        TweenService:Create(
            LocalPlayer.PlayerGui.LoadingGui.Background.Hints,
            TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
            {TextTransparency = 0.1, TextStrokeTransparency = 0.5}
        ):Play()

        task.wait(4)

        if not LocalPlayer.PlayerGui:FindFirstChild("LoadingGui") then
            break
        end

        TweenService:Create(
            LocalPlayer.PlayerGui.LoadingGui.Background.Hints,
            TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
            {TextTransparency = 1, TextStrokeTransparency = 1}
        ):Play()

        task.wait(0.5)

        if not LocalPlayer.PlayerGui:FindFirstChild("LoadingGui") then
            break
        end

        LocalPlayer.PlayerGui.LoadingGui.Background.Hints.Text = u18[v1]
    end
end)

local u274 = 0
local BGS = LocalPlayer.PlayerGui.LoadingGui.Background.BGS
local u280 = Random.new()
local u281 = {}

for k, v in pairs(BGS:GetChildren()) do
    if tonumber(v.Name) then
        table.insert(u281, (tonumber(v.Name)))
    end
end

local u297 = #u281
local u299 = u274

task.defer(function()
    -- Line: 295
    -- upvalues: LocalPlayer (val), u297 (val), u274 (ref), u281 (val), u299 (ref), u280 (val), TweenService (val)
    -- upvalues: BGS (val)
    local v1, v2, v3, v4

    while LocalPlayer.PlayerGui:FindFirstChild("LoadingGui") do
        if not LocalPlayer.PlayerGui.LoadingGui.Parent then
            break
        end

        task.wait(4)

        if not LocalPlayer.PlayerGui:FindFirstChild("LoadingGui") then
            break
        end

        if not (u297 <= 1) then
            v1 = {}

            for i, v in ipairs(u281) do
                if v ~= u299 then
                    table.insert(v1, v)
                end
            end

            u274 = v1[u280:NextInteger(1, #v1)]
        else
            u274 = u281[1] or 0
        end

        u299 = u274

        if u274 == 0 then
            TweenService:Create(
                LocalPlayer.PlayerGui.LoadingGui.Background.BG,
                TweenInfo.new(2.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                {ImageTransparency = 0}
            ):Play()

            for k2, j in pairs(BGS:GetChildren()) do
                v4 = TweenInfo.new(2.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
                TweenService:Create(
                    j,
                    v4,
                    {ImageTransparency = 1}
                ):Play()
            end
        elseif not BGS:FindFirstChild((tostring(u274))) then
            v2 = u274
            warn("couldnt find " .. tostring(v2))
        else
            TweenService:Create(
                LocalPlayer.PlayerGui.LoadingGui.Background.BG,
                TweenInfo.new(2.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                {ImageTransparency = 1}
            ):Play()

            for k, i2 in pairs(BGS:GetChildren()) do
                v3 = u274

                if i2.Name == tostring(v3) then
                    v4 = TweenInfo.new(2.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
                    TweenService:Create(
                        i2,
                        v4,
                        {ImageTransparency = 0}
                    ):Play()
                else
                    v4 = TweenInfo.new(2.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
                    TweenService:Create(
                        i2,
                        v4,
                        {ImageTransparency = 1}
                    ):Play()
                end
            end
        end
    end
end)

task.spawn(function() -- Line: 342; upvalues: u205 (val), dismissLoadingScreen (val)
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end

    local v1 = 1 - (os.clock() - u205)

    if v1 > 0 then
        task.wait(v1)
    end

    dismissLoadingScreen()
end)