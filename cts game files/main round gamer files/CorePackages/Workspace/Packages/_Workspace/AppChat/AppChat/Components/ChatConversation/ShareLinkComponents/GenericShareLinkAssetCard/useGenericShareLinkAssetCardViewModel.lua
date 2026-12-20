-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.GenericShareLinkAssetCard.useGenericShareLinkAssetCardViewModel
-- Decompile time: 9.33 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useAssetFetchStatus = require(Parent.RoactUtils).Hooks.useAssetFetchStatus
local AppTelemetryLayer = require(AppChat.Telemetry.Layers.AppTelemetryLayer)
local AssetCardTypes = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardTypes)
local GenericShareLinkTelemetryEvents = require(script.Parent.GenericShareLinkTelemetryEvents)
local GetShareLinkV2Store = require(AppChat.Stores.GetShareLinkV2Store)

require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)

local FFlagAppChatGenericShareLinkPreview = require(AppChat.Flags.FFlagAppChatGenericShareLinkPreview)
require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.ShareLinkClassification)

local ShareLinkV2Enums = require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.ShareLinkV2Enums)
local loadFoundationCloudAsset = require(AppChat.Utils.loadFoundationCloudAsset)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)

local function toAbsoluteUrl(a1) -- Line: 46; types: a1: string
    if string.match(a1, "^%a[%w+.-]*://") then
        return a1
    end

    return (("https://%*"):format(a1))
end

local function openInApp(a1) -- Line: 53; upvalues: Parent (val); types: a1: string
    local LinkingProtocol = require(Parent.LinkingProtocol)
    local DeepLinkSource = LinkingProtocol.Enums.DeepLinkSource
    local default = LinkingProtocol.LinkingProtocol.default

    if default:isInternalDlicEnabled() then
        local v1 = default:createInternalDlic(a1, DeepLinkSource.LuaInternal)

        if v1 ~= nil and v1 ~= "" then
            default:detectDeeplinkIntent(v1)
            return
        end
    end

    default:detectURL(a1)
end

