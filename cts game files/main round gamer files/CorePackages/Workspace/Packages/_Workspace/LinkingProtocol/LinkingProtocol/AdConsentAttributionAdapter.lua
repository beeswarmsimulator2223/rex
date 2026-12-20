-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LinkingProtocol.LinkingProtocol.AdConsentAttributionAdapter
-- Decompile time: 1.00 ms

local StartAttributionOrchestrator = require(script.Parent.StartAttributionOrchestrator)
local u5 = {}

function u5.toAdConsent(a1) -- Line: 20; types: a1: string?
    if a1 == "Enabled" then
        return true
    end

    if a1 == "Disabled" then
        return false
    end

    return nil
end

function u5.resolveAndPublish(a1, a2, a3, a4)
    -- Line: 32
    -- upvalues: u5 (val), StartAttributionOrchestrator (val)
    -- types: a3: function, a4: string?
    StartAttributionOrchestrator.resolveAndPublish(a1, a2, u5.toAdConsent(a3()), a4)
end

return u5