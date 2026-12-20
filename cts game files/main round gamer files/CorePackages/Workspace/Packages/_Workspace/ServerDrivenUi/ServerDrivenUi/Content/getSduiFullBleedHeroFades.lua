-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.getSduiFullBleedHeroFades
-- Decompile time: 8.50 ms

local Parent = (script:FindFirstAncestor("ServerDrivenUi")).Parent
local FFlagLuaAppSduiFullBleedHeroThemeBackground = require(Parent.SharedFlags).FFlagLuaAppSduiFullBleedHeroThemeBackground
local u11 = if not FFlagLuaAppSduiFullBleedHeroThemeBackground then nil else 1

local function fadeOpacity(a1, a2) -- Line: 15; types: a1: number, a2: number
    return math.clamp(a1, 0, 1) ^ a2
end

local function buildTransparencySequence(a1) -- Line: 20; types: a1: function
    local v1
    local v2 = {}

    for i = 0, 19 do
        v1 = i / 19
        table.insert(v2, (NumberSequenceKeypoint.new(v1, 1 - (a1(v1)))))
    end

    return NumberSequence.new(v2)
end

local function resolveExponent(a1, a2) -- Line: 29; types: a1: number?, a2: number
    if a1 ~= nil and a1 == a1 and not (a1 <= 0) and a1 ~= (1 / 0) then
        return a1
    end

    return a2
end

return function(a1, a2, a3)
    -- Line: 42
    -- upvalues: FFlagLuaAppSduiFullBleedHeroThemeBackground (val), u11 (val), buildTransparencySequence (val)
    -- types: a1: number?, a2: number?, a3: number?
    local u21, v1
    local u4 = if a1 == nil then
        2.5
    else
        if a1 ~= a1 then 2.5 else if a1 <= 0 then 2.5 else if a1 ~= (1 / 0) then a1 else 2.5
    local u9 = if a2 == nil then
        1.5
    else
        if a2 ~= a2 then 1.5 else if a2 <= 0 then 1.5 else if a2 ~= (1 / 0) then a2 else 1.5

    if not FFlagLuaAppSduiFullBleedHeroThemeBackground then
        u21 = nil
    else
        v1 = u11
        u21 = if a3 == nil then
            v1
        else
            if a3 ~= a3 then v1 else if a3 <= 0 then v1 else if a3 ~= (1 / 0) then a3 else v1
    end

    v1 = {}
    v1.bottomFadeTransparency = buildTransparencySequence(function(a1)
        -- Line: 54
        -- upvalues: u4 (val)
        -- types: a1: number
        return math.clamp(a1, 0, 1) ^ u4
    end)
    v1.cornerScrimTransparency = buildTransparencySequence(function(a1)
        -- Line: 57
        -- upvalues: u9 (val)
        -- types: a1: number
        return math.clamp(1 - a1, 0, 1) ^ u9
    end)
    v1.themeFadeTransparency = if not FFlagLuaAppSduiFullBleedHeroThemeBackground then
        nil
    else
        if not u21 then
            nil
        else
            buildTransparencySequence(function(a1) -- Line: 62; upvalues: u21 (val); types: a1: number
                return math.clamp(1 - a1, 0, 1) ^ u21
            end)

    return v1
end