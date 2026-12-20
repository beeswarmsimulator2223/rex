-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Analytics.EditProfileImageAnalytics
-- Decompile time: 4.20 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local sendUnifiedEventLog = AvatarExperienceAnalytics.sendUnifiedEventLog
local sendAXCounterV2 = AvatarExperienceAnalytics.sendAXCounterV2
local reportAvatarEventCounterV1 = AvatarExperienceAnalytics.reportAvatarEventCounterV1
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedLoggingElementNameEnums = AvatarExperienceAnalytics.Enums.UnifiedLoggingElementNameEnums
local UnifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface
local Constants = AvatarExperienceAnalytics.Constants
local FFlagAXUnifiedEventStrictPayloads = (require(Parent.AvatarExperienceFlags)).FFlagAXUnifiedEventStrictPayloads
local v1 = {}
local u31 = {confirm = "R15_UPGRADE_CONFIRM", cancel = "R15_UPGRADE_CANCEL"}

local function buildSaveElementMetadata(a1) -- Line: 76; upvalues: HttpService (val); types: a1: table
    local v1 = {mode = a1.mode, is_plus_subscriber = tostring(a1.isPlusSubscriber)}

    if a1.emoteAssetId ~= nil then
        v1.emote_asset_id = a1.emoteAssetId
    end

    if a1.frameAssetId ~= nil then
        v1.frame_asset_id = tostring(a1.frameAssetId)
    end

    return HttpService:JSONEncode(v1)
end

local function buildSubscribeElementMetadata(a1) -- Line: 93; upvalues: HttpService (val); types: a1: table
    local v1 = {mode = a1.mode, purchase_flow_uuid = a1.purchaseFlowUuid, source = a1.source}

    if a1.frameAssetId ~= nil then
        v1.frame_asset_id = tostring(a1.frameAssetId)
    end

    return HttpService:JSONEncode(v1)
end

function v1.logPageView(a1)
    -- Line: 107
    -- upvalues: sendUnifiedEventLog (val), UnifiedEventLogEnums (val), UnifiedLoggingSurface (val)
    -- upvalues: FFlagAXUnifiedEventStrictPayloads (val), UnifiedLoggingElementNameEnums (val), HttpService (val)
    -- upvalues: sendAXCounterV2 (val)
    -- types: a1: table
    sendUnifiedEventLog({
        action = UnifiedEventLogEnums.MarketplaceUnifiedAction.PAGE_VIEW,
        surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE,
        elementName = if not FFlagAXUnifiedEventStrictPayloads then
            nil
        else
            UnifiedLoggingElementNameEnums.EDIT_PROFILE_IMAGE,
        elementMetadata = HttpService:JSONEncode({mode = a1.mode}),
    })

    sendAXCounterV2(
        "EditProfileImagePageView",
        {mode = a1.mode}
    )
end

function v1.logSave(a1)
    -- Line: 124
    -- upvalues: sendAXCounterV2 (val), sendUnifiedEventLog (val), UnifiedEventLogEnums (val)
    -- upvalues: UnifiedLoggingSurface (val), buildSaveElementMetadata (val), reportAvatarEventCounterV1 (val)
    -- upvalues: Constants (val)
    -- types: a1: table
    sendAXCounterV2(
        "EditProfileImageSave",
        {
            mode = a1.mode,
            is_plus_subscriber = if not a1.isPlusSubscriber then "false" else "true",
            result = tostring(a1.result),
        }
    )

    if a1.result ~= "success" then
        return
    end

    sendUnifiedEventLog({
        elementName = "SAVE",
        action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
        surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE,
        elementMetadata = buildSaveElementMetadata(a1),
    })

    reportAvatarEventCounterV1(Constants.AVATAR_EVENT_COUNTER_NAME.AXUpdateProfilePicture)
end

function v1.logSubscribe(a1)
    -- Line: 145
    -- upvalues: sendUnifiedEventLog (val), UnifiedEventLogEnums (val), UnifiedLoggingSurface (val)
    -- upvalues: buildSubscribeElementMetadata (val), sendAXCounterV2 (val)
    -- types: a1: table
    sendUnifiedEventLog({
        elementName = "SUBSCRIBE",
        action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
        surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE,
        elementMetadata = buildSubscribeElementMetadata(a1),
    })

    sendAXCounterV2(
        "EditProfileImageSubscribe",
        {mode = a1.mode, source = tostring(a1.source)}
    )
end

function v1.logClose(a1)
    -- Line: 159
    -- upvalues: sendUnifiedEventLog (val), UnifiedEventLogEnums (val), UnifiedLoggingSurface (val), HttpService (val)
    -- upvalues: sendAXCounterV2 (val)
    -- types: a1: table
    sendUnifiedEventLog({
        elementName = "CLOSE",
        action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
        surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE,
        elementMetadata = HttpService:JSONEncode({mode = a1.mode, active_view = a1.activeView}),
    })

    sendAXCounterV2(
        "EditProfileImageClose",
        {mode = a1.mode}
    )
end

function v1.logBack(a1)
    -- Line: 175
    -- upvalues: sendUnifiedEventLog (val), UnifiedEventLogEnums (val), UnifiedLoggingSurface (val), HttpService (val)
    -- upvalues: sendAXCounterV2 (val)
    -- types: a1: table
    sendUnifiedEventLog({
        elementName = "BACK",
        action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
        surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE,
        elementMetadata = HttpService:JSONEncode({mode = a1.mode, active_view = a1.activeView, outcome = a1.outcome}),
    })

    sendAXCounterV2(
        "EditProfileImageBack",
        {mode = a1.mode, outcome = tostring(a1.outcome)}
    )
end

function v1.logFetchFailure(a1) -- Line: 193; upvalues: sendAXCounterV2 (val); types: a1: table
    sendAXCounterV2(
        "EditProfileImageFetchFailure",
        {asset_type = tostring(a1.assetType)}
    )
end

function v1.logRetry(a1) -- Line: 199; upvalues: sendAXCounterV2 (val); types: a1: table
    sendAXCounterV2(
        "EditProfileImageRetry",
        {mode = a1.mode, asset_type = tostring(a1.assetType)}
    )
end

function v1.logR15UpgradePromptShown()
    -- Line: 206
    -- upvalues: sendUnifiedEventLog (val), UnifiedEventLogEnums (val), UnifiedLoggingSurface (val)
    -- upvalues: sendAXCounterV2 (val)
    sendUnifiedEventLog({
        elementName = "R15_UPGRADE_PROMPT",
        action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION,
        surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE,
    })

    sendAXCounterV2("EditProfileImageR15UpgradePromptShown")
end

function v1.logR15UpgradePromptInteraction(a1)
    -- Line: 216
    -- upvalues: sendUnifiedEventLog (val), UnifiedEventLogEnums (val), UnifiedLoggingSurface (val), u31 (val)
    -- upvalues: sendAXCounterV2 (val)
    -- types: a1: string
    sendUnifiedEventLog({
        action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
        surface = UnifiedLoggingSurface.EDIT_PROFILE_IMAGE,
        elementName = u31[a1],
    })

    sendAXCounterV2(
        "EditProfileImageR15UpgradePromptInteraction",
        {action = tostring(a1)}
    )
end

return v1