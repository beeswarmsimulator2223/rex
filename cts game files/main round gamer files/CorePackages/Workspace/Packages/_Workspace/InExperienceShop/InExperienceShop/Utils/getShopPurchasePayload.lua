-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.getShopPurchasePayload
-- Decompile time: 5.75 ms

local HttpService = game:GetService("HttpService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local FFlagCategoryLoggingInShopPurchase = require(InExperienceShop.Flags.FFlagCategoryLoggingInShopPurchase)
local FFlagEnableNotificationsBuyModalSurface = require(InExperienceShop.Flags.FFlagEnableNotificationsBuyModalSurface)

require(InExperienceShop.Types)

local u24 = HttpService:JSONEncode("__SHOP_PURCHASE_LOCATION__")
local u25 = {
    "categoryGroup",
    "categoryPosition",
    "gridPositionRow",
    "gridPositionColumn",
    "categoryName",
    "stableCategoryId",
}

local function encodeLocation(a1) -- Line: 39; upvalues: HttpService (val), u25 (val)
    local v1 = {(("\"locationType\":%*"):format((HttpService:JSONEncode("personalizedShop"))))}

    if a1 ~= nil then
        local v2

        for i, j in u25 do
            v2 = a1[j]

            if v2 ~= nil then
                table.insert(v1, (("%*:%*"):format(HttpService:JSONEncode(j), (HttpService:JSONEncode(v2)))))
            end
        end
    end

    return "{" .. (table.concat(v1, ",")) .. "}"
end

local function encodePayload(a1) -- Line: 52; upvalues: HttpService (val), u24 (val), encodeLocation (val)
    local v1 = HttpService:JSONEncode({
        surface = {
            scopeType = "inExperience",
            location = "__SHOP_PURCHASE_LOCATION__",
            universeId = game.GameId,
            placeId = game.PlaceId,
        },
    })
    local v2, v3 = string.find(v1, u24, 1, true)
    local v4 = false

    if v2 ~= nil then
        v4 = v3 ~= nil
    end

    assert(v4, "location placeholder missing from shop purchase payload")

    return (string.sub(v1, 1, v2 - 1))
        .. (encodeLocation(a1)) .. string.sub(v1, v3 + 1)
end

local function encodeSurface(a1) -- Line: 68; upvalues: HttpService (val), u24 (val); types: a1: string
    local v1 = HttpService:JSONEncode({
        surface = {
            scopeType = "inExperience",
            location = "__SHOP_PURCHASE_LOCATION__",
            universeId = game.GameId,
            placeId = game.PlaceId,
        },
    })
    local v2, v3 = string.find(v1, u24, 1, true)
    local v4 = false

    if v2 ~= nil then
        v4 = v3 ~= nil
    end

    assert(v4, "location placeholder missing from shop purchase payload")

    return (string.sub(v1, 1, v2 - 1)) .. a1 .. string.sub(v1, v3 + 1)
end

local u62 = if not FFlagEnableNotificationsBuyModalSurface then
    HttpService:JSONEncode({
        surface = {
            scopeType = "inExperience",
            universeId = game.GameId,
            placeId = game.PlaceId,
            location = {locationType = "personalizedShop"},
        },
    })
else
    encodeSurface(
        "{"
            .. (table.concat(
                {(("\"locationType\":%*"):format((HttpService:JSONEncode("personalizedShop"))))},
                ","
            ))
                .. "}"
    )

local function encodeFreeTrialPayload(a1)
    -- Line: 100
    -- upvalues: encodeSurface (val), HttpService (val)
    -- types: a1: string
    return (encodeSurface("{" .. (("\"locationType\":%*,"):format((HttpService:JSONEncode(a1)))) .. (("\"feature\":%*"):format((HttpService:JSONEncode("FreeTrials")))) .. "}"))
end

return function(a1, a2)
    -- Line: 109
    -- upvalues: FFlagEnableNotificationsBuyModalSurface (val), encodeSurface (val), HttpService (val)
    -- upvalues: FFlagCategoryLoggingInShopPurchase (val), encodePayload (val), u62 (val)
    -- types: a2: string?
    if FFlagEnableNotificationsBuyModalSurface and a2 ~= nil then
        return (encodeSurface("{" .. (("\"locationType\":%*,"):format((HttpService:JSONEncode(a2)))) .. (("\"feature\":%*"):format((HttpService:JSONEncode("FreeTrials")))) .. "}"))
    end

    if FFlagCategoryLoggingInShopPurchase then
        return (encodePayload(a1))
    end

    return u62
end