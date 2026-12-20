-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.store.ensureWhatsNewStoreInitialized
-- Decompile time: 1.85 ms

local WhatsNew = script:FindFirstAncestor("WhatsNew")
require(WhatsNew.Types)

local GetWhatsNewStore = require(WhatsNew.store.GetWhatsNewStore)
local LoadWhatsNewRegistry = require(WhatsNew.registry.LoadWhatsNewRegistry)

require(WhatsNew.registry.ScopeActions)

local createResolveDeps = require(WhatsNew.storage.createResolveDeps)
local u24 = false

return {
    ensureWhatsNewStoreInitialized = function(a1)
        -- Line: 23
        -- upvalues: u24 (ref), createResolveDeps (val), LoadWhatsNewRegistry (val), GetWhatsNewStore (val)
        -- types: a1: table
        if u24 then
            return
        end

        local v1 = LoadWhatsNewRegistry.loadBundledRegistry(
            a1.deps or createResolveDeps.createResolveDeps(),
            {scopeActions = a1.scopeActions}
        )
        ;(GetWhatsNewStore()).initialize({rootTourMap = v1, scopeActions = a1.scopeActions})

        u24 = true
    end,
    resetForTests = function() -- Line: 42; upvalues: u24 (ref), GetWhatsNewStore (val)
        u24 = false
        GetWhatsNewStore().resetForTests()
    end,
}