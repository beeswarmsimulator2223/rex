-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.isWaitingOnUserInput
-- Decompile time: 6.49 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local SharedFlags = require(Parent.SharedFlags)
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildExperienceManageGamePass = SharedFlags.FFlagBuildExperienceManageGamePass
local FFlagBuildExperienceManageSubscription = SharedFlags.FFlagBuildExperienceManageSubscription
local unifiedMonetizationTool = require(script.Parent.unifiedMonetizationTool)
local StudioAskUserTool = CreatorAgentChat.StudioAskUserTool
local StudioManageDevProductTool = CreatorAgentChat.StudioManageDevProductTool
local StudioManageGamePassTool = CreatorAgentChat.StudioManageGamePassTool
local StudioManageSubscriptionTool = CreatorAgentChat.StudioManageSubscriptionTool
local StudioProposePlanTool = CreatorAgentChat.StudioProposePlanTool

local function isWaitingOnMonetizationApproval(a1, a2, a3, a4, a5)
    -- Line: 23
    -- types: a2: table, a3: function, a4: function, a5: function
    local v1, v2, v3
    local v4 = table.clone(a2)
    local v5, v6, v7, v8 = a3, a1, a4, a5

    while true do
        v1, v2 = v5(v6, v4)

        if v1 == nil then
            break
        end

        v3 = v7(v2)

        if v3 ~= nil and v8(v3.action) == "mutation" then
            return true
        end

        v4[v1] = true
    end

    return false
end

local function isWaitingOnDevProductApproval(a1, a2)
    -- Line: 46
    -- upvalues: isWaitingOnMonetizationApproval (val), StudioManageDevProductTool (val)
    -- types: a2: table
    return isWaitingOnMonetizationApproval(a1, a2, StudioManageDevProductTool.findManageDevProductRequestInTurnState, StudioManageDevProductTool.parseManageDevProductInput, StudioManageDevProductTool.getActionKind)
end

local function isWaitingOnGamePassApproval(a1, a2)
    -- Line: 56
    -- upvalues: isWaitingOnMonetizationApproval (val), StudioManageGamePassTool (val)
    -- types: a2: table
    return isWaitingOnMonetizationApproval(a1, a2, StudioManageGamePassTool.findRequestInTurnState, StudioManageGamePassTool.parseInput, StudioManageGamePassTool.getActionKind)
end

local function isWaitingOnSubscriptionApproval(a1, a2)
    -- Line: 66
    -- upvalues: isWaitingOnMonetizationApproval (val), StudioManageSubscriptionTool (val)
    -- types: a2: table
    return isWaitingOnMonetizationApproval(a1, a2, StudioManageSubscriptionTool.findRequestInTurnState, StudioManageSubscriptionTool.parseInput, StudioManageSubscriptionTool.getActionKind)
end

local function isWaitingOnUnifiedApproval(a1, a2)
    -- Line: 80
    -- upvalues: unifiedMonetizationTool (val), isWaitingOnMonetizationApproval (val)
    -- types: a2: table
    for i, j in unifiedMonetizationTool.toolsByKind do
        if isWaitingOnMonetizationApproval(a1, a2, j.findRequestInTurnState, j.parseInput, j.getActionKind) then
            return true
        end
    end

    return false
end

return function(a1, a2)
    -- Line: 97
    -- upvalues: StudioAskUserTool (val), StudioProposePlanTool (val), unifiedMonetizationTool (val)
    -- upvalues: isWaitingOnUnifiedApproval (val), FFlagBuildExperienceManageDevProduct (val)
    -- upvalues: isWaitingOnMonetizationApproval (val), StudioManageDevProductTool (val)
    -- upvalues: FFlagBuildExperienceManageGamePass (val), StudioManageGamePassTool (val)
    -- upvalues: FFlagBuildExperienceManageSubscription (val), StudioManageSubscriptionTool (val)
    -- types: a2: table
    local v1, v2
    _, v1 = StudioAskUserTool.findQuestionsInTurnState(a1, a2)

    if v1 ~= nil then
        return true
    end

    _, v2 = StudioProposePlanTool.findPlanInTurnState(a1, a2)

    if v2 ~= nil then
        return true
    end

    if unifiedMonetizationTool.isEnabled then
        return (isWaitingOnUnifiedApproval(a1, a2))
    end

    if FFlagBuildExperienceManageDevProduct
        and isWaitingOnMonetizationApproval(a1, a2, StudioManageDevProductTool.findManageDevProductRequestInTurnState, StudioManageDevProductTool.parseManageDevProductInput, StudioManageDevProductTool.getActionKind) then
        return true
    end

    if FFlagBuildExperienceManageGamePass
        and FFlagBuildExperienceManageDevProduct
        and isWaitingOnMonetizationApproval(a1, a2, StudioManageGamePassTool.findRequestInTurnState, StudioManageGamePassTool.parseInput, StudioManageGamePassTool.getActionKind) then
        return true
    end

    return FFlagBuildExperienceManageSubscription
        and FFlagBuildExperienceManageDevProduct
            and isWaitingOnMonetizationApproval(a1, a2, StudioManageSubscriptionTool.findRequestInTurnState, StudioManageSubscriptionTool.parseInput, StudioManageSubscriptionTool.getActionKind)
end