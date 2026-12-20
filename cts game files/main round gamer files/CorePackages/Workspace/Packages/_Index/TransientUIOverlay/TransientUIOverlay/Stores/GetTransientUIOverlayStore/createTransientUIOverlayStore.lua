-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TransientUIOverlay.TransientUIOverlay.Stores.GetTransientUIOverlayStore.createTransientUIOverlayStore
-- Decompile time: 3.81 ms

local TransientUIOverlay = script:FindFirstAncestor("TransientUIOverlay")
local Parent = TransientUIOverlay.Parent
local Signals = require(Parent.Signals)

require(TransientUIOverlay.Types)

return function() -- Line: 18; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal(nil)
    local v2, u9 = Signals.createSignal(nil)
    local u13, u14 = Signals.createSignal(nil)
    local u18, u19 = Signals.createSignal(0)

    local function setTimer(a1) -- Line: 25; upvalues: u14 (val); types: a1: thread?
        u14(a1)
    end

    local function cancelTimer() -- Line: 29; upvalues: u13 (val), u14 (val)
        local v1 = u13(false)

        if v1 then
            task.cancel(v1)
            u14(nil)
        end
    end

    return {
        currentSnackbar = v1,
        currentDialog = v2,
        dialogPresentationId = u18,
        displaySnackbar = function(a1, a2) -- Line: 37; upvalues: u13 (val), u14 (val), u4 (val); types: a2: number
            local v1 = u13(false)

            if v1 then
                task.cancel(v1)
                u14(nil)
            end

            u4(a1)

            v1 = task.delay(
                a2,
                function() -- Line: 40; upvalues: u14 (upval), u4 (upval)
                    u14(nil)
                    u4(nil)
                end
            )
            u14(v1)
        end,
        displayDialog = function(a1) -- Line: 46; upvalues: u19 (val), u18 (val), u9 (val)
            u19(u18(false) + 1)
            u9(a1)
        end,
        clearSnackbar = function() -- Line: 51; upvalues: u13 (val), u14 (val), u4 (val)
            local v1 = u13(false)

            if v1 then
                task.cancel(v1)
                u14(nil)
            end

            u4(nil)
        end,
        clearDialog = function() -- Line: 56; upvalues: u9 (val)
            u9(nil)
        end,
    }
end