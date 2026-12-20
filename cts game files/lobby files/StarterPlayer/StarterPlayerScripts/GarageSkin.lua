-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageSkin
-- Decompile time: 14.44 ms

local Players = game:GetService("Players")
local Theme = require(script:WaitForChild("Theme"))
local Skin = require(script:WaitForChild("Skin"))
local LoadoutPanel = require(script:WaitForChild("LoadoutPanel"))
local Home = require(script:WaitForChild("Home"))
local Loadout = require(script:WaitForChild("Loadout"))
local Menus = require(script:WaitForChild("Menus"))
local Customise = require(script:WaitForChild("Customise"))
local Dealer = require(script:WaitForChild("Dealer"))
local Inventory = require(script:WaitForChild("Inventory"))
local Play = require(script:WaitForChild("Play"))
local u80 = Players.LocalPlayer:WaitForChild("PlayerGui")
shared.refreshGarageUI = Skin.refreshAll
local u83 = {}
local v1 = {name = "menus", mod = {roots = Menus.garageRoots, apply = Menus.garage}, roots = {}}
local v2 = {
    name = "changelogs",
    mod = {roots = Menus.changelogsRoots, apply = Menus.changelogs},
    roots = {},
}
local v3 = {name = "help", mod = {roots = Menus.helpRoots, apply = Menus.help}, roots = {}}
u83[1] = {name = "home", mod = Home, roots = {}}
u83[2] = {name = "loadout", mod = Loadout, roots = {}}
u83[3] = v1
u83[4] = v2
u83[5] = v3
u83[6] = {name = "customise", mod = Customise, roots = {}}
u83[7] = {name = "dealer", mod = Dealer, roots = {}}
u83[8] = {name = "inventory", mod = Inventory, roots = {}}
u83[9] = {name = "play", mod = Play, roots = {}}
local u111 = {on = false}
local u112 = false

local function remarquee() -- Line: 35; upvalues: u112 (ref)
    if u112 then
        return
    end

    u112 = true
    task.delay(
        0.2,
        function() -- Line: 40; upvalues: u112 (upval)
            u112 = false
            local AutoMarquee = script.Parent:FindFirstChild("AutoMarquee")

            if not AutoMarquee then
                return
            end

            local success, err = pcall(require, AutoMarquee)

            if success and type(err) == "table" and err.stop and err.start then
                err.stop()
                err.start()
            end
        end
    )
end

local function currentCard() -- Line: 54; upvalues: u80 (val)
    local TopBar = u80:FindFirstChild("TopBar")
    return TopBar and TopBar:FindFirstChild("statcard")
end

