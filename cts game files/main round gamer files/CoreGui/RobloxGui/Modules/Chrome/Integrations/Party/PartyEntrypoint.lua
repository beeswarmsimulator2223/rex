-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Party.PartyEntrypoint
-- Decompile time: 3.77 ms

local CorePackages = game:GetService("CorePackages")
local Chrome = script:FindFirstAncestor("Chrome")
local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local PolicyProvider = require(CorePackages.Packages.PolicyProvider)
local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)
local registerPartyIntegration = require(script.Parent.registerPartyIntegration)
local Service = require(Chrome.Service)
local isConnectUnibarEnabled = require(Chrome.Integrations.Connect.isConnectUnibarEnabled)
local isConnectDropdownEnabled = require(Chrome.Integrations.Connect.isConnectDropdownEnabled)
local GetFFlagIsSquadEnabled = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagIsSquadEnabled
local v1 = PolicyProvider.GetPolicyImplementations.MemStorageService("app-policy")

local function canAccessParty() -- Line: 18; upvalues: UniversalAppPolicy (val)
    return UniversalAppPolicy.getAppFeaturePolicies().getCanAccessParty()
end

local function shouldEnableIntegrationForParty()
    -- Line: 22
    -- upvalues: GetFFlagIsSquadEnabled (val), UniversalAppPolicy (val), isConnectDropdownEnabled (val)
    return GetFFlagIsSquadEnabled()
        and UniversalAppPolicy.getAppFeaturePolicies().getCanAccessParty()
            and isConnectDropdownEnabled()
end

local u55 = nil
local u56 = nil

local function updatePartyIntegration(a1)
    -- Line: 29
    -- upvalues: u55 (ref), registerPartyIntegration (val), Service (val), u56 (ref), InExperienceAppChatModal (val)
    if not u55 then
        u55 = registerPartyIntegration("party_entrypoint", if not a1 then Service.AvailabilitySignal.Unavailable else Service.AvailabilitySignal.Pinned)
    end

    if not a1 then
        u55.availability:unavailable()

        if not u56 then
            return
        end

        u56()

        u56 = nil

        return
    end

    if InExperienceAppChatModal.default.currentSquadId ~= "" then
        u55.availability:pinned()
    end

    if not u56 then
        local u44 = InExperienceAppChatModal.default.currentSquadIdSignal.Event:Connect(function(a1)
            -- Line: 55
            -- upvalues: u55 (upval)
            if a1 == "" then
                u55.availability:unavailable()
                return
            end

            u55.availability:pinned()
        end)

        function u56() -- Line: 62; upvalues: u44 (val)
            u44:Disconnect()
        end
    end
end

if isConnectUnibarEnabled() then
    updatePartyIntegration(GetFFlagIsSquadEnabled() and UniversalAppPolicy.getAppFeaturePolicies().getCanAccessParty() and isConnectDropdownEnabled())

    v1.onPolicyChanged(function()
        -- Line: 69
        -- upvalues: updatePartyIntegration (val), GetFFlagIsSquadEnabled (val), UniversalAppPolicy (val)
        -- upvalues: isConnectDropdownEnabled (val)
        updatePartyIntegration(GetFFlagIsSquadEnabled() and UniversalAppPolicy.getAppFeaturePolicies().getCanAccessParty() and isConnectDropdownEnabled())
    end)
end

return u55