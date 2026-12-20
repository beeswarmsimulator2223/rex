-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Telemetry.GameJoinCardTTI
-- Decompile time: 2.14 ms

local Parent = (script:FindFirstAncestor("GameJoinCard")).Parent
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local u10 = {
    MobileCardMounted = "MobileGameJoinCardOpened_Mounted",
    MobileBannerMounted = "MobileGameJoinCardOpened_BannerLoaded",
    PeopleListMounted = "PeopleListContextualMenuOpen_Mounted",
}
local u11 = {MobileGameJoinCard = "mobile_game_join_card", PeopleListContextualMenu = "people_list_contextual_menu"}
local v1 = {EventName = u10, Surface = u11}
local u13 = nil

function v1.trackMobileCardClickStart()
    -- Line: 48
    -- upvalues: u13 (ref), TimeToInteractiveTracker (val), u10 (val), u11 (val)
    u13 = tick() * 1000
    TimeToInteractiveTracker.trackStart(u10.MobileCardMounted, true)

    TimeToInteractiveTracker.updateMetadata(
        u10.MobileCardMounted,
        {category = "social_game_join_card", page = u11.MobileGameJoinCard}
    )

    TimeToInteractiveTracker.trackStart(u10.MobileBannerMounted, true)

    TimeToInteractiveTracker.updateMetadata(
        u10.MobileBannerMounted,
        {category = "social_game_join_card", page = u11.MobileGameJoinCard}
    )
end

function v1.consumeMobileCardClickStartMs() -- Line: 64; upvalues: u13 (ref)
    local v1 = u13
    u13 = nil

    return v1
end

function v1.trackCardMounted() -- Line: 70; upvalues: TimeToInteractiveTracker (val), u10 (val)
    TimeToInteractiveTracker.trackEnd(u10.MobileCardMounted)
end

function v1.trackBannerLoaded() -- Line: 74; upvalues: TimeToInteractiveTracker (val), u10 (val)
    TimeToInteractiveTracker.trackEnd(u10.MobileBannerMounted)
end

function v1.trackPeopleListClickStart() -- Line: 78; upvalues: TimeToInteractiveTracker (val), u10 (val), u11 (val)
    TimeToInteractiveTracker.trackStart(u10.PeopleListMounted, true)

    TimeToInteractiveTracker.updateMetadata(
        u10.PeopleListMounted,
        {category = "social_game_join_card", page = u11.PeopleListContextualMenu}
    )
end

function v1.trackPeopleListMounted() -- Line: 86; upvalues: TimeToInteractiveTracker (val), u10 (val)
    TimeToInteractiveTracker.trackEnd(u10.PeopleListMounted)
end

return v1