-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Stores.MarqueeSession.createMarqueeSessionStore
-- Decompile time: 1.76 ms

local Parent = (script:FindFirstAncestor("SocialCarousel")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 32; upvalues: createSignal (val)
    local v1, u3 = createSignal({})
    local u6, u7 = createSignal(0)
    local u8 = nil
    local u9 = nil
    local u10 = false
    local u11 = 0

    return {
        getLoopsRemaining = v1,
        getHomeFocusVersion = u6,
        notifyHomeFocused = function() -- Line: 40; upvalues: u7 (val), u6 (val)
            u7(u6(false) + 1)
        end,
        reset = function() -- Line: 75; upvalues: u3 (val), u8 (ref), u10 (ref), u9 (ref)
            u3({})

            u8 = nil
            u10 = false
            u9 = nil
        end,
        setCurrentScroll = function(a1, a2) -- Line: 44; upvalues: u8 (ref), u10 (ref), u9 (ref); types: a1: string, a2: number
            u8 = {tileId = a1, offset = a2}

            if u10 then
                u9 = u8
            end
        end,
        getCurrentScroll = function() -- Line: 87; upvalues: u8 (ref)
            return u8
        end,
        clearCurrentScroll = function(a1) -- Line: 54; upvalues: u8 (ref), u9 (ref); types: a1: string
            if u8 ~= nil and u8.tileId == a1 then
                u8 = nil
            end

            if u9 ~= nil and u9.tileId == a1 then
                u9 = nil
            end
        end,
        holdCurrentScroll = function() -- Line: 63; upvalues: u10 (ref), u8 (ref), u9 (ref)
            u10 = true

            if u8 ~= nil then
                u9 = u8
            end
        end,
        getHeldScroll = function() -- Line: 92; upvalues: u9 (ref)
            return u9
        end,
        discardHeldScroll = function() -- Line: 70; upvalues: u10 (ref), u9 (ref)
            u10 = false
            u9 = nil
        end,
        isScrollHeld = function() -- Line: 96; upvalues: u10 (ref)
            return u10
        end,
        beginMount = function() -- Line: 99; upvalues: u11 (ref)
            u11 = u11 + 1
            return u11
        end,
        isCurrentMount = function(a1) -- Line: 103; upvalues: u11 (ref); types: a1: number
            return u11 == a1
        end,
    }
end