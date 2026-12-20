-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.AutocompleteDropdown.useEmojiDropdownDismissAnalytics
-- Decompile time: 4.55 ms

local HttpService = game:GetService("HttpService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local EmojiList = require(Parent.EmojiList)
local ExpChatShared = require(Parent.ExpChatShared)
local Constants = require(ExpChat.PresetChat.Constants)
local emojiUnicodeToId = require(ExpChat.PresetChat.emojiUnicodeToId)

return function(a1, a2, a3)
    -- Line: 23
    -- upvalues: React (val), emojiUnicodeToId (val), EmojiList (val), ExpChatShared (val), Constants (val)
    -- upvalues: HttpService (val)
    -- types: a1: boolean, a2: table
    local u6 = React.useRef(nil)
    local v1 = {a3}
    local u12 = React.useCallback(
        function()
            -- Line: 30
            -- upvalues: u6 (val), a3 (val), emojiUnicodeToId (upval), EmojiList (upval), ExpChatShared (upval)
            -- upvalues: Constants (upval), HttpService (upval)
            local current = u6.current

            if current == nil then
                return
            end

            local v1 = {}

            for i, j in current.lastVisibleResults do
                v1[j] = i - 1
            end

            local current_2 = if not a3 then nil else a3.current
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for k, n in current.seenOrder, v3, v4 do
                table.insert(
                    v2,
                    {
                        emoji_id = emojiUnicodeToId(EmojiList[n].base),
                        index = v1[n] or -1,
                        click = if n ~= current_2 then 0 else 1,
                    }
                )
            end

            u6.current = nil

            if a3 then
                a3.current = nil
            end

            ExpChatShared.Analytics:TelemetryLogEvent(
                ExpChatShared.Analytics.ExpChatPresetActionConfig,
                {
                    event_type = Constants.Analytics.EventTypes.Dismiss,
                    component = Constants.Analytics.Components.EmojiDropdown,
                    preset_items = HttpService:JSONEncode(v2),
                },
                Constants.Analytics.ExtendedStandardizedFields
            )
        end,
        v1
    )
    local v2 = {a1, a2, a3, u12}

    React.useEffect(
        function() -- Line: 63; upvalues: a1 (val), u12 (val), u6 (val), a3 (val), a2 (val)
            if not a1 then
                u12()
                return
            end

            local current = u6.current

            if current == nil then
                u6.current = {seenOrder = {}, seenSet = {}, lastVisibleResults = {}}

                if a3 then
                    a3.current = nil
                end
            end

            for i, j in a2 do
                if not current.seenSet[j] then
                    current.seenSet[j] = true
                    table.insert(current.seenOrder, j)
                end
            end

            current.lastVisibleResults = table.clone(a2)
        end,
        v2
    )

    v2 = {u12}
    React.useEffect(
        function() -- Line: 88; upvalues: u12 (val)
            return u12
        end,
        v2
    )
end