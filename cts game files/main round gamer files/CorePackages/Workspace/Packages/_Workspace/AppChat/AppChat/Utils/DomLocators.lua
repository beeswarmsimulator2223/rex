-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.DomLocators
-- Decompile time: 5.68 ms

local u0 = {}

local function coerceToString(a1) -- Line: 33
    if a1 == nil then
        return ""
    end

    return (tostring(a1))
end

function u0.sanitizeSegment(a1) -- Line: 40
    return ((if a1 ~= nil then tostring(a1) else ""):gsub("%s+", "_"):gsub("[^%w_]", ""))
end

function u0.build(a1) -- Line: 51; upvalues: u0 (val); types: a1: table
    local v1
    local v2 = {}

    for i, j in a1 do
        v1 = u0.sanitizeSegment(j)

        if v1 ~= "" then
            table.insert(v2, v1)
        end
    end

    return table.concat(v2, "-")
end

function u0.chatLandingTopBarIconButton(a1) -- Line: 62; upvalues: u0 (val); types: a1: string
    return u0.build({"chat", "chatLanding", "topBar", "button", a1})
end

function u0.appChatLoadingOverlayBackButton() -- Line: 72; upvalues: u0 (val)
    return u0.build({"chat", "loadingOverlay", "button", "back"})
end

function u0.chatLandingConversationListHeader(a1) -- Line: 81; upvalues: u0 (val); types: a1: string
    return u0.build({"chat", "chatLanding", "conversationList", "conversationListHeader", a1})
end

function u0.chatLandingConversationEntry(a1) -- Line: 91; upvalues: u0 (val); types: a1: string
    return u0.build({"chat", "chatLanding", "conversationList", "conversationEntry", a1})
end

function u0.chatLandingConversationEntrySquadButton(a1) -- Line: 101; upvalues: u0 (val); types: a1: string
    return u0.build({
        "chat",
        "chatLanding",
        "conversationList",
        "conversationEntry",
        "button",
        (("squad_%*"):format(a1)),
    })
end

function u0.chatDetailsTopBarActionButton(a1) -- Line: 112; upvalues: u0 (val); types: a1: string
    return u0.build({"chat", "chatDetails", "topBar", "button", a1})
end

function u0.chatDetailsListActionButton(a1) -- Line: 122; upvalues: u0 (val); types: a1: string
    return u0.build({"chat", "chatDetails", "detailsList", "button", a1})
end

function u0.chatDetailsParticipantMoreButton(a1) -- Line: 132; upvalues: u0 (val); types: a1: string
    return u0.build({
        "chat",
        "chatDetails",
        "detailsList",
        "participantList",
        "participantEntry",
        "button",
        (("%*_moreDetails"):format(a1)),
    })
end

function u0.chatConversationTopBarButton(a1) -- Line: 144; upvalues: u0 (val); types: a1: string
    return u0.build({"chat", "chatConversation", "topBar", "button", a1})
end

function u0.chatConversationSystemMessageCard(a1) -- Line: 154; upvalues: u0 (val)
    return u0.build({
        "chat",
        "chatConversation",
        "messageList",
        "systemMessageCard",
        if type(a1) ~= "table" then a1 else table.concat(a1, "_"),
    })
end

function u0.chatConversationSystemMessage(a1) -- Line: 164; upvalues: u0 (val); types: a1: string
    return u0.build({"chat", "chatConversation", "messageList", "systemMessageText", a1})
end

function u0.selectChatMembersUserCellWithCheckbox(a1, a2)
    -- Line: 174
    -- upvalues: u0 (val)
    -- types: a1: string, a2: boolean
    return u0.build({
        "chat",
        "selectChatMembers",
        "friendsList",
        "userCellWithCheckbox",
        "checkbox",
        (("%*_%*"):format(a1, if not a2 then "unchecked" else "checked")),
    })
end

function u0.selectChatMembersSearchInput(a1) -- Line: 185; upvalues: u0 (val); types: a1: string?
    return u0.build({"chat", "selectChatMembers", "searchBar", "textInput", a1})
end

function u0.selectChatMembersTopBarActionButton(a1) -- Line: 195; upvalues: u0 (val); types: a1: string
    return u0.build({"chat", "selectChatMembers", "topBar", "button", a1})
end

return u0