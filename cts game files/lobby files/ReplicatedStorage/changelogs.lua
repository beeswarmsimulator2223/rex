-- Script path: game:GetService("ReplicatedStorage").changelogs
-- Decompile time: 8.66 ms

local RunService = game:GetService("RunService")
local ChangelogsRemote = game:GetService("ReplicatedStorage"):WaitForChild("ChangelogsRemote", 10)
local u15 = {}
u15.color_ref = {
    majorupdate = Color3.fromRGB(255, 67, 61),
    bugfix = Color3.fromRGB(123, 255, 182),
    modulechange = Color3.fromRGB(255, 187, 131),
    update = Color3.fromRGB(97, 155, 255),
}
u15.order = {
    "hold the line",
    "refit",
    "refit patch",
    "driving patch",
    "loadouts",
    "secondary mounts",
    "gun spawn patch",
    "gun jam patch",
    "quality patch",
    "armour patch",
}
u15.logs = {
    ["hold the line"] = {
        pageheader = "[MAJOR UPDATE] // HOLD THE LINE",
        color = u15.color_ref.majorupdate,
        pageoptinfo = {header = "[MAJOR UPDATE] HOLD THE LINE", date = "Aug. 1st, 2026"},
        theme = {
            headers = Color3.fromRGB(47, 35, 35),
            imageshadows = Color3.fromRGB(80, 0, 0),
        },
        contents = {
            "rbxassetid://138974282793428",
            "rbxassetid://116481131390922",
            "rbxassetid://92213274170408",
            "rbxassetid://123319844059786",
            "rbxassetid://94113891116253",
            "rbxassetid://107617470620053",
            "rbxassetid://104616291387570",
        },
    },
    refit = {
        pageheader = "[UPDATE] // REFIT",
        color = u15.color_ref.update,
        pageoptinfo = {header = "[UPDATE] REFIT", date = "Oct. 24th, 2026"},
        contents = {
            {
                {
                    header = "New Settings",
                    points = {
                        "Light Mode",
                        "Light Mode Intensity",
                        "Theme Colour",
                        "UI Opacity",
                        "Garage Scale",
                        "Radar Scale",
                        "Killfeed Scale",
                        "Wave Info Scale (PvE)",
                        "Radar Buttons position",
                        "Compact Mode",
                        "Keybind Labels",
                        "Combine Timers for repairs",
                        "Spawn Screen Camera (Orbit or Room)",
                        "Detachable buttons in Button Layout (mobile)",
                    },
                },
                {
                    header = "Settings Menu",
                    points = {
                        "HUD and UI settings moved to the MAIN tab",
                        "Keybinds list got a new look and now works with controllers",
                        "Fixed settings sometimes not saving after teleporting or rejoining",
                    },
                },
                {
                    header = "HUD",
                    points = {
                        "<b>Reworked vehicle viewport</b> with module and crew icons around your X-ray",
                        "<b>New killfeed</b>",
                        "Redesigned notifications",
                        "Redesigned vote kick menu",
                        "Ready rack ammo and refill progress now show on the HUD",
                        "Radar buttons moved next to the radar",
                        "Compass is smaller and easier to read",
                        "You can now hide the bottom bar, Minus by default",
                        "Hit camera loads faster",
                    },
                },
            },
            {
                {
                    header = "Battles",
                    points = {
                        "<b>New killcam</b> that replays the shot that killed you, with who fired it, their vehicle and shell, and an X-ray of the damage it did",
                        "End of match podium now uses your equipped emote",
                    },
                },
                {
                    header = "PvE",
                    points = {
                        "<b>New wave panel</b>",
                        "Fixed map music and the music button not working",
                        "Fixed enemies sometimes spawning at the wrong tier",
                    },
                },
                {
                    header = "Custom Servers",
                    points = {
                        "You can now ban modules in your custom server",
                        "New custom server settings panel",
                    },
                },
                {
                    header = "Spawn Screen",
                    points = {
                        "<b>New Customise room</b> for your colour, camo and decor",
                        "You can now buy decor in battles and PvE",
                        "Ammo and colour options moved under your slots",
                        "Helicopter loadouts can now be changed from the spawn screen",
                        "Fixed slot cards showing the wrong tier for downtiered setups",
                    },
                },
                {
                    header = "Garage",
                    points = {
                        "<b>Garage UI refresh</b> for the top bar, stat card, slots, Customise and dealer",
                        "You can now copy and swap slots, even between lineups",
                        "Randomize is a lot faster",
                        "Turret and hull stats now show Ready Rack info",
                        "Reworked the helicopter LOADOUT tab",
                        "Placing decor on phones is a lot easier",
                        "Fixed Randomize sometimes changing parts you left unticked",
                    },
                },
            },
            {
                {
                    header = "Quid Shop",
                    points = {
                        "You can now buy Quid in battles and PvE",
                        "Boosters bought mid-match work right away without rejoining",
                        "You now get a notification when someone gifts you Quid during a match",
                    },
                },
                {
                    header = "Tutorial",
                    points = {"Tutorial updated for the new HUD", "Fixed the target tank not spawning"},
                },
                {
                    header = "Bug Fixes",
                    points = {
                        "Fixed Quid gifts not going through for some players",
                        "Fixed some prompts being way too tall",
                        "Fixed Customise and Inventory sometimes not closing",
                        "Fixed Button Layout not opening after a test drive",
                        "Fixed decor rotation sometimes skipping a step",
                        "Fixed flipped tanks taking way too long to get back up",
                        "Fixed the extinguish progress circle sometimes not showing",
                        "Fixed ready racks sometimes not refilling after a respawn",
                        "Fixed getting stuck on a black screen after spawning between rounds",
                        "Fixed several memory leaks",
                    },
                },
            },
        },
    },
    ["refit patch"] = {
        pageheader = "[BUG FIX] // REFIT PATCH",
        color = u15.color_ref.bugfix,
        pageoptinfo = {header = "[BUG FIX] REFIT PATCH", date = "Oct. 24th, 2026"},
        contents = {
            {
                {
                    header = "New Settings",
                    points = {
                        "Leaderboard Scale",
                        "Leaderboard Opacity, separate from UI Opacity",
                        "Killcam on or off (battles)",
                    },
                },
                {
                    header = "Spawn Screen",
                    points = {
                        "<b>Spectate moved to the bottom bar</b>, with buttons to switch between players",
                        "Search bar for colours, camos and decor in the Customise room",
                        "Redesigned the last round bonus card so it no longer covers the Deploy button",
                        "Return to Garage now fills up as you hold it",
                    },
                },
                {
                    header = "Custom Servers",
                    points = {
                        "Decor you place in custom servers now saves",
                        "Kill and round rewards no longer show in custom servers, since they never saved there",
                        "The Custom Room panel can now be collapsed, and no longer shows over the podium or the Customise room",
                    },
                },
                {
                    header = "Performance",
                    points = {"Improved performance in battles and PvE, mostly in busy servers"},
                },
                {
                    header = "Bug Fixes",
                    points = {
                        "Fixed the Type 75 MLRS not being able to fire",
                        "Fixed PvE challenges failing to start from the garage",
                        "Fixed UI Opacity not applying to the vote kick menu",
                        "Fixed duplicate buttons sometimes showing in the top bar after a killcam",
                        "Fixed the respawn timer not showing under Wiped Out",
                        "Fixed the APS ring sometimes sitting off centre in the vehicle viewport",
                        "Fixed the screen staying blurry on the end of match podium if the round ended while using thermals",
                    },
                },
            },
        },
    },
    ["driving patch"] = {
        pageheader = "[BUG FIX] // DRIVING PATCH",
        color = u15.color_ref.bugfix,
        pageoptinfo = {header = "[BUG FIX] DRIVING PATCH", date = "Nov. 3rd, 2026"},
        contents = {
            {
                {
                    header = "Driving",
                    points = {
                        "<b>Vehicles now drive the same at any frame rate</b>, from 10 to 240 fps",
                        "Fixed wheeled vehicles sliding, drifting or spinning out in turns on lower frame rates",
                        "Fixed vehicles losing grip, and accelerating or braking differently, on lower frame rates",
                        "<b>Mobile driving is now analog</b>: the thumbstick gives partial throttle and steering instead of all or nothing",
                        "Fixed vehicle suspension collapsing in the garage",
                    },
                },
                {
                    header = "Inbox",
                    points = {
                        "<b>New Inbox</b>: the mail button on the top bar opens your mail and these changelogs",
                        "Claim Yen, Quid, Tokens, crates and materials sent to you by mail",
                        "Hold Delete or Delete Read for 2 seconds to delete mail",
                        "Inbox buttons have sounds, and claiming plays the purchase sound",
                        "<b>Open</b> on a new mail notice takes you straight to that mail",
                    },
                },
                {
                    header = "Garage",
                    points = {
                        "<b>New warning</b> when your gun might have collision issues with your hull: it shows when the gun would hit your hull aiming straight ahead or to the side",
                    },
                },
            },
        },
    },
    loadouts = {
        pageheader = "[UPDATE] // LOADOUTS",
        color = u15.color_ref.update,
        pageoptinfo = {header = "[UPDATE] LOADOUTS", date = "Nov. 3rd, 2026"},
        contents = {
            {
                {
                    header = "Loadouts",
                    points = {
                        "<b>Weapon stats card</b> when you select a weapon",
                        "Weapon selection menu is now wider and stays open",
                    },
                },
            },
        },
    },
    ["secondary mounts"] = {
        pageheader = "[UPDATE] // SECONDARY MOUNTS",
        color = u15.color_ref.update,
        pageoptinfo = {header = "[UPDATE] SECONDARY MOUNTS", date = "Nov. 4th, 2026"},
        contents = {
            {
                {
                    header = "Secondary weapons",
                    points = {
                        "<b>Machine guns, remote weapon stations, sponsons and secondary turrets now turn at set speeds</b> by caliber, instead of all turning at about the same speed",
                        "7.62 mm mounts are the fastest and .50 cal a little slower. Bigger guns turn much slower, the biggest at 5 degrees per second across and 2 up and down",
                        "Some mounts use their real speeds, like the M3 Lee sponson gun and the T-35 secondary turrets",
                        "Secondary turrets on other tanks, like the O-I and T-100, now turn about as slowly as the ones on the T-35",
                        "Mounts on stabilised vehicles stay on target while you move. On other vehicles they get carried along and catch up at their own speed",
                        "Fixed secondary guns swinging the wrong way when your turret starts turning",
                    },
                },
            },
        },
    },
    ["gun spawn patch"] = {
        pageheader = "[BUG FIX] // GUN SPAWN PATCH",
        color = u15.color_ref.bugfix,
        pageoptinfo = {header = "[BUG FIX] GUN SPAWN PATCH", date = "Nov. 5th, 2026"},
        contents = {
            {
                {
                    header = "Spawning",
                    points = {
                        "<b>Fixed main guns sometimes spawning below the turret and getting stuck in the hull</b>: the barrel started inside the tank at every spawn and had to push its way out",
                        "Guns now appear in place from the first frame, in battles, PvE, test drives and the garage",
                    },
                },
            },
        },
    },
    ["gun jam patch"] = {
        pageheader = "[BUG FIX] // GUN JAM PATCH",
        color = u15.color_ref.bugfix,
        pageoptinfo = {header = "[BUG FIX] GUN JAM PATCH", date = "Nov. 7th, 2026"},
        contents = {
            {
                {
                    header = "Guns",
                    points = {
                        "<b>A gun that jams in the hull now frees itself</b>: if the barrel gets knocked off its recoil slide, it goes back into place in about a second, at the nearest angle that clears the hull",
                    },
                },
            },
        },
    },
    ["quality patch"] = {
        pageheader = "[BUG FIX] // QUALITY PATCH",
        color = u15.color_ref.bugfix,
        pageoptinfo = {header = "[BUG FIX] QUALITY PATCH", date = "Nov. 12th, 2026"},
        contents = {
            {
                {
                    header = "Drones",
                    points = {"Zooming in while flying a drone no longer makes your tank's turret vanish"},
                },
                {
                    header = "Spawning",
                    points = {
                        "<b>You now spawn where you picked</b>: if that spawn point is completely full, you'll be sent to the closest one with room, and you'll get a message saying so",
                        "It's easier to tell which spawn point you've picked on the map",
                    },
                },
                {
                    header = "Clans",
                    points = {
                        "<b>Fixed some clans not being able to save any changes</b>",
                        "Clan descriptions are now optional",
                        "Clan level requirements have an improved limit range",
                    },
                },
                {
                    header = "Custom Servers",
                    points = {
                        "Tripod MG42/59 recoil has been added back, in custom servers only",
                        "Broken Arrow is no longer in the map list when creating a custom server",
                    },
                },
            },
        },
    },
    ["armour patch"] = {
        pageheader = "[BUG FIX] // ARMOUR PATCH",
        color = u15.color_ref.bugfix,
        pageoptinfo = {header = "[BUG FIX] ARMOUR PATCH", date = "Dec. 16th, 2026"},
        contents = {
            {
                {
                    header = "Armour",
                    points = {
                        "<b>Machine guns no longer go through thick armour</b>: small rounds could sometimes pass through ERA blocks and armour pieces that only a main gun can get through",
                    },
                },
            },
        },
    },
}
local u293 = nil
local u294 = {}

