-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Badges.Badges.BadgesSeeAllPage.fetchBadgesSeeAllPageIfNeeded
-- Decompile time: 3.16 ms

local Badges = script:FindFirstAncestor("Badges")
local Parent = Badges.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getBadgesSeeAllPageKey = require(Badges.BadgesSeeAllPage.getBadgesSeeAllPageKey)

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: getBadgesSeeAllPageKey (val), Parent (val), Badges (val), SduiSharedUtilities (val)
    -- upvalues: getSduiApiStore (val), SduiResponseType (val), AppPage (val)
    -- types: a1: string, a3: boolean?
    local v1 = getBadgesSeeAllPageKey(a1)
    local ServiceContractsProto = require(Parent.ServiceContractsProto)
    local badges_see_all = ServiceContractsProto.apppageplatform.badges.badges_see_all
    local getBadgesSeeAllPostUrl = require(Badges.BadgesSeeAllPage.getBadgesSeeAllPostUrl)
    local BadgesSeeAllPageConstants = require(Badges.BadgesSeeAllPage.BadgesSeeAllPageConstants)
    local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
    local SduiCapabilities = SduiSharedUtilities.SduiCapabilities
    local u28 = getBadgesSeeAllPostUrl()
    local PageEntryFormat = ServiceContractsProto.apppageplatform.shared.page_entry_content.PageEntryFormat

    local function buildBody(a1_2)
        -- Line: 33
        -- upvalues: badges_see_all (val), a1 (val), BadgesSeeAllPageConstants (val), PageEntryFormat (val)
        -- upvalues: SduiCapabilities (val)
        -- types: a1_2: string?
        local new = badges_see_all.BadgesSeeAllRequest.new
        local v1 = {universe_id = tonumber(a1)}
        v1.cursor = if not a1_2 then nil else if a1_2 == "" then nil else a1_2
        v1.page_size = BadgesSeeAllPageConstants.RequestPageSize
        v1.page_entry_format = PageEntryFormat.toNumber("PAGE_ENTRY_FORMAT_UNIVERSAL")
        v1.client_capabilities = SduiCapabilities.buildClientCapabilities()

        return (new(v1))
    end

    local function nextCursor(a1) -- Line: 44; types: a1: table?
        local pagination = a1 and a1.pagination and a1.pagination.next_cursor

        if pagination and pagination ~= "" then
            return pagination
        end

        return nil
    end

    ;(getSduiApiStore()).fetchIfNeeded(
        {
            responseType = SduiResponseType.Protobuf,
            url = u28,
            surfaceKey = AppPage.BadgesSeeAll,
            configKey = v1,
            loadTimer = a2,
            apiProto = badges_see_all.BadgesSeeAllV2Response,
            postConfig = {
                contentType = SduiApiStorePostConfigContentType.Proto,
                protoMessage = badges_see_all.BadgesSeeAllRequest,
                body = buildBody(nil),
            },
            buildNextPageUrl = function(a1) -- Line: 64; upvalues: u28 (val); types: a1: table?
                local pagination = a1 and a1.pagination and a1.pagination.next_cursor

                if if not pagination then nil else if pagination == "" then nil else pagination then
                    return u28
                end

                return nil
            end,
            buildNextPagePostBody = function(a1) -- Line: 67; upvalues: buildBody (val); types: a1: table?
                local pagination = a1 and a1.pagination and a1.pagination.next_cursor
                local v1 = if not pagination then nil else if pagination == "" then nil else pagination

                if v1 then
                    return (buildBody(v1))
                end

                return nil
            end,
        },
        a3
    )

    return u28
end