-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.BattleSkin.Play
-- Decompile time: 1.45 ms

local Tabs = require(script.Parent.Tabs)
local v1 = {}
local u6 = {"Garage", "Other"}

local function menu(a1) -- Line: 7; upvalues: u6 (val)
    local play, v1
    local v2 = nil
    local v3 = nil

    for i, j in u6, v2, v3 do
        v1 = a1:FindFirstChild(j)
        play = v1 and v1:FindFirstChild("play")

        if play then
            return play
        end
    end

    return nil
end

function v1.roots(a1) -- Line: 18; upvalues: menu (val)
    return {menu(a1) or false}
end

function v1.apply(a1, a2) -- Line: 22; upvalues: menu (val), Tabs (val)
    local v1 = menu(a2)

    if v1 then
        Tabs.row(a1, v1:FindFirstChild("options"))
    end
end

return v1