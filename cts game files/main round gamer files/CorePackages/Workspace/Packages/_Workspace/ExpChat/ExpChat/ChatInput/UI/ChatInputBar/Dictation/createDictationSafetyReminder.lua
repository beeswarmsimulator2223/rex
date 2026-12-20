-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.createDictationSafetyReminder
-- Decompile time: 5.40 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local getFFlagExpChatProtectedChatInternalAPIs = require(Parent.SharedFlags).getFFlagExpChatProtectedChatInternalAPIs
local getTextAndTranslation = require(ExpChat.getTextAndTranslation)
local isFullyFilteredText = require(script.Parent.isFullyFilteredText)

local function getMessageText(a1)
    -- Line: 29
    -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (val)
    -- types: a1: userdata
    local TextInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
        a1.Text
    else
        a1.TextInternal
    return TextInternal or ""
end

local function getDisplayedText(a1) -- Line: 38; upvalues: getTextAndTranslation (val); types: a1: userdata
    return getTextAndTranslation(a1) or ""
end

local function trim(a1) -- Line: 43; types: a1: string
    return (string.gsub(a1, "^%s*(.-)%s*$", "%1"))
end

return function(a1)
    -- Line: 47
    -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (val), isFullyFilteredText (val), getTextAndTranslation (val)
    -- types: a1: table
    local clock = a1.clock

    if not clock then
        clock = os.clock
    end

    local u3 = false
    local u4 = {}
    local u5 = {}

    local function prune(a1) -- Line: 53; upvalues: u4 (val), u5 (val); types: a1: number
        for i = #u4, 1, -1 do
            if 30 < a1 - u4[i].at then
                table.remove(u4, i)
            end
        end

        for j, k in u5 do
            if 30 < a1 - k.at then
                u5[j] = nil
            end
        end
    end

    return {
        trackContinuousSend = function(a1) -- Line: 66; upvalues: u3 (ref), clock (val), prune (val), u4 (val); types: a1: string
            if u3 then
                return
            end

            local v1 = clock()
            prune(v1)

            table.insert(
                u4,
                {text = string.gsub(a1, "^%s*(.-)%s*$", "%1"), at = v1}
            )
        end,
        onOutgoingMessage = function(a1)
            -- Line: 75
            -- upvalues: u3 (ref), u4 (val), getFFlagExpChatProtectedChatInternalAPIs (upval), u5 (val)
            -- types: a1: userdata
            if not u3 and #u4 ~= 0 then
                local v1 = string.gsub((if not getFFlagExpChatProtectedChatInternalAPIs() then a1.Text else a1.TextInternal) or "", "^%s*(.-)%s*$", "%1")

                for i, j in u4 do
                    if j.text == v1 then
                        table.remove(u4, i)

                        u5[a1.MessageId] = j

                        return
                    end
                end
            end
        end,
        onIncomingMessage = function(a1_2)
            -- Line: 89
            -- upvalues: u5 (val), u3 (ref), isFullyFilteredText (upval), getTextAndTranslation (upval), u4 (val)
            -- upvalues: a1 (val)
            -- types: a1_2: userdata
            local v1 = u5[a1_2.MessageId]

            if v1 == nil or a1_2.Status == Enum.TextChatMessageStatus.Sending then
                return
            end

            u5[a1_2.MessageId] = nil

            if not u3 and a1_2.Status == Enum.TextChatMessageStatus.Success then
                if isFullyFilteredText(v1.text, (string.gsub(getTextAndTranslation(a1_2) or "", "^%s*(.-)%s*$", "%1"))) then
                    u3 = true
                    table.clear(u4)
                    table.clear(u5)
                    a1.onTriggered()
                end
            end
        end,
    }
end