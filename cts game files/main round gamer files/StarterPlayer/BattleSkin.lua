-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.BattleSkin
-- Decompile time: 10.88 ms

local err, success
local Players = game:GetService("Players")
local Skin = require(script:WaitForChild("Skin"))
local u92 = Players.LocalPlayer:WaitForChild("PlayerGui")
local u94 = {}

for i, j in script:GetChildren() do
    if j:IsA("ModuleScript") and j.Name ~= "Skin" and j.Name ~= "Theme" then
        success, err = pcall(require, j)

        if not success or type(err) ~= "table" or not err.roots then
            if not success then
                warn("[BattleSkin] " .. j.Name .. ": " .. tostring(err))
            end
        elseif err.apply then
            table.insert(
                u94,
                {name = j.Name, mod = err, roots = {}}
            )
        elseif not success then
            warn("[BattleSkin] " .. j.Name .. ": " .. tostring(err))
        end
    end
end

table.sort(
    u94,
    function(a1, a2) -- Line: 21
        local v1 = false

        if a1.name ~= "Fade" then
            v1 = a2.name == "Fade"
        end

        return v1
    end
)

shared.refreshUIOpacity = Skin.refreshAll

local function rootsChanged(a1) -- Line: 27; upvalues: u92 (val)
    local v1 = a1.mod.roots(u92)

    for i = 1, (math.max(#v1, #a1.roots)) do
        if v1[i] ~= a1.roots[i] then
            return true
        end
    end

    return false
end

local function teardownPage(a1) -- Line: 37
    if a1.skin then
        a1.skin:revert()

        a1.skin = nil
    end

    a1.roots = {}
end

local function ensurePage(a1) -- Line: 45; upvalues: rootsChanged (val), u92 (val), Skin (val)
    if a1.skin and rootsChanged(a1) then
        if a1.skin then
            a1.skin:revert()

            a1.skin = nil
        end

        a1.roots = {}
    end

    if a1.skin then
        return
    end

    local v1 = a1.mod.roots(u92)

    if #v1 == 0 then
        return
    end

    for i, j in v1 do
        if not j then
            return
        end
    end

    a1.roots = v1
    a1.skin = Skin.new()
    local success, err = pcall(a1.mod.apply, a1.skin, u92)

    if not success then
        warn("[BattleSkin] " .. a1.name .. ": " .. tostring(err))
    end

    local skin = a1.skin
    task.delay(
        0.25,
        function() -- Line: 68; upvalues: a1 (val), skin (val)
            if a1.skin == skin then
                skin:repaint()
            end
        end
    )
end

local function on() -- Line: 75
    return workspace:GetAttribute("battle_skin") ~= false
end

local function ensure() -- Line: 79; upvalues: u94 (val), ensurePage (val)
    local v1 = nil
    local v2 = nil

    for i, j in u94, v1, v2 do
        if not (workspace:GetAttribute("battle_skin") ~= false) then
            if j.skin then
                j.skin:revert()

                j.skin = nil
            end

            j.roots = {}
        else
            ensurePage(j)
        end
    end
end

;(workspace:GetAttributeChangedSignal("battle_skin")):Connect(ensure)

task.spawn(function() -- Line: 91; upvalues: ensure (val), u94 (val)
    local v1 = 0

    while true do
        ensure()

        v1 = v1 + 1

        if v1 % 15 == 0 then
            for i, j in u94 do
                if j.skin then
                    j.skin:sweep()
                end
            end
        end

        task.wait(1)
    end
end)