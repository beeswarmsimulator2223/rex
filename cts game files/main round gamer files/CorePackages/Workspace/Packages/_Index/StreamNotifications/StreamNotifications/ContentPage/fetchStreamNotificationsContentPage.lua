-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.ContentPage.fetchStreamNotificationsContentPage
-- Decompile time: 3.80 ms

local Parent = script:FindFirstAncestor("StreamNotifications").Parent
local Url = (require(Parent.Http)).Url
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local FFlagSduiAllowNoConfigsBuilt = (require(Parent.SharedFlags)).FFlagSduiAllowNoConfigsBuilt
local ContentPageConstants = require(script.Parent.ContentPageConstants)
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilities.SduiCapabilities
local ConfigKey = ContentPageConstants.ConfigKey
local u36 = UrlBuilder_3.new({base = Url.NOTIFICATION_URL, path = ContentPageConstants.ApiPath})

return function(a1)
    -- Line: 27
    -- upvalues: Parent (val), SduiCapabilities (val), getSduiApiStore (val), SduiResponseType (val), u36 (val)
    -- upvalues: ConfigKey (val), FFlagSduiAllowNoConfigsBuilt (val), SduiLoadTimer (val)
    -- upvalues: SduiApiStorePostConfigContentType (val)
    -- types: a1: table
    local stream_page = require(Parent.ServiceContractsProto).apppageplatform.notifications.stream_page
    return getSduiApiStore().fetchIfNeeded(
        {
            clearOnEmptyResponse = true,
            replaceOnFetch = true,
            responseType = SduiResponseType.Protobuf,
            url = u36(),
            surfaceKey = ConfigKey,
            configKey = ConfigKey,
            allowNoConfigsBuilt = if not FFlagSduiAllowNoConfigsBuilt then nil else true,
            loadTimer = SduiLoadTimer.createLoadTimer(ConfigKey),
            apiProto = stream_page.StreamPageResponse,
            postConfig = {
                contentType = SduiApiStorePostConfigContentType.Proto,
                protoMessage = stream_page.StreamPageRequest,
                body = stream_page.StreamPageRequest.new({
                    client_capabilities = SduiCapabilities.buildClientCapabilities(),
                    client_attributes = a1,
                }),
            },
        },
        true
    )
end