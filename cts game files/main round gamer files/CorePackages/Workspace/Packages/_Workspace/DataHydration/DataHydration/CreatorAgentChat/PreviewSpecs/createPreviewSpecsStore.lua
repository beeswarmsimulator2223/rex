-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.PreviewSpecs.createPreviewSpecsStore
-- Decompile time: 2.97 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)
require(Parent.Signals)

local FFlagDataHydrationAccountReset = (require(Parent.SharedFlags)).FFlagDataHydrationAccountReset
local experimentOverride = require(script.Parent.Parent.experimentOverride)
local u24 = FFlagDataHydrationAccountReset

if u24 then
    u24 = experimentOverride.isEnabled()
end

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchPreviewSpecs = require(script.Parent.fetchPreviewSpecs)
require(script.Parent.PreviewSpecsTypes)

return function(a1)
    -- Line: 28
    -- upvalues: createDataCache (val), createDataResolver (val), fetchPreviewSpecs (val), u24 (val), Parent (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u12 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = createDataCache(),
        fetchFn = function(a1, a2) -- Line: 37; upvalues: fetchPreviewSpecs (upval), u3 (val); types: a1: string
            return fetchPreviewSpecs(u3)
        end,
    })

    local function u23(a1) -- Line: 41
        return "preview-specs"
    end

    if u24 then
        local u15 = 0
        u23 = (require(Parent.SignalsUtils)).createSessionScopedSignal(function() -- Line: 46; upvalues: u15 (ref)
            u15 = u15 + 1
            return (("preview-specs:%*"):format(u15))
        end)
    end

    return {
        getCachedPreviewSpecs = function(a1) -- Line: 53; upvalues: u12 (val), u23 (ref)
            return (u12.getCachedItem(u23(a1)))
        end,
        getAndFetchPreviewSpecs = function(a1) -- Line: 56; upvalues: u12 (val), u23 (ref)
            return (u12.getAndFetchItem(u23(a1)))
        end,
        refreshPreviewSpecs = function() -- Line: 59; upvalues: u24 (upval), u12 (val), u23 (ref)
            if not u24 then
                u12.clear()
            end

            return (u12.fetchItem(u23(false)))
        end,
        clear = u12.clear,
        dispose = u12.dispose,
    }
end