function u15.list() -- Line: 455; upvalues: u15 (val)
    local v1, v2
    local v3 = {}

    for i = #u15.order, 1, -1 do
        v1 = u15.order[i]
        v2 = u15.logs[v1]

        if v2 then
            table.insert(
                v3,
                {key = v1, log = v2}
            )
        end
    end

    return v3
end

function u15.getchangelogs() -- Line: 470; upvalues: RunService (val), u15 (val), u293 (ref), ChangelogsRemote (val)
    if not RunService:IsClient() then
        return u15.list(), {}
    end

    if u293 == nil and ChangelogsRemote then
        local err, success

        for i = 1, 10 do
            success, err = pcall(ChangelogsRemote.InvokeServer, ChangelogsRemote, "get")

            if success and type(err) == "table" then
                u293 = u293 or err
                break
            end

            task.wait(1)
        end
    end

    return u15.list(), u293
end

function u15.unread() -- Line: 493; upvalues: u15 (val)
    local v1, v2 = u15.getchangelogs()
    local v3 = {}

    if not (#v1 <= 1) and v2 ~= nil then
        for i, v in ipairs(v1) do
            if not v2[v.key] then
                table.insert(v3, v)
            end
        end

        return v3
    end

    return v3
end

function u15.markasread(a1)
    -- Line: 510
    -- upvalues: RunService (val), u15 (val), u293 (ref), u294 (val), ChangelogsRemote (val)
    if RunService:IsClient() and u15.logs[a1] then
        if u293 == nil then
            u15.getchangelogs()
        end

        if u293 ~= nil and not u293[a1] then
            u293[a1] = true

            for i, v in ipairs(u294) do
                task.spawn(v)
            end

            if ChangelogsRemote then
                task.spawn(function() -- Line: 530; upvalues: ChangelogsRemote (upval), a1 (val)
                    local v1 = ChangelogsRemote
                    pcall(ChangelogsRemote.InvokeServer, v1, "read", a1)
                end)
            end
        end
    end
end

function u15.onchanged(a1) -- Line: 536; upvalues: u294 (val)
    table.insert(u294, a1)
end

return u15