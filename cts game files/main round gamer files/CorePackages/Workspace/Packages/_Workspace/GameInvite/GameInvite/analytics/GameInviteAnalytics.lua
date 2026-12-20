-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.analytics.GameInviteAnalytics
-- Decompile time: 18.77 ms

local Parent = (script:FindFirstAncestor("GameInvite")).Parent
local Cryo = require(Parent.Cryo)

game:DefineFastFlag("GameInviteModalIncludeLinkIdInShareButton", false)

local u15 = {}
u15.__index = u15
u15.ButtonName = {
    SettingsHub = "settingsHub",
    ModalPrompt = "modalPrompt",
    GameDetailsMoreMenu = "uaGameDetailsMoreMenu",
    GameDetailsPlayWithFriendsMenu = "uaGameDetailsPlayWithFriendsMenu",
}
u15.EventName = {
    InviteSent = "inputShareGameInviteSent",
    EntryPoint = "inputShareGameEntryPoint",
    LinkGenerated = "linkGenerated",
    ShareButtonClick = "buttonClick",
    InviteSearchFocused = "inviteSearchFocused",
    GameInviteModal = "gameInviteModal",
}
u15.ActionType = {
    ModalOpen = "modalOpen",
    InviteTriggered = "inviteTriggered",
    ModalClose = "modalClose",
    InviteFailure = "inviteFailure",
}
local v1 = {}
local v2 = {}
v2[u15.ButtonName.SettingsHub] = (settings():GetFVariable("LuaShareGameSettingsHubEntryCounter"))
v2[u15.ButtonName.ModalPrompt] = (settings():GetFVariable("LuaShareGameModalPromptEntryCounter"))
v1.EntryPoint = v2
v2 = {}
v2[u15.ButtonName.SettingsHub] = (settings():GetFVariable("LuaShareGameSettingsHubInviteCounter"))
v2[u15.ButtonName.ModalPrompt] = (settings():GetFVariable("LuaShareGameModalPromptInviteCounter"))
v1.InviteSent = v2
u15.DiagCounters = v1

function u15.new() -- Line: 47; upvalues: u15 (val)
    local v1 = {}
    setmetatable(v1, u15)

    return v1
end

function u15.withEventStream(a1, a2) -- Line: 58
    a1._eventStreamImpl = a2
    return a1
end

function u15.withDiag(a1, a2) -- Line: 63
    a1._diagImpl = a2
    return a1
end

function u15.withButtonName(a1, a2) -- Line: 68
    a1._buttonName = a2
    return a1
end

function u15.onActivatedInviteSent(a1, a2, a3, a4, a5, a6) -- Line: 73; upvalues: u15 (val)
    local v1, v2
    local v3 = a1:_getButtonName()
    local v4 = "inGame"

    if a1:_getIsUniversalApp() then
        v4 = "inApp"
    end

    local InviteSent = u15.EventName.InviteSent
    local v5 = table.concat(a4, ",")

    if not a1:_getIsUniversalApp() then
        v1 = tostring(game.PlaceId)
        v2 = tostring(game.GameId)
    else
        v1 = tostring(a5)
        v2 = tostring(a6)
    end

    local v6 = {
        btn = v3,
        placeId = v1,
        gameId = v2,
        conversationId = tostring(a3),
        participants = v5,
    }
    a1:_getEventStream():setRBXEventStream(v4, InviteSent, v6)

    local v7 = u15.DiagCounters.InviteSent[a1:_getButtonName()]

    if v7 then
        a1:_getDiag():reportCounter(v7, 1)
    end
end

function u15.inputShareGameEntryPoint(a1, a2, a3) -- Line: 105; upvalues: u15 (val)
    local v1, v2
    local v3 = a1:_getButtonName()
    local v4 = "inGame"

    if a1:_getIsUniversalApp() then
        v4 = "inApp"
    end

    local EntryPoint = u15.EventName.EntryPoint

    if not a1:_getIsUniversalApp() then
        v1 = tostring(game.PlaceId)
        v2 = tostring(game.GameId)
    else
        v1 = tostring(a2)
        v2 = tostring(a3)
    end

    local v5 = {btn = v3, placeId = v1, gameId = v2}
    a1:_getEventStream():setRBXEventStream(v4, EntryPoint, v5)

    local v6 = u15.DiagCounters.EntryPoint[a1:_getButtonName()]

    if v6 then
        a1:_getDiag():reportCounter(v6, 1)
    end