return function(a1)
    -- Line: 69
    -- upvalues: React (val), loadFoundationCloudAsset (val), useLocalization (val), useIsInExperience (val)
    -- upvalues: useTelemetry (val), AppTelemetryLayer (val), ShareLinkV2Enums (val), GetShareLinkV2Store (val)
    -- upvalues: GenericShareLinkTelemetryEvents (val), Parent (val), openInApp (val)
    -- upvalues: FFlagAppChatGenericShareLinkPreview (val), useAssetFetchStatus (val), AssetCardTypes (val)
    -- types: a1: table
    local status, title
    local u5 = React.useMemo(
        function() -- Line: 70; upvalues: loadFoundationCloudAsset (upval)
            return Content.fromUri((loadFoundationCloudAsset("pictograms/logo")))
        end,
        {}
    )
    local u8 = useLocalization({errorText = "Feature.Chat.Label.ContentLoadingFailed"})
    local u10 = useIsInExperience()
    local v1 = useTelemetry(AppTelemetryLayer.Context)
    local u18 = React.useRef(v1)
    u18.current = v1
    local linkId = a1.linkId
    local linkType = a1.linkType

    if not linkType then
        linkType = ShareLinkV2Enums.LinkType.Unknown
    end

    if not a1.isInvalid then
        status = ShareLinkV2Enums.Status.Valid
    else
        status = a1.status

        if not status then
            status = ShareLinkV2Enums.Status.Invalid
        end
    end

    local v2 = {linkId, linkType, status}
    React.useEffect(
        function()
            -- Line: 92
            -- upvalues: GetShareLinkV2Store (upval), linkId (val), u18 (val), GenericShareLinkTelemetryEvents (upval)
            -- upvalues: linkType (val), status (val)
            if GetShareLinkV2Store(false).claimFirstRenderLog(linkId) then
                u18.current.emit(
                    GenericShareLinkTelemetryEvents.Rendered,
                    {linkType = linkType, status = status}
                )
            end
        end,
        v2
    )

    local url = a1.url
    local u59 = if not string.match(url, "^%a[%w+.-]*://") then ("https://%*"):format(url) else url
    local u63, u64 = React.useState(false)
    local useEffect_2 = React.useEffect
    local v3 = {u10, a1.isInvalid, u59}

    useEffect_2(
        function() -- Line: 105; upvalues: u10 (val), a1 (val), u64 (val), Parent (upval), u59 (val)
            if not u10 and not a1.isInvalid then
                local u3 = false
                u64(false)

                ;((require(Parent.LinkingProtocol).LinkingProtocol.default:isURLRegistered(u59)):catch(function()
                    -- Line: 116
                    return false
                end)):andThen(function(a1) -- Line: 119; upvalues: u3 (ref), u64 (upval); types: a1: boolean
                    if not u3 then
                        u64(a1 == true)
                    end
                end)

                return function() -- Line: 125; upvalues: u3 (ref)
                    u3 = true
                end
            end

            u64(false)

            return nil
        end,
        v3
    )

    local useMemo_2 = React.useMemo
    v3 = {u10, a1.isInvalid, u63, u59, linkType}
    local u89 = useMemo_2(
        function()
            -- Line: 130
            -- upvalues: u10 (val), a1 (val), u63 (val), u18 (val), GenericShareLinkTelemetryEvents (upval)
            -- upvalues: linkType (val), openInApp (upval), u59 (val)
            if not u10 and not a1.isInvalid and u63 then
                return function()
                    -- Line: 134
                    -- upvalues: u18 (upval), GenericShareLinkTelemetryEvents (upval), linkType (upval)
                    -- upvalues: openInApp (upval), u59 (upval)
                    u18.current.emit(
                        GenericShareLinkTelemetryEvents.Tapped,
                        {linkType = linkType}
                    )

                    openInApp(u59)
                end
            end

            return nil
        end,
        v3
    )
    local preview = if not FFlagAppChatGenericShareLinkPreview then nil else a1.preview
    local u102 = if not preview or not preview.assetId then
        nil
    else
        ("rbxthumb://type=Asset&id=%*&w=%*&h=%*"):format(preview.assetId, 420, 420)
    local u115 = false

    if FFlagAppChatGenericShareLinkPreview then
        local v4 = useAssetFetchStatus(u102)
        local v5 = true

        if v4 ~= Enum.AssetFetchStatus.Failure then
            v5 = v4 == Enum.AssetFetchStatus.TimedOut
        end

        u115 = v5
    end

    if not preview then
        title = nil
    else
        title = preview.title

        if not title then
            title = preview.description
        end
    end

    local description = if not preview then
        nil
    else
        if not preview.title then nil else preview.description

    return (React.useMemo(
        function()
            -- Line: 155
            -- upvalues: a1 (val), AssetCardTypes (upval), u8 (val), u102 (val), u115 (ref), u5 (val), u89 (val)
            -- upvalues: title (val), url (val), description (val)
            if a1.isInvalid then
                return {
                    status = AssetCardTypes.Status.Error,
                    groupShape = a1.groupShape,
                    errorText = u8.errorText,
                    media = {aspectRatio = 2, isSelectable = false},
                }
            end

            local v1 = if not u102 then nil else if u115 then nil else Content.fromUri(u102)

            return {
                status = AssetCardTypes.Status.Ready,
                groupShape = a1.groupShape,
                mediaRef = a1.mediaRef,
                media = {
                    pictogramScale = 1,
                    image = v1 or u5,
                    aspectRatio = if not u102 then 2 else 1,
                    isPictogram = v1 == nil,
                    imageScale = if not v1 then nil else 0.75,
                    onActivated = u89,
                    isSelectable = u89 ~= nil,
                },
                footer = {
                    titleMaxLines = 2,
                    titleText = title or url,
                    subtitleText = description,
                    onActivated = u89,
                },
            }
        end,
        {
            a1.isInvalid,
            a1.groupShape,
            a1.mediaRef,
            u5,
            u8.errorText,
            url,
            u89,
            u102,
            u115,
            title,
            description,
        }
    ))
end