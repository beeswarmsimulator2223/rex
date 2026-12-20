-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Hooks.useCampaignStringsLoading
-- Decompile time: 28.79 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local CampaignLocalizations = require(RobloxSubscriptionPurchaseApp.Store.CampaignLocalizations)
local CampaignStringsLoadingStatus = require(RobloxSubscriptionPurchaseApp.Enums.CampaignStringsLoadingStatus)

local function hasAllStrings(a1, a2) -- Line: 18; types: a1: table, a2: table
    local v1

    for i, j in a2 do
        v1 = a1[j]

        if type(v1) == "string" and v1 ~= "" then
            continue
        end

        return false
    end

    return true
end

return function(a1, a2, a3)
    -- Line: 31
    -- upvalues: CampaignLocalizations (val), SignalsReact (val), CampaignStringsLoadingStatus (val), React (val)
    -- types: a1: table, a2: table, a3: number
    local u37, u42, v1, v2, v3
    local u8 = SignalsReact.useSignalState(CampaignLocalizations.getStringsLoadingStatus)
    local v4 = nil

    for i, j in a2, v4 do
        v1 = a1[j]

        if type(v1) ~= "string" then
            v2 = false
        elseif v1 ~= "" then
            continue
        else
            v2 = false
        end

        u37 = not v2

        if u37 then
            u37 = false

            if u8 ~= CampaignStringsLoadingStatus.Ready then
                u37 = u8 ~= CampaignStringsLoadingStatus.Unavailable
            end
        end

        v4, u42 = React.useState(false)
        v1 = {u8, u37, a3}

        React.useEffect(
            function()
                -- Line: 45
                -- upvalues: u8 (val), CampaignStringsLoadingStatus (upval), u37 (val), u42 (val), a3 (val)
                if u8 == CampaignStringsLoadingStatus.Idle and u37 then
                    u42(false)

                    local u11 = task.delay(a3, u42, true)

                    return function() -- Line: 51; upvalues: u11 (val)
                        task.cancel(u11)
                    end
                end

                return nil
            end,
            v1
        )

        v3 = u37

        if v3 then
            v3 = true

            if u8 ~= CampaignStringsLoadingStatus.Pending then
                v3 = not v4
            end
        end

        return {isLoading = v3, isMissing = not v3 and not v2}
    end

    u37 = false

    if u37 then
        u37 = false

        if u8 ~= CampaignStringsLoadingStatus.Ready then
            u37 = u8 ~= CampaignStringsLoadingStatus.Unavailable
        end
    end

    v4, u42 = React.useState(false)
    v1 = {u8, u37, a3}

    React.useEffect(
        function()
            -- Line: 45
            -- upvalues: u8 (val), CampaignStringsLoadingStatus (upval), u37 (val), u42 (val), a3 (val)
            if u8 == CampaignStringsLoadingStatus.Idle and u37 then
                u42(false)

                local u11 = task.delay(a3, u42, true)

                return function() -- Line: 51; upvalues: u11 (val)
                    task.cancel(u11)
                end
            end

            return nil
        end,
        v1
    )

    v3 = u37

    if v3 then
        v3 = true

        if u8 ~= CampaignStringsLoadingStatus.Pending then
            v3 = not v4
        end
    end

    return {isLoading = v3, isMissing = not v3 and not v2}
end