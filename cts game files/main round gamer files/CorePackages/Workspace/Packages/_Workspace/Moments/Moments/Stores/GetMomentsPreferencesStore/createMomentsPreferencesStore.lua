-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsPreferencesStore.createMomentsPreferencesStore
-- Decompile time: 2.59 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local GetFFlagMomentsFeedStartExpanded = require(Moments.Flags.GetFFlagMomentsFeedStartExpanded)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed

return function()
    -- Line: 50
    -- upvalues: createSignal (val), GetFFlagMomentsFeedStartExpanded (val), createComputed (val)
    -- upvalues: FFlagEnableArgus (val)
    local u4, u5 = createSignal(not GetFFlagMomentsFeedStartExpanded())
    local u8, u9 = createSignal(false)
    local u12, u13 = createSignal(false)
    local v1, u17 = createSignal(false)

    return {
        getMinimized = u4,
        getMediaScaleType = createComputed(function(a1) -- Line: 61; upvalues: u4 (val)
            if u4(a1) then
                return Enum.ScaleType.Fit
            end

            return Enum.ScaleType.Crop
        end),
        toggleFeedScaleType = function() -- Line: 69; upvalues: FFlagEnableArgus (upval), u5 (val), u4 (val)
            if FFlagEnableArgus then
                u5(not u4(false))
            end
        end,
        getFeedGlobalMute = u8,
        toggleFeedGlobalMute = function() -- Line: 75; upvalues: FFlagEnableArgus (upval), u9 (val), u8 (val)
            if FFlagEnableArgus then
                u9(not u8(false))
            end
        end,
        getDebugModeEnabled = u12,
        toggleFeedDebugMode = function() -- Line: 81; upvalues: FFlagEnableArgus (upval), u13 (val), u12 (val)
            if FFlagEnableArgus then
                u13(not u12(false))
            end
        end,
        getIsTeleporting = v1,
        setTeleporting = function(a1) -- Line: 65; upvalues: u17 (val); types: a1: boolean
            u17(a1)
        end,
    }
end