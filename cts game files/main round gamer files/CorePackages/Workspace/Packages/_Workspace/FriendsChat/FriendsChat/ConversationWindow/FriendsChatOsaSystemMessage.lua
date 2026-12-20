-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.FriendsChatOsaSystemMessage
-- Decompile time: 12.52 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local UserProfiles = require(Parent.UserProfiles)
local FriendsChatTextMessage = require(script.Parent.Parent.Message.FriendsChatTextMessage)
local buildRowDisplay = require(script.Parent.Parent.Message.MessageDisplayStore.buildRowDisplay)
local FriendsChatOsaAcknowledgement = require(script.Parent.FriendsChatOsaAcknowledgement)
local FFlagFriendsChatDiscloseUpdateSecondVersion = SharedFlags.FFlagFriendsChatDiscloseUpdateSecondVersion
local UserProfileStore = UserProfiles.Stores.UserProfileStore

local function getProfileDisplayName(a1, a2) -- Line: 26
    local names

    if a1 == nil then
        return nil, false
    end

    if a1.status == "failed" then
        return nil, true
    end

    local v1 = if not a1.data then nil else a1.data[1]

    if (if not v1 then nil else v1.names) == nil then
        return nil, false
    end

    local v2 = if not names.getCombinedName then nil else names.getCombinedName(a2)

    if v2 ~= nil and v2 ~= "" then
        return v2, false
    end

    local v3 = if not names.getDisplayName then nil else names.getDisplayName(a2)

    if v3 ~= nil and v3 ~= "" then
        return v3, false
    end

    return if not names.getUsername then nil else names.getUsername(a2), false
end

local function buildDisplay(a1, a2, a3, a4)
    -- Line: 52
    -- upvalues: UniversalAppPolicy (val), FFlagFriendsChatDiscloseUpdateSecondVersion (val), buildRowDisplay (val)
    -- types: a1: string?, a2: boolean, a4: number?
    local v1 = UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology()
    local v2 = a2 or a1 == nil

    return buildRowDisplay(
        {
            kind = "systemMessage",
            variant = "default",
            body = ("%*\n%*"):format(
                a3(
                    if not v1 then
                        if not v2 then
                            {"Feature.Chat.Heading.FirstInteractionWith", displayName = a1}
                        else
                            "Feature.Chat.Heading.FirstInteractionWithThisPerson"
                    else
                        if v2 then
                            if not FFlagFriendsChatDiscloseUpdateSecondVersion then
                                "Feature.Chat.Heading.SafeChattingWithThisUser"
                            else
                                "Feature.Chat.Heading.FirstConversationWithThisUser"
                        else
                            if not FFlagFriendsChatDiscloseUpdateSecondVersion then
                                {"Feature.Chat.Heading.SafeChattingWithUsername", displayName = a1}
                            else
                                {"Feature.Chat.Heading.FirstConversationWith", displayName = a1}
                ),
                (a3(if not v1 then "Feature.Chat.Description.OSAContextCardDescription" else "Feature.Chat.Description.InlineContextCardDescription"))
            ),
        },
        {},
        {systemTextSize = a4}
    )
end

return function(a1)
    -- Line: 83
    -- upvalues: React (val), FriendsChatOsaAcknowledgement (val), UserProfileStore (val), getProfileDisplayName (val)
    -- upvalues: buildDisplay (val), FriendsChatTextMessage (val)
    -- types: a1: table
    local v1 = React.useRef(nil)
    FriendsChatOsaAcknowledgement.useAcknowledgement({conversationId = a1.conversationId, userId = a1.userId, guiObjectRef = v1})

    local useMemo = React.useMemo
    local v2 = {a1.userId}
    local u16 = useMemo(
        function() -- Line: 91; upvalues: UserProfileStore (upval), a1 (val)
            return (UserProfileStore.get()).fetchNamesByUserIds({a1.userId})
        end,
        v2
    )

    return React.createElement(
        FriendsChatTextMessage,
        {
            getDisplayId = React.useCallback(
                function() -- Line: 94; upvalues: a1 (val)
                    return (("osa-system-message-%*"):format(a1.conversationId))
                end,
                {a1.conversationId}
            ),
            getDisplayFromId = React.useCallback(
                function(a1_2, a2, a3)
                    -- Line: 100
                    -- upvalues: getProfileDisplayName (upval), u16 (val), buildDisplay (upval), a1 (val)
                    -- types: a1_2: string?
                    local v1, v2 = getProfileDisplayName(u16(a2), a2)
                    return buildDisplay(v1, v2, if not a3 then a1.localize else if not a3.localize then a1.localize else a3.localize, if not a3 then nil else a3.systemTextSize)
                end,
                {u16, a1.localize}
            ),
            getLayoutOrder = React.useCallback(
                function() -- Line: 97
                    return 0
                end,
                {}
            ),
            chatWindowSettings = a1.chatWindowSettings,
            textTransparency = a1.textTransparency,
            isSpatialUIEnabled = a1.isSpatialUIEnabled,
            localize = a1.localize,
            guiObjectRef = v1,
        }
    )
end