local function rootsChanged(a1) -- Line: 59; upvalues: u80 (val)
    local v1 = a1.mod.roots(u80)

    for i = 1, (math.max(#v1, #a1.roots)) do
        if v1[i] ~= a1.roots[i] then
            return true
        end
    end

    return false
end

local function teardownPage(a1) -- Line: 69; upvalues: u112 (ref)
    if a1.skin then
        a1.skin:revert()

        a1.skin = nil

        if not u112 then
            u112 = true
            task.delay(
                0.2,
                function() -- Line: 40; upvalues: u112 (upval)
                    u112 = false
                    local AutoMarquee = script.Parent:FindFirstChild("AutoMarquee")

                    if not AutoMarquee then
                        return
                    end

                    local success, err = pcall(require, AutoMarquee)

                    if success and type(err) == "table" and err.stop and err.start then
                        err.stop()
                        err.start()
                    end
                end
            )
        end
    end

    a1.roots = {}
end

local function ensurePage(a1) -- Line: 78; upvalues: rootsChanged (val), u112 (ref), u80 (val), Skin (val)
    if a1.skin and rootsChanged(a1) then
        if a1.skin then
            a1.skin:revert()

            a1.skin = nil

            if not u112 then
                u112 = true
                task.delay(
                    0.2,
                    function() -- Line: 40; upvalues: u112 (upval)
                        u112 = false
                        local AutoMarquee = script.Parent:FindFirstChild("AutoMarquee")

                        if not AutoMarquee then
                            return
                        end

                        local success, err = pcall(require, AutoMarquee)

                        if success and type(err) == "table" and err.stop and err.start then
                            err.stop()
                            err.start()
                        end
                    end
                )
            end
        end

        a1.roots = {}
    end

    if a1.skin then
        return
    end

    local v1 = a1.mod.roots(u80)

    for i, j in v1 do
        if not j then
            return
        end
    end

    a1.roots = v1
    a1.skin = Skin.new()
    local success, err = pcall(a1.mod.apply, a1.skin, u80)

    if not success then
        warn("[GarageSkin] " .. a1.name .. ": " .. tostring(err))
    end

    local skin = a1.skin
    task.delay(
        0.25,
        function() -- Line: 98; upvalues: a1 (val), skin (val)
            if a1.skin == skin then
                skin:repaint()
            end
        end
    )

    if u112 then
        return
    end

    u112 = true
    task.delay(
        0.2,
        function() -- Line: 40; upvalues: u112 (upval)
            u112 = false
            local AutoMarquee = script.Parent:FindFirstChild("AutoMarquee")

            if not AutoMarquee then
                return
            end

            local success, err = pcall(require, AutoMarquee)

            if success and type(err) == "table" and err.stop and err.start then
                err.stop()
                err.start()
            end
        end
    )
end

local function dropPanels() -- Line: 106; upvalues: u111 (val)
    if u111.presets then
        u111.presets:destroy()

        u111.presets = nil
    end
end

local function teardown() -- Line: 113; upvalues: u111 (val), u83 (val), u112 (ref)
    if u111.presets then
        u111.presets:destroy()

        u111.presets = nil
    end

    local v1 = nil
    local v2 = nil

    for i, j in u83, v1, v2 do
        if j.skin then
            j.skin:revert()

            j.skin = nil

            if not u112 then
                u112 = true
                task.delay(
                    0.2,
                    function() -- Line: 40; upvalues: u112 (upval)
                        u112 = false
                        local AutoMarquee = script.Parent:FindFirstChild("AutoMarquee")

                        if not AutoMarquee then
                            return
                        end

                        local success, err = pcall(require, AutoMarquee)

                        if success and type(err) == "table" and err.stop and err.start then
                            err.stop()
                            err.start()
                        end
                    end
                )
            end
        end

        j.roots = {}
    end
end

local function ensure()
    -- Line: 120
    -- upvalues: u111 (val), u83 (val), u112 (ref), ensurePage (val), u80 (val), LoadoutPanel (val)
    if not u111.on then
        if u111.presets then
            u111.presets:destroy()

            u111.presets = nil
        end

        local v1 = nil
        local v2 = nil

        for k, n in u83, v1, v2 do
            if n.skin then
                n.skin:revert()

                n.skin = nil

                if not u112 then
                    u112 = true
                    task.delay(
                        0.2,
                        function() -- Line: 40; upvalues: u112 (upval)
                            u112 = false
                            local AutoMarquee = script.Parent:FindFirstChild("AutoMarquee")

                            if not AutoMarquee then
                                return
                            end

                            local success, err = pcall(require, AutoMarquee)

                            if success and type(err) == "table" and err.stop and err.start then
                                err.stop()
                                err.start()
                            end
                        end
                    )
                end
            end

            n.roots = {}
        end

        return
    end

    for i, j in u83 do
        ensurePage(j)
    end

    local TopBar = u80:FindFirstChild("TopBar")
    local v3 = TopBar and TopBar:FindFirstChild("statcard")

    if u111.presets then
        if u111.presets.card ~= v3 then
            if u111.presets then
                u111.presets:destroy()

                u111.presets = nil
            end
        elseif not u111.presets.card.Parent and u111.presets then
            u111.presets:destroy()

            u111.presets = nil
        end
    end

    if v3 and not u111.presets then
        u111.presets = LoadoutPanel.new(v3)
    end
end

;(workspace:GetAttributeChangedSignal(Theme.attribute)):Connect(function()
    -- Line: 137
    -- upvalues: u111 (val), Theme (val), ensure (val)
    u111.on = workspace:GetAttribute(Theme.attribute) == true
    ensure()
end)

task.spawn(function() -- Line: 144; upvalues: ensure (val), u83 (val)
    local v1 = 0

    while true do
        ensure()

        v1 = v1 + 1

        if v1 % 15 == 0 then
            for i, j in u83 do
                if j.skin then
                    j.skin:sweep()
                end
            end
        end

        task.wait(1)
    end
end)

u111.on = workspace:GetAttribute(Theme.attribute) == true
ensure()