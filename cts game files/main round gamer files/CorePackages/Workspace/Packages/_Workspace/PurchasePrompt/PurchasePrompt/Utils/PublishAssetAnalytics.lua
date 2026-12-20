-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.PublishAssetAnalytics
-- Decompile time: 4.23 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local u5 = {
    ItemType = {Asset = "Asset", Outfit = "Outfit"},
    Section = {
        BuyCreationPage = "buy_creation_page",
        BuyItemModal = "buy_item_modal",
        ProcessCompleteModal = "process_complete_modal",
    },
    Action = {FieldTouched = "field_touched", ButtonClicked = "button_clicked", PageLoad = "page_load"},
    Element = {
        Name = "name",
        Description = "description",
        X = "x",
        Expand = "expand",
        Buy = "buy",
        Cancel = "cancel",
    },
}
local u10 = nil
local u11 = nil

local function sendEvent(a1, a2, a3)
    -- Line: 34
    -- upvalues: RbxAnalyticsService (val), u10 (ref), u11 (ref)
    -- types: a1: string, a2: string, a3: string?
    RbxAnalyticsService:SendEventDeferred(
        "client",
        "publish_avatar_prompt",
        "iec_funnel_user_creation",
        {
            section = a1,
            action = a2,
            element = a3,
            itemType = u10,
            itemSubType = u11,
            universeid = tostring(game.GameId),
            placeid = tostring(game.PlaceId),
            sessionid = RbxAnalyticsService:GetSessionId(),
        }
    )
end

function u5.setItemDetails(a1, a2) -- Line: 47; upvalues: u10 (ref), u11 (ref); types: a1: string?, a2: string?
    u10 = a1
    u11 = a2
end

function u5.sendPageLoad(a1) -- Line: 52; upvalues: sendEvent (val), u5 (val)
    sendEvent(a1, u5.Action.PageLoad)
end

function u5.sendFieldTouched(a1, a2) -- Line: 56; upvalues: sendEvent (val), u5 (val)
    sendEvent(a1, u5.Action.FieldTouched, a2)
end

function u5.sendButtonClicked(a1, a2) -- Line: 60; upvalues: sendEvent (val), u5 (val)
    sendEvent(a1, u5.Action.ButtonClicked, a2)
end

return u5