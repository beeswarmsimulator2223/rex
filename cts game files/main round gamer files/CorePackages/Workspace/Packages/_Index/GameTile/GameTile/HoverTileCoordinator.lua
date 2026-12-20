-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.HoverTileCoordinator
-- Decompile time: 2.15 ms

local Parent = (script:FindFirstAncestor("GameTile")).Parent
local Signal = (require(Parent.AppCommonLib)).Signal
local u10 = {}
u10.__index = u10

function u10.new() -- Line: 24; upvalues: Signal (val), u10 (val)
    local v1 = {changed = Signal.new()}
    setmetatable(v1, u10)

    return v1
end

function u10.requestHover(a1, a2) -- Line: 34; types: a2: string
    if a1.hoveredKey == a2 or a1.waitingForHover == a2 then
        return
    end

    if a1.hoveredKey ~= nil and a1.waitingForHover == nil then
        a1.waitingForHover = a2
        return
    end

    a1.hoveredKey = a2
    a1.waitingForHover = nil

    a1.changed:fire(a1.hoveredKey)
end

function u10.cancelHover(a1, a2) -- Line: 57; types: a2: string
    if a1.hoveredKey ~= a2 then
        if a1.waitingForHover == a2 then
            a1.waitingForHover = nil
        end

        return
    end

    if a1.waitingForHover == nil then
        a1.hoveredKey = nil
    else
        a1.hoveredKey = a1.waitingForHover
        a1.waitingForHover = nil
    end

    a1.changed:fire(a1.hoveredKey)
end

function u10.reset(a1) -- Line: 72
    local hoveredKey = a1.hoveredKey
    a1.waitingForHover = nil
    a1.hoveredKey = nil

    if hoveredKey ~= nil then
        a1.changed:fire(a1.hoveredKey)
    end
end

u10.default = u10.new()

return u10