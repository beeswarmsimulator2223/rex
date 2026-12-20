-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui.fetchGroupPeekPage
-- Decompile time: 1.37 ms

local GroupPeekSdui = script:FindFirstAncestor("GroupPeekSdui")
local Parent = GroupPeekSdui.Parent
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilities.SduiCapabilities
local GroupPeekSduiConstants = require(GroupPeekSdui.GroupPeekSduiConstants)
local getGroupPeekPageUrl = require(GroupPeekSdui.getGroupPeekPageUrl)

return function(a1, a2)
    -- Line: 19
    -- upvalues: getGroupPeekPageUrl (val), GroupPeekSduiConstants (val), SduiLoadTimer (val), Parent (val)
    -- upvalues: SduiCapabilities (val), getSduiTemplateStore (val), getSduiApiStore (val), SduiResponseType (val)
    -- upvalues: SduiApiStorePostConfigContentType (val)
    -- types: a1: string, a2: boolean?
    local v1 = getGroupPeekPageUrl(a1)
    local v2 = GroupPeekSduiConstants.getConfigKey(a1)
    local AppPage = GroupPeekSduiConstants.AppPage
    local v3 = SduiLoadTimer.createLoadTimer(AppPage)
    local group_peek_page = require(Parent.ServiceContractsProto).apppageplatform.groups.group_peek_page

    return (getSduiApiStore()).fetchIfNeeded(
        {
            enableTemplateCache = true,
            staleTimeSec = 30,
            responseType = SduiResponseType.ProtobufJson,
            url = v1,
            surfaceKey = AppPage,
            configKey = v2,
            loadTimer = v3,
            apiProto = group_peek_page.GroupPeekPageResponse,
            postConfig = {
                contentType = SduiApiStorePostConfigContentType.Proto,
                protoMessage = group_peek_page.GroupPeekPageRequest,
                body = {
                    group_id = a1,
                    client_capabilities = SduiCapabilities.buildClientCapabilities(),
                    cached_roblox_component_to_template_id = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage),
                },
            },
        },
        a2
    )
end