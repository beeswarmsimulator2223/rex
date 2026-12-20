-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Stores.SplitL3Store
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("SplitPane")).Parent
local Signals = require(Parent.Signals)

local function createSplitL3Store() -- Line: 17; upvalues: Signals (val)
    local v1, v2 = Signals.createSignal(nil)
    local v3, v4 = Signals.createSignal(nil)
    local v5, v6 = Signals.createSignal(0)
    local v7, v8 = Signals.createSignal(nil)

    return {
        getPendingSplitSubPaneTag = v1,
        setPendingSplitSubPaneTag = v2,
        getPendingSplitSubPaneDetail = v3,
        setPendingSplitSubPaneDetail = v4,
        getSplitL2SessionVersion = v5,
        setSplitL2SessionVersion = v6,
        getSplitL3AppliedDetail = v7,
        setSplitL3AppliedDetail = v8,
    }
end

local u10 = nil

return {
    getStore = function() -- Line: 36; upvalues: u10 (ref), createSplitL3Store (val)
        if u10 == nil then
            u10 = createSplitL3Store()
        end

        return u10
    end,
}