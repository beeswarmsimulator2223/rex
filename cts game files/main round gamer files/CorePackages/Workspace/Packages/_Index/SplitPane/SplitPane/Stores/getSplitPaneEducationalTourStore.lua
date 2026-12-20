-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Stores.getSplitPaneEducationalTourStore
-- Decompile time: 2.65 ms

local Parent = (script:FindFirstAncestor("SplitPane")).Parent
local Signals = require(Parent.Signals)
local FFlagSplitPaneEducationalTourSkipOnDeepLink = require(script.Parent.Parent.Flags.FFlagSplitPaneEducationalTourSkipOnDeepLink)

return Signals.createComputed(function()
    -- Line: 35
    -- upvalues: Signals (val), FFlagSplitPaneEducationalTourSkipOnDeepLink (val)
    local u3, u4 = Signals.createSignal(0)
    local v1, u9 = Signals.createSignal(false)
    local v2, u14 = Signals.createSignal(nil)
    local u15 = {}
    local u16 = nil
    local v3, u21 = Signals.createSignal(false)
    local v4 = Signals.createComputed(function(a1) -- Line: 51; upvalues: u3 (val)
        return 0 < (u3(a1))
    end)
    local v5, v6 = Signals.createSignal(nil)
    local v7, v8 = Signals.createSignal(nil)

    return {
        getStepIndex = u3,
        setStepIndex = u4,
        getIsOpen = v1,
        setIsOpen = u9,
        getPendingUserId = v2,
        setPendingUserId = u14,
        hasHandledCustomPromptForUser = function(a1) -- Line: 69; upvalues: u15 (val)
            return u15[a1] == true
        end,
        setHasHandledCustomPromptForUser = function(a1, a2) -- Line: 72; upvalues: u15 (val)
            u15[a1] = a2
        end,
        setOnTourVisible = function(a1) -- Line: 47; upvalues: u16 (ref); types: a1: function?
            u16 = a1
        end,
        notifyTourVisible = function() -- Line: 76; upvalues: FFlagSplitPaneEducationalTourSkipOnDeepLink (upval), u21 (val), u16 (ref)
            if FFlagSplitPaneEducationalTourSkipOnDeepLink then
                u21(true)
            end

            local v1 = u16
            u16 = nil

            if v1 ~= nil then
                v1()
            end
        end,
        clearOnTourVisible = function() -- Line: 86; upvalues: u16 (ref)
            u16 = nil
        end,
        getHasShownTour = v3,
        discardPendingTour = function()
            -- Line: 90
            -- upvalues: FFlagSplitPaneEducationalTourSkipOnDeepLink (upval), u21 (val), u9 (val), u14 (val), u16 (ref)
            -- upvalues: u4 (val)
            if FFlagSplitPaneEducationalTourSkipOnDeepLink then
                u21(false)
            end

            u9(false)
            u14(nil)

            u16 = nil
            u4(0)
        end,
        getIsTourActive = v4,
        getCollapsedExpandButtonRect = v5,
        setCollapsedExpandButtonRect = v6,
        getCollapsedExpandButtonInstance = v7,
        setCollapsedExpandButtonInstance = v8,
        reset = function() -- Line: 58; upvalues: u4 (val)
            u4(0)
        end,
    }
end)