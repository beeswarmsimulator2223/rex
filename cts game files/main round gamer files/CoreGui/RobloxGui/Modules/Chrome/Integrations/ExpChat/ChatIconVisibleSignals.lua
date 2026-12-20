-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.ExpChat.ChatIconVisibleSignals
-- Decompile time: 3.68 ms

local CorePackages = game:GetService("CorePackages")
local Packages = CorePackages.Packages
local Signals = require(Packages.Signals)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagExpChatWindowSyncUnibar = SharedFlags.FFlagExpChatWindowSyncUnibar
local FFlagEnableAEGIS2CommsFAEUpsell = SharedFlags.FFlagEnableAEGIS2CommsFAEUpsell
local u21 = game:DefineFastFlag("ExpChatOnShowIconChatAvailabilityStatus", false)
local GetChatStatusStore = nil

if u21 then
    GetChatStatusStore = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetChatStatusStore
end

local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)

local function new(a1)
    -- Line: 19
    -- upvalues: Signals (val), FFlagExpChatWindowSyncUnibar (val), UniversalAppPolicy (val)
    -- upvalues: FFlagEnableAEGIS2CommsFAEUpsell (val), u21 (val)
    local u4, v1 = Signals.createSignal(true)
    local u9, v2 = Signals.createSignal(false)
    local u14, v3 = Signals.createSignal(false)
    local u19, v4 = Signals.createSignal(false)
    local u29 = nil
    local v5 = nil

    if FFlagExpChatWindowSyncUnibar then
        local v6, v7 = Signals.createSignal(false)
        u29 = v6
        v5 = v7
    end

    local u37 = UniversalAppPolicy.getAppFeaturePolicies().getExperienceChatAvailability()
        == "regionLocked"
    local u39 = FFlagEnableAEGIS2CommsFAEUpsell

    if u39 then
        u39 = u21
    end

    local u64 = Signals.createComputed(function(a1_2)
        -- Line: 34
        -- upvalues: u4 (val), u39 (val), u9 (val), FFlagExpChatWindowSyncUnibar (upval), u19 (val), u14 (val)
        -- upvalues: u29 (ref), a1 (val), u37 (val)
        if not u4(a1_2) then
            return false
        end

        if not u39 and u9(a1_2) then
            return true
        end

        if not FFlagExpChatWindowSyncUnibar and u19(a1_2) then
            return true
        end

        if not FFlagExpChatWindowSyncUnibar and u14(a1_2) then
            return true
        end

        if FFlagExpChatWindowSyncUnibar and u29(a1_2) then
            return true
        end

        if u39 and a1.getChatStatus(a1_2) ~= "NoOne" then
            return true
        end

        return u37
    end)
    local v8 = nil

    if FFlagExpChatWindowSyncUnibar then
        v8 = Signals.createComputed(function(a1) -- Line: 62; upvalues: u64 (val), u29 (ref)
            if u64(a1) and u29(a1) then
                return true
            end

            return false
        end)
    end

    return {
        getIsChatIconVisible = u64,
        getIsChatWindowVisible = v8,
        setCoreGuiEnabled = v1,
        setLocalUserChat = v2,
        setChatActiveCalledByDeveloper = v3,
        setVisibleViaChatSelector = v4,
        setGameSettingsChatVisible = v5,
    }
end

return {new = new, default = new(if not u21 then nil else GetChatStatusStore(false))}