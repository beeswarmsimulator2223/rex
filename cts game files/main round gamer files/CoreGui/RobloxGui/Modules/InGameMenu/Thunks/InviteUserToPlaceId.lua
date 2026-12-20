-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Thunks.InviteUserToPlaceId
-- Decompile time: 4.26 ms

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent
local Network = Parent.Network
local AppChatNetworking = require(CorePackages.Workspace.Packages.AppChatNetworking)
local httpRequest = require(Network.httpRequest)
local GetPlaceInfos = require(Network.Requests.GetPlaceInfos)
local constructGameLinkUrl = require(Parent.Utility.constructGameLinkUrl)
local u37 = httpRequest(HttpRbxApiService)
local InviteStatus = (require(Parent.Resources.Constants)).InviteStatus
local ReceivedUserInviteStatus = require(Parent.Actions.ReceivedUserInviteStatus)

return function(a1, a2)
    -- Line: 25
    -- upvalues: InviteStatus (val), ReceivedUserInviteStatus (val), RunService (val), GetPlaceInfos (val), u37 (val)
    -- upvalues: constructGameLinkUrl (val), AppChatNetworking (val)
    return function(a1_2)
        -- Line: 26
        -- upvalues: a1 (val), InviteStatus (upval), ReceivedUserInviteStatus (upval), RunService (upval)
        -- upvalues: GetPlaceInfos (upval), u37 (upval), a2 (val), constructGameLinkUrl (upval)
        -- upvalues: AppChatNetworking (upval)
        if (a1_2:getState()).invites[tostring(a1)] == InviteStatus.Pending then
            return
        end

        a1_2:dispatch((ReceivedUserInviteStatus(a1, InviteStatus.Pending)))

        if not RunService:IsStudio() then
            return (((GetPlaceInfos(
                u37,
                {a2}
            )):andThen(function(a1) -- Line: 42
                local v1 = a1.responseBody[1]
                assert(v1, "Error fetching placeInfos")

                v1.placeId = tostring(v1.placeId)
                v1.universeId = tostring(v1.universeId)

                return v1
            end)):andThen(function(a1_2)
                -- Line: 52
                -- upvalues: constructGameLinkUrl (upval), AppChatNetworking (upval), a1 (upval)
                local v1 = string.format("Come join me in %s", a1_2.name)
                assert(a1_2.universeRootPlaceId, "Failed to get universe root place id")

                local u14 = v1 .. "\n" .. constructGameLinkUrl(a1_2.universeRootPlaceId)

                return (((AppChatNetworking.http.CreateConversation(
                    nil,
                    "one_to_one",
                    {a1}
                )):andThen(function(a1) -- Line: 56; upvalues: AppChatNetworking (upval), u14 (ref), a1_2 (val)
                    local u3 = a1.responseBody.conversations[1]
                    assert(u3, "Failed to create conversation")

                    return (AppChatNetworking.http.SendChatTextMessage(nil, u3.id, u14)):andThen(function(a1)
                        -- Line: 59
                        -- upvalues: u3 (val), a1_2 (upval)
                        local v1 = a1.responseBody.messages[1]
                        assert(v1, "Failed to send message")

                        return {
                            resultType = if v1.status ~= "success" then "Failed" else "Success",
                            conversationId = u3.id,
                            placeId = a1_2.universeRootPlaceId,
                        }
                    end)
                end)):catch(function(a1) -- Line: 72
                    warn("Failed to send invite: " .. tostring(a1))
                end))
            end)):andThen(
                function(a1_3)
                    -- Line: 75
                    -- upvalues: InviteStatus (upval), a1_2 (val), ReceivedUserInviteStatus (upval), a1 (upval)
                    local v1, v2 = a1_3:await()
                    assert(v1, "Failed to unroll promise after friend invitation: " .. (tostring(v2)))

                    local v3 = v2
                    a1_2:dispatch((ReceivedUserInviteStatus(a1, InviteStatus[v3.resultType] or InviteStatus.Failed)))

                    return v3
                end,
                function(a1_3)
                    -- Line: 88
                    -- upvalues: a1_2 (val), ReceivedUserInviteStatus (upval), a1 (upval), InviteStatus (upval)
                    a1_2:dispatch((ReceivedUserInviteStatus(a1, InviteStatus.Failed)))
                end
            )
        end

        spawn(function()
            -- Line: 36
            -- upvalues: a1_2 (val), ReceivedUserInviteStatus (upval), a1 (upval), InviteStatus (upval)
            a1_2:dispatch((ReceivedUserInviteStatus(a1, InviteStatus.Failed)))
        end)
    end
end