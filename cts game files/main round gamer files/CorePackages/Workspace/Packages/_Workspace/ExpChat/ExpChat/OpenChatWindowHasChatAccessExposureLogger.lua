-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.OpenChatWindowHasChatAccessExposureLogger
-- Decompile time: 2.34 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SignalsReact = require(Parent.SignalsReact)
local SocialExperiments = require(Parent.SocialExperiments)
local ExpChatOpenChatWindowHasChatAccessExperimentation = SocialExperiments.ExpChatOpenChatWindowHasChatAccessExperimentation
local ExpChatFriendsTabFewFriendsUserExperimentation = SocialExperiments.ExpChatFriendsTabFewFriendsUserExperimentation
local GetFriendsTabVisibilityStore = require(Parent.FriendsChat.GetFriendsTabVisibilityStore)
local GetChatStatusStore = require(ExpChat.Stores.GetChatStatusStore)
local isUserChatEnabled = require(ExpChat.isUserChatEnabled)
local FFlagExpChatOpenChatWindowHasChatAccessExposure = require(ExpChat.Flags.FFlagExpChatOpenChatWindowHasChatAccessExposure)
local FFlagExpChatFriendsTabFewFriendsUserExposure = (require(Parent.SharedFlags)).FFlagExpChatFriendsTabFewFriendsUserExposure
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

local function selectIsChatWindowVisible(a1) -- Line: 44; types: a1: table
    return a1.ChatVisibility.isChatWindowEnabled.value
end

return function()
    -- Line: 48
    -- upvalues: useSelector (val), selectIsChatWindowVisible (val), SignalsReact (val), GetChatStatusStore (val)
    -- upvalues: isUserChatEnabled (val), FFlagExpChatFriendsTabFewFriendsUserExposure (val)
    -- upvalues: GetFriendsTabVisibilityStore (val), React (val), FFlagExpChatOpenChatWindowHasChatAccessExposure (val)
    -- upvalues: ExpChatOpenChatWindowHasChatAccessExperimentation (val)
    -- upvalues: ExpChatFriendsTabFewFriendsUserExperimentation (val)
    local u2 = useSelector(selectIsChatWindowVisible)
    local u12 = isUserChatEnabled((SignalsReact.useSignalState(GetChatStatusStore(false).getChatStatus)))
    local u21 = if not FFlagExpChatFriendsTabFewFriendsUserExposure then
        false
    else
        SignalsReact.useSignalState(GetFriendsTabVisibilityStore(false).getIsEligibleForFewFriendsUserExposure)
    local v1 = {u2, u12, u21}

    React.useEffect(
        function()
            -- Line: 56
            -- upvalues: u2 (val), u12 (val), FFlagExpChatOpenChatWindowHasChatAccessExposure (upval)
            -- upvalues: ExpChatOpenChatWindowHasChatAccessExperimentation (upval), u21 (val)
            -- upvalues: ExpChatFriendsTabFewFriendsUserExperimentation (upval)
            if u2 and u12 then
                if FFlagExpChatOpenChatWindowHasChatAccessExposure then
                    ExpChatOpenChatWindowHasChatAccessExperimentation.logExposure()
                end

                if u21 then
                    ExpChatFriendsTabFewFriendsUserExperimentation.logExposure()
                end
            end
        end,
        v1
    )

    return nil
end