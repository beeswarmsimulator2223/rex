-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PopForcePickerStore
-- Decompile time: 3.21 ms

local Parent = (script:FindFirstAncestor("GamePlayButton")).Parent
local Signals = require(Parent.Signals)

local function createStore(a1) -- Line: 16; upvalues: Signals (val); types: a1: function
    local u4, u5 = Signals.createSignal("")
    local u9, u10 = Signals.createSignal(false)
    local u11 = nil

    local function refresh() -- Line: 22; upvalues: a1 (val), u11 (ref), u5 (val), u10 (val)
        local success, err, v1 = pcall(function() -- Line: 23; upvalues: a1 (upval)
            local v1 = a1()

            if v1 and type(v1.SetForcedPop) == "function" then
                return v1, v1:GetForcedPop()
            end

            return nil, nil
        end)

        if success and type(v1) == "string" then
            u11 = err
            u5(v1)
            u10(true)

            return
        end

        u11 = nil
        u10(false)
    end

    return {
        getSelection = u4,
        getSupported = u9,
        refresh = refresh,
        select = function(a1) -- Line: 41; upvalues: u11 (ref), refresh (val), u9 (val), u4 (val); types: a1: string
            if not u11 then
                refresh()
            end

            if not u11 then
                return false
            end

            local success = pcall(function() -- Line: 49; upvalues: u11 (upval), a1 (val)
                u11:SetForcedPop(a1)
            end)
            refresh()

            return success and u9(false) and u4(false) == a1
        end,
        getSnapshot = function() -- Line: 57; upvalues: u11 (ref)
            local success, err = pcall(function() -- Line: 58; upvalues: u11 (upval)
                return u11:GetSnapshot()
            end)

            if success and type(err) == "table" then
                return err
            end

            return nil
        end,
    }
end

return {
    createStore = createStore,
    getStore = Signals.createComputed(function() -- Line: 75; upvalues: createStore (val)
        return (createStore(function() -- Line: 76
            return game:GetService("PopLatencyService")
        end))
    end),
}