end

function u15.linkGenerated(a1, a2) -- Line: 133; upvalues: u15 (val); types: a1: table, a2: table
    local LinkGenerated = u15.EventName.LinkGenerated
    local v1 = {
        page = "inGameMenu",
        subpage = "inviteFriendsPage",
        linkType = a2.linkType,
        linkId = a2.linkId,
    }

    a1:_getEventStream():setRBXEventStream("shareLinks", LinkGenerated, v1)
end

function u15.onShareButtonClick(a1, a2) -- Line: 145; upvalues: u15 (val); types: a1: table, a2: number?
    local ShareButtonClick = u15.EventName.ShareButtonClick
    local v1 = {
        btn = "shareServerInviteLink",
        page = "inGameMenu",
        subpage = "inviteFriendsPage",
        isShortUrlEnabled = true,
        linkId = if not game:GetFastFlag("GameInviteModalIncludeLinkIdInShareButton") then nil else a2,
    }

    a1:_getEventStream():setRBXEventStream("shareLinks", ShareButtonClick, v1)
end

function u15.onSearchFocused(a1) -- Line: 158; upvalues: u15 (val)
    local InviteSearchFocused = u15.EventName.InviteSearchFocused
    local v1 = "inGame"
    local v2 = {page = "inGameMenu", subpage = "inviteFriendsPage", btn = a1:_getButtonName()}

    if a1:_getIsUniversalApp() then
        v1 = "inApp"
        v2.page = "inAppGameDetails"
    end

    a1:_getEventStream():setRBXEventStream(v1, InviteSearchFocused, v2)
end

function u15.sendEvent(a1, a2, a3, a4) -- Line: 173; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local Args = a3.Args
    local v1 = {}
    local place_id = if not a1:_getIsUniversalApp() then
        game.PlaceId
    else
        if not a4 then
            game.PlaceId
        else
            if not a4.place_id then game.PlaceId else a4.place_id
    v1.placeId = place_id
    local v2 = join(Args, v1)

    if a4 then
        v2 = Cryo.Dictionary.join(v2, a4)
    end

    ;(a1:_getEventStream()):setRBXEventStream(a2, a3.Type, v2)
end

function u15.sendGameInviteModalEvent(a1, a2, a3) -- Line: 187; upvalues: Cryo (val), u15 (val)
    local v1 = {}
    local place_id = if not a1:_getIsUniversalApp() then
        game.PlaceId
    else
        if not a3 then
            game.PlaceId
        else
            if not a3.place_id then game.PlaceId else a3.place_id
    v1.place_id = place_id

    if a3 then
        v1 = Cryo.Dictionary.join(v1, a3)
    end

    ;(a1:_getEventStream()):setRBXEventStream(a2, u15.EventName.GameInviteModal, v1)
end

function u15:_getEventStream() -- Line: 201
    assert(self._eventStreamImpl, "EventStream implementation not found. Did you forget to construct withEventStream?")
    return self._eventStreamImpl
end

function u15:_getDiag() -- Line: 206
    assert(self._diagImpl, "Diag implementation not found. Did you forget to construct withDiag?")
    return self._diagImpl
end

function u15:_getButtonName() -- Line: 211
    assert(self._buttonName, "ButtonName not found. Did you forget to construct withButtonName?")
    return self._buttonName
end

function u15:_getIsUniversalApp() -- Line: 216; upvalues: u15 (val)
    assert(self._buttonName, "ButtonName not found. Did you forget to construct withButtonName?")

    local v1 = true

    if self._buttonName ~= u15.ButtonName.GameDetailsMoreMenu then
        v1 = self._buttonName == u15.ButtonName.GameDetailsPlayWithFriendsMenu
    end

    return v1
end

return u15