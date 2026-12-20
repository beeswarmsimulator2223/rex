-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Badges.Badges.BadgeDetailsPage.fetchBadgeDetailsPage
-- Decompile time: 2.44 ms

local Players = game:GetService("Players")
local Badges = script:FindFirstAncestor("Badges")
local Parent = Badges.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getBadgeDetailsPageKey = require(script.Parent.getBadgeDetailsPageKey)

local function getLocalPlayerUserId() -- Line: 12; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return nil
    end

    local UserId = LocalPlayer.UserId

    if UserId <= 0 then
        return nil
    end

    return (tostring(UserId))
end

return function(a1, a2)
    -- Line: 24
    -- upvalues: Players (val), Parent (val), Badges (val), SduiSharedUtilities (val), getSduiApiStore (val)
    -- upvalues: SduiResponseType (val), AppPage (val), getBadgeDetailsPageKey (val)
    -- types: a1: string
    local v1
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        local UserId = LocalPlayer.UserId
        v1 = if not (UserId <= 0) then tostring(UserId) else nil
    else
        v1 = nil
    end

    local ServiceContractsProto = require(Parent.ServiceContractsProto)
    local badge_details_page = ServiceContractsProto.apppageplatform.badges.badge_details_page
    local getBadgeDetailsPostUrl = require(Badges.BadgesSeeAllPage.getBadgeDetailsPostUrl)
    local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
    local SduiCapabilities = SduiSharedUtilities.SduiCapabilities
    local v2 = getBadgeDetailsPostUrl()
    local PageEntryFormat = ServiceContractsProto.apppageplatform.shared.page_entry_content.PageEntryFormat
    local v3 = badge_details_page.BadgeDetailsPageRequest.new({
        badge_id = tonumber(a1),
        user_id = if not v1 then nil else tonumber(v1),
        page_entry_format = PageEntryFormat.toNumber("PAGE_ENTRY_FORMAT_UNIVERSAL"),
        client_capabilities = SduiCapabilities.buildClientCapabilities(),
    })

    ;(getSduiApiStore()).fetchIfNeeded({
        responseType = SduiResponseType.Protobuf,
        url = v2,
        surfaceKey = AppPage.BadgeDetails,
        configKey = getBadgeDetailsPageKey(a1),
        loadTimer = a2,
        apiProto = badge_details_page.BadgeDetailsPageV2Response,
        postConfig = {
            contentType = SduiApiStorePostConfigContentType.Proto,
            protoMessage = badge_details_page.BadgeDetailsPageRequest,
            body = v3,
        },
    })
end