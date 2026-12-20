-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ParticipantDialog.getTrustedFriendAction
-- Decompile time: 3.94 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Promise = require(Parent.Promise)
local SharedFlags = require(Parent.SharedFlags)
local Sources = require(Parent.SocialLuaAnalytics).Analytics.Enums.Sources
local getProfileTrustedFriendActions = require(AppChat.Http.getProfileTrustedFriendActions)
local FFlagProfilePlatformAddTC = SharedFlags.FFlagProfilePlatformAddTC

local function createTrustedFriendAction(a1, a2, a3, a4)
    -- Line: 24
    -- types: a1: string, a2: string, a3: boolean, a4: string?
    return {rawActionType = a1, actionType = a2, isDisabled = a3, modalVariantOverride = a4}
end

local function normalizeTrustedFriendAction(a1)
    -- Line: 38
    -- upvalues: FFlagProfilePlatformAddTC (val), Sources (val)
    -- types: a1: table
    local ShareLinkSender
    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        if j == "RemoveTrustedConnection" then
            return {actionType = "RemoveTrustedConnection", isDisabled = false, rawActionType = j}
        end

        if j ~= "AddTrustedConnection" then
            if j == "AddTrustedConnectionViaLink" then
                ShareLinkSender = Sources.ShareLinkSender
                return {
                    actionType = "AddTrustedConnection",
                    isDisabled = false,
                    rawActionType = j,
                    modalVariantOverride = ShareLinkSender,
                }
            end

            if j ~= "PendingTrustedConnection" then
                if j ~= "AddIncomingTrustedConnection" then
                    if j == "PendingIncomingTrustedConnection" then
                        return {
                            actionType = "AddIncomingTrustedConnection",
                            isDisabled = true,
                            rawActionType = j,
                        }
                    end
                elseif FFlagProfilePlatformAddTC then
                    return {
                        actionType = "AddIncomingTrustedConnection",
                        isDisabled = false,
                        rawActionType = j,
                    }
                end
            elseif FFlagProfilePlatformAddTC then
                return {actionType = "AddTrustedConnection", isDisabled = true, rawActionType = j}
            end
        elseif FFlagProfilePlatformAddTC then
            return {actionType = "AddTrustedConnection", isDisabled = false, rawActionType = j}
        end
    end

    return nil
end

return function(a1)
    -- Line: 64
    -- upvalues: Promise (val), getProfileTrustedFriendActions (val), normalizeTrustedFriendAction (val)
    -- types: a1: string
    if a1 == "" then
        return Promise.resolve(nil)
    end

    return ((getProfileTrustedFriendActions(a1)):andThen(function(a1)
        -- Line: 70
        -- upvalues: normalizeTrustedFriendAction (upval)
        return (normalizeTrustedFriendAction(a1))
    end)):catch(function() -- Line: 73
        return nil
    end)
end