-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.refreshAllUnfilteredThreadsDetails
-- Decompile time: 4.27 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local Promise = require(Parent.Promise)
local getDeepValue = require(AppChat.Utils.getDeepValue)
local multiGetConversationDetails = require(AppChat.Conversations.Thunks.multiGetConversationDetails)
local u28 = (require(AppChat.Logger)):new(script.Name)
local AppChatNetworking = require(Parent.AppChatNetworking)
local refreshConversationUnfilteredThreadsDetails = require(script.Parent.refreshConversationUnfilteredThreadsDetails)
local FIntUnfilteredThreadsPvDelayMs = require(AppChat.Flags.FIntUnfilteredThreadsPvDelayMs)

return function(a1, a2)
    -- Line: 20
    -- upvalues: getDeepValue (val), Cryo (val), Promise (val), FIntUnfilteredThreadsPvDelayMs (val)
    -- upvalues: multiGetConversationDetails (val), u28 (val), AppChatNetworking (val)
    -- upvalues: refreshConversationUnfilteredThreadsDetails (val)
    -- types: a1: string?, a2: boolean?
    return function(a1_2)
        -- Line: 21
        -- upvalues: getDeepValue (upval), Cryo (upval), Promise (upval), FIntUnfilteredThreadsPvDelayMs (upval)
        -- upvalues: multiGetConversationDetails (upval), u28 (upval), AppChatNetworking (upval), a2 (val), a1 (val)
        -- upvalues: refreshConversationUnfilteredThreadsDetails (upval)
        local v1 = a1_2:getState()
        local v2 = getDeepValue(v1, "ChatAppReducer.Conversations") or {}
        local u19 = Cryo.List.filterMap(
            Cryo.Dictionary.values(v2),
            function(a1) -- Line: 24
                if a1 and a1.id and a1.source ~= "friends" then
                    return a1.id
                end

                return nil
            end
        )

        return (Promise.delay(FIntUnfilteredThreadsPvDelayMs / 1000)):andThen(function()
            -- Line: 33
            -- upvalues: u19 (val), a1_2 (val), multiGetConversationDetails (upval), u28 (upval)
            -- upvalues: AppChatNetworking (upval), a2 (upval), a1 (upval)
            -- upvalues: refreshConversationUnfilteredThreadsDetails (upval)
            if u19 then
                (a1_2:dispatch((multiGetConversationDetails(u19)))):catch(function(a1)
                    -- Line: 35
                    -- upvalues: u28 (upval)
                    u28:warning("Error in multiGetConversationDetails thunk. Error: {}", (tostring(a1)))
                end)
            end

            local v1 = a2
            ;(a1_2:dispatch((AppChatNetworking.rodux.GetChatLandingModal.API(v1)))):catch(function(a1)
                -- Line: 39
                -- upvalues: u28 (upval)
                u28:warning("Error in GetChatLandingModal request. Error: {}", (tostring(a1)))
            end)

            if a1 then
                a1_2:dispatch((refreshConversationUnfilteredThreadsDetails(a1, a2)))
            end
        end)
    end
end