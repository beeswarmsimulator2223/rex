-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.CreateAdCampaignSheet.CreateAdCampaignSheetContainer
-- Decompile time: 4.19 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local FFlagEnablePaidAds = require(BuildExperience.Flags.FFlagEnablePaidAds)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local CreateAdCampaignSheetView = require(script.Parent.CreateAdCampaignSheetView)
local useCreateAdCampaignSheetViewModel = require(script.Parent.useCreateAdCampaignSheetViewModel)

local function getCampaignTerms(a1) -- Line: 21
    if a1.runStartTimeMs == nil then
        return nil
    end

    return {runStartTimeMs = a1.runStartTimeMs}
end

local function MountedCreateAdCampaignSheet(a1)
    -- Line: 31
    -- upvalues: useCreateAdCampaignSheetViewModel (val), React (val), CreateAdCampaignSheetView (val)
    return React.createElement(CreateAdCampaignSheetView, (useCreateAdCampaignSheetViewModel(a1)))
end

return function(a1)
    -- Line: 38
    -- upvalues: React (val), FFlagEnablePaidAds (val), FFlagBuildAgentAdCampaignCard (val)
    -- upvalues: MountedCreateAdCampaignSheet (val)
    local v1
    local v2, u5 = React.useState(a1.isOpen)
    local isOpen = FFlagEnablePaidAds and a1.isOpen
    local v3, v4 = React.useState({
        wasOpen = isOpen,
        terms = if not isOpen then
            nil
        else
            if a1.runStartTimeMs ~= nil then {runStartTimeMs = a1.runStartTimeMs} else nil,
    })
    local v5 = v3
    local v6 = v3.wasOpen ~= isOpen
    local v7 = false

    if FFlagBuildAgentAdCampaignCard and isOpen and a1.runStartTimeMs ~= nil then
        local terms = v3.terms
        local v8 = true

        if terms ~= nil then
            v8 = terms.runStartTimeMs ~= a1.runStartTimeMs
        end

        v7 = v8
    end

    if v6 or FFlagBuildAgentAdCampaignCard and v7 then
        v1 = {
            wasOpen = isOpen,
            terms = if not isOpen then
                v3.terms
            else
                if a1.runStartTimeMs ~= nil then {runStartTimeMs = a1.runStartTimeMs} else nil,
        }
        v4(v1)

        v5 = v1
    end

    local useEffect = React.useEffect
    local v9 = {a1.isOpen}

    useEffect(
        function() -- Line: 64; upvalues: a1 (val), u5 (val)
            if a1.isOpen then
                u5(true)
            end
        end,
        v9
    )

    if not v2 then
        return nil
    end

    if FFlagEnablePaidAds and a1.campaignOffers == nil then
        return nil
    end

    v1 = a1

    if FFlagEnablePaidAds then
        local terms_3 = v5.terms

        if terms_3 == nil then
            return nil
        end

        v1 = table.clone(a1)
        v1.runStartTimeMs = terms_3.runStartTimeMs
    end

    return React.createElement(MountedCreateAdCampaignSheet, v1)
end