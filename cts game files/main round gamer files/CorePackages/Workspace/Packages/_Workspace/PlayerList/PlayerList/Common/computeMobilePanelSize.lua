-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.computeMobilePanelSize
-- Decompile time: 6.36 ms

local Parent_2 = script.Parent.Parent
local Constants = require(Parent_2.Common.Constants)

local function lerpRange(a1, a2, a3, a4, a5)
    -- Line: 14
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number
    return (a1 - a2) * (a5 - a4) / (a3 - a2) + a4
end

return function(a1, a2, a3, a4)
    -- Line: 22
    -- upvalues: Constants (val)
    -- types: a1: userdata, a2: number, a3: number, a4: number?
    local v1 = math.min(a1.X, a1.Y)
    local v2 = math.max(a1.X, a1.Y)
    local PANEL_BORDER = Constants.PANEL_BORDER
    local v3 = (v1 - 320) * 60 / 55 + 270
    local v4 = (v2 - 480) * 46 / 190 + 434
    v3 = if not (Constants.PANEL_SIZE_MIN_CAP < v3) then
        math.clamp(v3, math.min(270, v1 - PANEL_BORDER), Constants.PANEL_SIZE_MIN_CAP)
    else
        a2
    v4 = if not (Constants.PANEL_SIZE_MAX_CAP < v4) then
        math.clamp(v4, math.min(434, v2 - PANEL_BORDER), Constants.PANEL_SIZE_MAX_CAP)
    else
        a3
    local v5 = if not (a1.Y < a1.X) then v3 else v4
    local v6 = if not (a1.X < a1.Y) then v3 else v4

    if a4 ~= nil then
        v6 = math.min(v6, (math.max(0, a1.Y - a4)))
    end

    return Vector2.new(v5, v6)
end