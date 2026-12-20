-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.components.WhatsNewScreenHost
-- Decompile time: 2.75 ms

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Parent = WhatsNew.Parent
local React = require(Parent.React)
local GetWhatsNewStore = require(WhatsNew.store.GetWhatsNewStore)
local ensureWhatsNewStoreInitialized = require(WhatsNew.store.ensureWhatsNewStoreInitialized)

require(WhatsNew.registry.ScopeActions)

local WhatsNewTourtip = require(script.Parent.WhatsNewTourtip)

return React.memo(function(a1)
    -- Line: 26
    -- upvalues: GetWhatsNewStore (val), React (val), ensureWhatsNewStoreInitialized (val), WhatsNewTourtip (val)
    -- types: a1: table
    local screenScopeId = a1.screenScopeId
    local scopeActions = a1.scopeActions
    local u5 = a1.isEnabled == true
    local onReady = a1.onReady
    local u9 = GetWhatsNewStore()
    local v1 = {u5, onReady, screenScopeId, scopeActions, u9}

    React.useEffect(
        function()
            -- Line: 33
            -- upvalues: u5 (val), u9 (val), ensureWhatsNewStoreInitialized (upval), scopeActions (val), onReady (val)
            -- upvalues: screenScopeId (val)
            if not u5 then
                u9.stopTour()
                return
            end

            ensureWhatsNewStoreInitialized.ensureWhatsNewStoreInitialized({scopeActions = scopeActions})

            if onReady ~= nil then
                onReady()
            end

            u9.startEligibleTour(screenScopeId)

            return function() -- Line: 49; upvalues: u9 (upval)
                u9.stopTour()
            end
        end,
        v1
    )

    return React.createElement(
        React.Fragment,
        nil,
        {
            Children = React.createElement(React.Fragment, nil, a1.children),
            Tooltip = React.createElement(WhatsNewTourtip),
        }
    )
end)