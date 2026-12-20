-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.thirdPartySummaryEligibility
-- Decompile time: 5.47 ms

local Parent = script.Parent.Parent
local Signals = require(Parent.Signals)
local SharedFlags = require(Parent.SharedFlags)
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local FFlagChatSummariesSettingEnabled = SharedFlags.FFlagChatSummariesSettingEnabled
local FFlagEnableClientSummarySystemMessageOnLua = SharedFlags.FFlagEnableClientSummarySystemMessageOnLua

return {
    create = function(a1)
        -- Line: 40
        -- upvalues: Signals (val), RobloxReplicatedStorage (val), FFlagChatSummariesSettingEnabled (val)
        -- upvalues: FFlagEnableClientSummarySystemMessageOnLua (val)
        -- types: a1: string
        local v1, u5 = Signals.createSignal(false)
        coroutine.wrap(function()
            -- Line: 42
            -- upvalues: RobloxReplicatedStorage (upval), a1 (val), FFlagChatSummariesSettingEnabled (upval)
            -- upvalues: FFlagEnableClientSummarySystemMessageOnLua (upval), u5 (val)
            local ExpChatFeatureValueChanged = RobloxReplicatedStorage:WaitForChild("ExpChatFeatureValueChanged", 10)

            if not ExpChatFeatureValueChanged then
                return
            end

            ExpChatFeatureValueChanged.OnClientEvent:Connect(function(a1_2, a2, a3)
                -- Line: 47
                -- upvalues: a1 (upval), FFlagChatSummariesSettingEnabled (upval)
                -- upvalues: FFlagEnableClientSummarySystemMessageOnLua (upval), u5 (upval)
                -- types: a1_2: number, a2: string, a3: string
                if (tostring(a1_2)) ~= a1 then
                    return
                end

                local v1 = if not FFlagChatSummariesSettingEnabled then
                    if not FFlagEnableClientSummarySystemMessageOnLua then
                        nil
                    else
                        if a2 ~= "EligibleForThirdPartySummary" then nil else a3 == "true"
                else
                    if a2 ~= "AllowThirdPartySummary" then nil else a3 == "Enabled"

                if v1 ~= nil then
                    u5(v1)
                end
            end)
        end)()

        return {getIsEligible = v1}
    end,
    resolveEligible = function(a1, a2, a3, a4) -- Line: 22; types: a1: string, a2: string, a3: boolean, a4: boolean
        if a3 then
            if a1 == "AllowThirdPartySummary" then
                return a2 == "Enabled"
            end

            return nil
        end

        if a4 and a1 == "EligibleForThirdPartySummary" then
            return a2 == "true"
        end

        return nil
    end,
}