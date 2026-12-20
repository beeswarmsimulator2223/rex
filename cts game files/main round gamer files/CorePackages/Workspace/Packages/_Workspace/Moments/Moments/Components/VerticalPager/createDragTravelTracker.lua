-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.VerticalPager.createDragTravelTracker
-- Decompile time: 2.18 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 29; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal(Vector2.zero)
    local u5 = nil
    local zero = Vector2.zero

    return {
        getTravel = v1,
        began = function(a1) -- Line: 41; upvalues: u5 (ref), zero (ref)
            if a1.UserInputType ~= Enum.UserInputType.Touch then
                return
            end

            u5 = a1
            zero = Vector2.new(a1.Position.X, a1.Position.Y)
        end,
        moved = function(a1) -- Line: 48; upvalues: u5 (ref), u4 (val), zero (ref)
            if a1 ~= u5 then
                return
            end

            u4((Vector2.new(a1.Position.X, a1.Position.Y)) - zero)
        end,
        ended = function(a1) -- Line: 54; upvalues: u5 (ref), u4 (val)
            if a1 ~= u5 then
                return
            end

            u5 = nil
            u4(Vector2.zero)
        end,
        reset = function() -- Line: 34; upvalues: u5 (ref), u4 (val)
            u5 = nil
            u4(Vector2.zero)
        end,
    }
end