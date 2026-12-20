-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ConfigureChrome
-- Decompile time: 3.74 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")

if not require(CorePackages.Workspace.Packages.Chrome).Enabled() then
    return nil
end

local Service = require(Chrome.Service)
local Constants = require(Chrome.Integrations.Party.Constants)
local isConnectUnibarEnabled = require(Chrome.Integrations.Connect.isConnectUnibarEnabled)
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local ConfigureShortcuts = require(Chrome.ChromeShared.Shortcuts.ConfigureShortcuts)
local buildMenuOrder = require(Chrome.ChromeShared.Unibar.buildMenuOrder)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local GetFFlagDebugEnableUnibarDummyIntegrations = SharedFlags.GetFFlagDebugEnableUnibarDummyIntegrations
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local FFlagUnibarCapturesToggle = require(Chrome.Flags.FFlagUnibarCapturesToggle)
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local isSpatial = (require(CorePackages.Workspace.Packages.AppCommonLib)).isSpatial

local function initializeIntegrations() -- Line: 27; upvalues: Chrome (val)
    require(Chrome.Integrations)
end

local function v1() -- Line: 31; upvalues: ConfigureShortcuts (val)
    ConfigureShortcuts()
end

local function configureUnibar()
    -- Line: 35
    -- upvalues: buildMenuOrder (val), GetFFlagDebugEnableUnibarDummyIntegrations (val), isConnectUnibarEnabled (val)
    -- upvalues: Constants (val), FFlagAppNavMyStatsTab (val), FFlagUnibarCapturesToggle (val)
    -- upvalues: isInExperienceUIVREnabled (val), isSpatial (val), isPioneerLaunch (val), Service (val)
    local v1 = buildMenuOrder()
    local v2 = {"nine_dot", "chat", "toggle_mic_mute"}

    table.insert(v2, 3, "join_voice")

    if GetFFlagDebugEnableUnibarDummyIntegrations() then
        table.insert(v2, "dummy_window")
        table.insert(v2, "dummy_window_2")
    end

    if isConnectUnibarEnabled() then
        table.insert(v2, "party_entrypoint")
    end

    local v3 = table.find(v2, "toggle_mic_mute")

    if v3 then
        table.insert(v2, v3, Constants.TOGGLE_MIC_INTEGRATION_ID)
    end

    if FFlagAppNavMyStatsTab then
        table.insert(v2, "assistant_build")
    end

    if FFlagUnibarCapturesToggle then
        local v4

        if not isInExperienceUIVREnabled then
            if not isPioneerLaunch() then
                v4 = table.find(v2, "toggle_mic_mute")

                if v4 then
                    table.insert(v2, v4 + 1, "captures_unibar_toggle")
                end
            end
        elseif not isSpatial() and not isPioneerLaunch() then
            v4 = table.find(v2, "toggle_mic_mute")

            if v4 then
                table.insert(v2, v4 + 1, "captures_unibar_toggle")
            end
        end
    end

    if not isInExperienceUIVREnabled or not isSpatial() then
        Service:configureMenu({v2})
    else
        Service:configureMenu({{"vr_toggle_button", "vr_safety_bubble"}, v2})
    end

    Service:configureSubMenu("nine_dot", v1)
end

require(Chrome.Integrations)

if FFlagEnableConsoleExpControls then
    ConfigureShortcuts()
end

configureUnibar()

return nil