-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.PresetChatEmojiTabExposureLogger
-- Decompile time: 1.79 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SignalsReact = require(Parent.SignalsReact)
local ExpChatPresetChatEmojiTabExperimentation = require(Parent.SocialExperiments).ExpChatPresetChatEmojiTabExperimentation
local GetChatStatusStore = require(ExpChat.Stores.GetChatStatusStore)
local isUserChatEnabled = require(ExpChat.isUserChatEnabled)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

local function selectIsChatWindowVisible(a1) -- Line: 25
    return a1.ChatVisibility.isChatWindowEnabled.value
end

return function()
    -- Line: 29
    -- upvalues: useSelector (val), selectIsChatWindowVisible (val), SignalsReact (val), GetChatStatusStore (val)
    -- upvalues: isUserChatEnabled (val), React (val), ExpChatPresetChatEmojiTabExperimentation (val)
    local u2 = useSelector(selectIsChatWindowVisible)
    local u12 = isUserChatEnabled((SignalsReact.useSignalState(GetChatStatusStore(false).getChatStatus)))
    local v1 = {u2, u12}

    React.useEffect(
        function() -- Line: 34; upvalues: u2 (val), u12 (val), ExpChatPresetChatEmojiTabExperimentation (upval)
            if u2 and u12 then
                ExpChatPresetChatEmojiTabExperimentation.logExposure()
            end
        end,
        v1
    )

    return nil
end