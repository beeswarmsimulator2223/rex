-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsStore.createMomentsStore
-- Decompile time: 2.22 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local HttpService = game:GetService("HttpService")
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local createSignal = Signals.createSignal

return function()
    -- Line: 62
    -- upvalues: createSignal (val), HttpService (val), GetMomentsPreferencesStore (val), FFlagEnableArgus (val)
    local v1, u7 = createSignal(HttpService:GenerateGUID(false))
    local watch_tab, watch_tab_2 = createSignal("watch_tab")
    local v2, u16 = createSignal(os.clock())
    local u20, u21 = createSignal(false)
    local v3, u25 = createSignal(nil)

    return {
        getMomentsSessionId = v1,
        getSessionSource = watch_tab,
        setSessionSource = watch_tab_2,
        getSessionStartTime = v2,
        resetSession = function() -- Line: 67; upvalues: u7 (val), HttpService (upval), u16 (val), GetMomentsPreferencesStore (upval)
            u7(HttpService:GenerateGUID(false))
            u16(os.clock())
            GetMomentsPreferencesStore(false).setTeleporting(false)
        end,
        getHideDetails = u20,
        toggleFeedDetailVisibility = function() -- Line: 79; upvalues: FFlagEnableArgus (upval), u21 (val), u20 (val)
            if FFlagEnableArgus then
                u21(not u20(false))
            end
        end,
        getPendingDeletion = v3,
        requestDeletion = function(a1, a2, a3)
            -- Line: 85
            -- upvalues: FFlagEnableArgus (upval), u25 (val)
            -- types: a1: string, a2: string?, a3: string?
            if FFlagEnableArgus then
                u25({momentId = a1, feedItemId = a2, feedSessionId = a3})
            end
        end,
        clearPendingDeletion = function() -- Line: 91; upvalues: u25 (val)
            u25(nil)
        end,
    }
end