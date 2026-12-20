-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRow.ConversationFacePileBinding
-- Decompile time: 12.58 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydration = require(Parent.DataHydration)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local FFlagAppChatUseProfileFrameThumbnail = require(AppChat.Flags.FFlagAppChatUseProfileFrameThumbnail)
local FFlagAppChatBindingFacePileUserTileParity = require(AppChat.Flags.FFlagAppChatBindingFacePileUserTileParity)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local getStandardSizeAvatarHeadShotRbxthumb = require(Parent.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local Avatar = Foundation.Avatar
local AvatarSize = Foundation.Enums.AvatarSize
local Image = Foundation.Image
local View = Foundation.View
local useCumulativeBackground = Foundation.Hooks.useCumulativeBackground
local u48 = DataHydration.Presence.PresenceStore.get()
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType

local function getParticipantId(a1) -- Line: 37
    if type(a1) ~= "table" then
        if a1 ~= nil then
            return (tostring(a1))
        end

        return nil
    end

    local id = a1.id or a1.userId

    if id ~= nil then
        return (tostring(id))
    end

    return nil
end

local function getParticipantIds(a1, a2) -- Line: 45; upvalues: GetConversationStore (val); types: a1: table
    local id, v1
    local v2 = a1.presentationSignal(a2)
    local v3 = if v2.localUserId == nil then "" else tostring(v2.localUserId)
    local v4 = GetConversationStore(false).getConversation(a1.id, a2)
    local participants = if v4 == nil then
        {}
    else
        if v4.participants == nil then {} else v4.participants
    local v5 = {}

    if #participants == 1 then
        table.insert(v5, v3)
        return v5
    end

    local v6 = nil
    local v7 = nil

    for i, j in participants, v6, v7 do
        if type(j) ~= "table" then
            v1 = if j == nil then nil else tostring(j)
        else
            id = j.id or j.userId
            v1 = if id == nil then nil else tostring(id)
        end

        if v1 ~= nil and v1 ~= v3 then
            table.insert(v5, v1)
        end
    end

    return v5
end

local function getAvatarIds(a1, a2) -- Line: 68; upvalues: getParticipantIds (val); types: a1: table
    local v1 = getParticipantIds(a1, a2)
    return {primary = v1[1] or "", secondary = v1[2]}
end

local function getHeadshotImage(a1, a2, a3)
    -- Line: 77
    -- upvalues: getStandardSizeAvatarHeadShotRbxthumb (val)
    -- types: a1: number, a2: boolean, a3: boolean?
    if a2 and a1 ~= 0 then
        return getStandardSizeAvatarHeadShotRbxthumb(tostring(a1), a3)
    end

    return ""
end

return function(a1)
    -- Line: 84
    -- upvalues: Foundation (val), React (val), getParticipantIds (val), u48 (val), PresenceType (val)
    -- upvalues: SignalsReact (val), FFlagAppChatBindingFacePileUserTileParity (val), useCumulativeBackground (val)
    -- upvalues: Image (val), getHeadshotImage (val), FFlagAppChatUseProfileFrameThumbnail (val), View (val)
    -- upvalues: Avatar (val), AvatarSize (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local Shift_300 = v1.Color.Shift.Shift_300
    local u12 = React.useCallback(
        function(a1, a2) -- Line: 88; upvalues: getParticipantIds (upval); types: a1: table
            local v1 = getParticipantIds(a1, a2)
            local v2 = {primary = v1[1] or "", secondary = v1[2]}

            return tonumber(v2.primary) or 0
        end,
        {}
    )
    local u17 = React.useCallback(
        function(a1, a2) -- Line: 91; upvalues: getParticipantIds (upval); types: a1: table
            local v1 = getParticipantIds(a1, a2)
            local v2 = {primary = v1[1] or "", secondary = v1[2]}

            return tonumber(v2.secondary) or 0
        end,
        {}
    )
    local u22 = React.useCallback(
        function(a1, a2) -- Line: 94; upvalues: getParticipantIds (upval); types: a1: table
            local v1 = getParticipantIds(a1, a2)
            local v2 = {primary = v1[1] or "", secondary = v1[2]}

            return v2.secondary ~= nil
        end,
        {}
    )
    local u27 = React.useCallback(
        function(a1, a2)
            -- Line: 97
            -- upvalues: getParticipantIds (upval), u48 (upval), PresenceType (upval)
            -- types: a1: table
            local userPresenceType, v1

            for i, j in getParticipantIds(a1, a2) do
                v1 = u48.GetPresenceByUserId(j).data(a2)

                if v1 ~= nil then
                    userPresenceType = v1.userPresenceType

                    if userPresenceType ~= PresenceType.InGame
                        and userPresenceType ~= PresenceType.InStudio
                        and userPresenceType ~= PresenceType.Online then
                        continue
                    end

                    return true
                end
            end

            return false
        end,
        {}
    )
    local v2 = SignalsReact.useSignalBinding(function(a1_2) -- Line: 114; upvalues: u12 (val), a1 (val)
        return u12(a1.itemSignal(a1_2), a1_2)
    end)
    local v3 = SignalsReact.useSignalBinding(function(a1_2) -- Line: 117; upvalues: u17 (val), a1 (val)
        return u17(a1.itemSignal(a1_2), a1_2)
    end)
    local v4 = SignalsReact.useSignalBinding(function(a1_2) -- Line: 120; upvalues: u22 (val), a1 (val)
        return u22(a1.itemSignal(a1_2), a1_2)
    end)
    local v5 = SignalsReact.useSignalBinding(function(a1_2) -- Line: 123; upvalues: u27 (val), a1 (val)
        return u27(a1.itemSignal(a1_2), a1_2)
    end)
    local v6 = v4:map(function(a1) -- Line: 126
        return not a1
    end)
    local v7 = nil

    if FFlagAppChatBindingFacePileUserTileParity then
        v7 = useCumulativeBackground(v1.Color.Surface.Surface_0, Shift_300)
    end

    local v8 = React.createElement(
        Image,
        {
            Image = "component_assets/circle_16",
            ZIndex = 3,
            tag = "anchor-center-center radius-circle bg-surface-100",
            testId = "conversation-face-pile-presence",
            Position = UDim2.new(0.8536, v1.Stroke.Thicker, 0.8536, v1.Stroke.Thicker),
            Size = UDim2.new(0.125, 4, 0.125, 4),
            Visible = v5,
            imageStyle = v1.Color.System.Success,
            stroke = {
                Thickness = v1.Stroke.Thicker,
                Color = v1.Color.Surface.Surface_100.Color3,
            },
        }
    )

    if not FFlagAppChatBindingFacePileUserTileParity then
        return React.createElement(
            View,
            {tag = "position-center-center anchor-center-center size-full"},
            {
                Primary = React.createElement(
                    Avatar,
                    {
                        testId = "conversation-face-pile-primary",
                        backgroundStyle = Shift_300,
                        includeProfileFrame = FFlagAppChatUseProfileFrameThumbnail,
                        size = AvatarSize.Medium,
                        userId = v2,
                        Visible = v6,
                    }
                ),
                Group = React.createElement(
                    View,
                    {tag = "size-full", testId = "conversation-face-pile-group", Visible = v4},
                    {
                        Primary = React.createElement(
                            Avatar,
                            {
                                testId = "conversation-face-pile-group-primary",
                                ZIndex = 2,
                                AnchorPoint = Vector2.new(0, 1),
                                backplateStyle = v1.Color.Surface.Surface_0,
                                backgroundStyle = Shift_300,
                                Position = UDim2.fromScale(0, 1),
                                size = AvatarSize.Small,
                                userId = v2,
                            }
                        ),
                        Secondary = React.createElement(
                            Avatar,
                            {
                                testId = "conversation-face-pile-group-secondary",
                                ZIndex = 1,
                                AnchorPoint = Vector2.new(1, 0),
                                backplateStyle = v1.Color.Surface.Surface_0,
                                backgroundStyle = Shift_300,
                                Position = UDim2.fromScale(1, 0),
                                size = AvatarSize.Small,
                                userId = v3,
                            }
                        ),
                    }
                ),
                Presence = v8,
            }
        )
    end

    local v9 = React.joinBindings({userId = v2, hasSecondary = v4})

    return React.createElement(
        View,
        {tag = "position-center-center anchor-center-center size-full"},
        {
            Primary = React.createElement(
                View,
                {tag = "size-full", testId = "conversation-face-pile-primary", Visible = v6},
                {
                    Image = React.createElement(
                        Image,
                        {
                            tag = "position-center-center anchor-center-center size-full aspect-1-1 radius-circle",
                            testId = "conversation-face-pile-primary--image",
                            backgroundStyle = Shift_300,
                            Image = v9:map(function(a1)
                                -- Line: 152
                                -- upvalues: getHeadshotImage (upval), FFlagAppChatUseProfileFrameThumbnail (upval)
                                -- types: a1: table
                                return getHeadshotImage(a1.userId, not a1.hasSecondary, FFlagAppChatUseProfileFrameThumbnail)
                            end),
                        }
                    ),
                }
            ),
            Group = React.createElement(
                View,
                {tag = "size-full", testId = "conversation-face-pile-group", Visible = v4},
                {
                    Primary = React.createElement(
                        Image,
                        {
                            tag = "position-bottom-left anchor-bottom-left aspect-1-1 radius-circle",
                            testId = "conversation-face-pile-group-primary--image",
                            ZIndex = 2,
                            backgroundStyle = v7,
                            Image = v9:map(function(a1) -- Line: 155; upvalues: getHeadshotImage (upval); types: a1: table
                                return getHeadshotImage(a1.userId, a1.hasSecondary)
                            end),
                            Size = UDim2.fromScale(0.7, 0.7),
                        }
                    ),
                    Secondary = React.createElement(
                        Image,
                        {
                            tag = "position-top-right anchor-top-right aspect-1-1 radius-circle",
                            testId = "conversation-face-pile-group-secondary--image",
                            ZIndex = 1,
                            backgroundStyle = v7,
                            Image = (React.joinBindings({userId = v3, hasSecondary = v4})):map(function(a1)
                                -- Line: 159
                                -- upvalues: getHeadshotImage (upval)
                                -- types: a1: table
                                return getHeadshotImage(a1.userId, a1.hasSecondary)
                            end),
                            Size = UDim2.fromScale(0.7, 0.7),
                        }
                    ),
                }
            ),
            Presence = v8,
        }
    )
end