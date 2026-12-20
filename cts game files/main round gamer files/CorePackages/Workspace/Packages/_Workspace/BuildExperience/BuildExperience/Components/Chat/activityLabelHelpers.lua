-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.activityLabelHelpers
-- Decompile time: 4.86 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
require(BuildExperience.Chat.chatTypes)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceManageMonetizationTool = require(Parent.SharedFlags).FFlagBuildExperienceManageMonetizationTool
local FFlagBuildExperienceStepList = require(BuildExperience.Flags.FFlagBuildExperienceStepList)
local FFlagBuildExperienceToolDisplaySummary = require(BuildExperience.Flags.FFlagBuildExperienceToolDisplaySummary)

local function constantSource() -- Line: 28
    return 0
end

return {
    constantSource = constantSource,
    useReactiveValue = function(a1) -- Line: 32; upvalues: React (val), constantSource (val), SignalsReact (val)
        return (SignalsReact.useSignalState(
            (React.useCallback(
                function(a1_2) -- Line: 33; upvalues: a1 (val), constantSource (upval)
                    if typeof(a1) == "function" then
                        return a1(a1_2)
                    end

                    if typeof(a1_2) == "function" then
                        a1_2(constantSource)
                    end

                    return a1
                end,
                {a1}
            ))
        ))
    end,
    localizeActivityLabel = function(a1, a2, a3, a4, a5, a6)
        -- Line: 46
        -- upvalues: FFlagBuildExperienceStepList (val), FFlagBuildExperienceToolDisplaySummary (val)
        -- upvalues: LocalizationStrings (val), FFlagBuildExperienceManageMonetizationTool (val)
        -- types: a1: string, a3: table, a4: string, a5: table, a6: function?
        local v1 = a3[a1]

        if v1 ~= nil then
            return v1
        end

        local v2 = FFlagBuildExperienceStepList and a6 ~= nil

        if a2 ~= nil and a2.kind == "tool_call" then
            if FFlagBuildExperienceToolDisplaySummary
                and a2.status ~= "failed"
                and typeof(a2.displaySummary) == "string"
                and a2.displaySummary ~= "" then
                return a2.displaySummary
            end

            local title_2 = if typeof(a2.title) ~= "string" then
                LocalizationStrings.CHAT_TOOL
            else
                if a2.title == "" then LocalizationStrings.CHAT_TOOL else a2.title
            local getChatToolActivityLocalizationKey = LocalizationStrings.getChatToolActivityLocalizationKey
            local v3 = if not v2 then
                getChatToolActivityLocalizationKey(a2.title, a2.status)
            else
                if a6 == nil then
                    getChatToolActivityLocalizationKey(a2.title, a2.status)
                else
                    if a2.status == "failed" then
                        getChatToolActivityLocalizationKey(a2.title, a2.status)
                    else
                        a6(a2.title)

            if v3 ~= nil then
                if not FFlagBuildExperienceManageMonetizationTool then
                    return a5:Format(v3)
                end

                local success, err = pcall(a5.Format, a5, v3)

                if success then
                    return err
                end
            end

            local v4 = if title_2 ~= LocalizationStrings.CHAT_TOOL then title_2 else a4

            if a2.status == "completed" and not v2 then
                return a5:Format(
                    LocalizationStrings.CHAT_TOOL_FINISHED,
                    {TITLE = v4}
                )
            end

            if a2.status == "failed" then
                return a5:Format(
                    LocalizationStrings.CHAT_TOOL_FAILED,
                    {TITLE = v4}
                )
            end

            return a5:Format(
                LocalizationStrings.CHAT_TOOL_RUNNING,
                {title = v4}
            )
        end

        return a1
    end,
    useStallState = function(a1, a2, a3) -- Line: 110; upvalues: React (val); types: a2: string, a3: number
        local current = React.useRef({label = "", activityCount = 0}).current

        if current.segment ~= a1 or current.label ~= a2 or current.activityCount ~= a3 then
            current.segment = a1
            current.label = a2
            current.activityCount = a3
            current.lastProgressAt = nil
        end

        return current
    end,
}