-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Utils.IncomingTransferHomepagePromptDismiss
-- Decompile time: 8.09 ms

local Parent = script:FindFirstAncestor("CurrencyTransfers").Parent
local setPromptDismissedInPageScope = require(Parent.PromptsServerDrivenUi).setPromptDismissedInPageScope
local FFlagSduiDismissPromptPageScope = require(Parent.SharedFlags).FFlagSduiDismissPromptPageScope
local u14 = {"HomeIncomingRobuxTransferParentalGateBanner", "HomeIncomingRobuxTransferAgeGateBanner"}

local function dismissPromptTypes(a1, a2) -- Line: 27; types: a1: function, a2: table
    local v1 = {}
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a2, v3, v4 do
        for k, n in (a1(j)) do
            if not v1[n] then
                v1[n] = true
                table.insert(v2, n)
            end
        end
    end

    return v2
end

local u19 = nil

if FFlagSduiDismissPromptPageScope then
    function u19(a1, a2) -- Line: 44; upvalues: setPromptDismissedInPageScope (val); types: a1: string?, a2: table
        if typeof(a1) == "string" and a1 ~= "" then
            for i, j in a2 do
                setPromptDismissedInPageScope(a1, j)
            end
        end
    end
end

local function reportDismissForAllPromptTypes(a1, a2, a3, a4) -- Line: 55; types: a1: function, a3: table, a4: string?
    local v1 = nil

    for i, j in a3 do
        local u23 = a1(a2, j, a4)
        v1 = if v1 ~= nil then
            v1:andThen(function() -- Line: 67; upvalues: u23 (val)
                return u23
            end)
        else
            u23
    end

    return v1
end

return {
    createCallbacks = function(a1)
        -- Line: 75
        -- upvalues: u14 (val), Parent (val), FFlagSduiDismissPromptPageScope (val), u19 (ref), dismissPromptTypes (val)
        -- upvalues: reportDismissForAllPromptTypes (val)
        -- types: a1: table
        local promptId = a1.promptId
        local onReportPromptDismissFailed = a1.onReportPromptDismissFailed
        local u3 = u14

        return {
            optimisticHide = function()
                -- Line: 80
                -- upvalues: Parent (upval), FFlagSduiDismissPromptPageScope (upval), a1 (val), u19 (upval)
                -- upvalues: dismissPromptTypes (upval), u3 (val)
                local dismissEntry = require(Parent.SduiSharedUtilities).getSduiApiStore().dismissEntry

                if not FFlagSduiDismissPromptPageScope and dismissEntry == nil then
                    return
                end

                local optimisticHidePromptType = a1.optimisticHidePromptType

                if typeof(optimisticHidePromptType) == "string" and optimisticHidePromptType ~= "" then
                    if not FFlagSduiDismissPromptPageScope then
                        dismissEntry(optimisticHidePromptType)
                        return
                    end

                    if dismissEntry ~= nil then
                        dismissEntry(optimisticHidePromptType)
                    end

                    u19(
                        a1.configKey,
                        {optimisticHidePromptType}
                    )

                    return
                end

                if not FFlagSduiDismissPromptPageScope then
                    dismissPromptTypes(dismissEntry, u3)
                    return
                end

                if dismissEntry ~= nil then
                    dismissPromptTypes(dismissEntry, u3)
                end

                u19(a1.configKey, u3)
            end,
            commitDismiss = function()
                -- Line: 111
                -- upvalues: Parent (upval), FFlagSduiDismissPromptPageScope (upval), u19 (upval), a1 (val), u3 (val)
                -- upvalues: dismissPromptTypes (upval), reportDismissForAllPromptTypes (upval), promptId (val)
                -- upvalues: onReportPromptDismissFailed (val)
                local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
                local u5 = SduiSharedUtilities.getSduiApiStore()
                local dismissEntry = u5.dismissEntry
                local u19_2 = {}

                if FFlagSduiDismissPromptPageScope then
                    u19(a1.configKey, u3)
                end

                if dismissEntry ~= nil then
                    u19_2 = dismissPromptTypes(dismissEntry, u3)
                end

                local networking = a1.networking

                if networking == nil then
                    return
                end

                local reportPromptDismiss = (require(Parent.SduiSharedContent)).reportPromptDismiss
                ;((reportDismissForAllPromptTypes(reportPromptDismiss, networking, u3, promptId)):andThen(function()
                    -- Line: 131
                    -- upvalues: dismissEntry (val), u19_2 (ref), u5 (val), SduiSharedUtilities (val)
                    if dismissEntry ~= nil then
                        for i, j in u19_2 do
                            u5.refreshFromApi({
                                configKey = j,
                                loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(j),
                            })
                        end
                    end
                end)):catch(function(a1) -- Line: 141; upvalues: onReportPromptDismissFailed (upval)
                    if onReportPromptDismissFailed then
                        onReportPromptDismissFailed(a1)
                    end
                end)
            end,
        }
    end,
    INCOMING_TRANSFER_HOMEPAGE_BANNER_PROMPT_TYPES = u14,
}