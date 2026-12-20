-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Models.GiftModelUtils
-- Decompile time: 4.12 ms

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local t = require(Parent.t)
local ItemType = require(Gifting.Enums.ItemType)

require(Gifting.Types)

local u16 = {}

function u16.invalidField(a1, a2) -- Line: 22; types: a1: string
    return (("invalid %*: %*"):format(a1, (tostring(a2))))
end

u16.nonEmptyString = t.intersection(
    t.string,
    function(a1) -- Line: 26; types: a1: string
        return a1 ~= "", "non-empty string expected, got empty string"
    end
)
local u25 = t.interface({itemId = u16.nonEmptyString})
local u31 = t.interface({year = t.number, month = t.number, day = t.number})
local u35 = t.interface({userId = t.number})
local u41 = t.interface({
    areFriends = t.boolean,
    mutualFriendsCount = t.number,
    userAccountSinceYear = t.number,
})

function u16.formatList(a1, a2, a3) -- Line: 51; upvalues: t (val); types: a1: string, a3: function
    local v1, v2
    local v3, v4 = t.table(a2)

    if not v3 then
        return nil, (("%*: %*"):format(a1, v4))
    end

    local v5 = {}

    for i, j in a2 do
        v1, v2 = a3(j)

        if v1 == nil then
            return nil, (("%*[%*]: %*"):format(a1, i, v2))
        end

        table.insert(v5, v1)
    end

    return v5
end

function u16.formatItem(a1) -- Line: 68; upvalues: u25 (val), ItemType (val), u16 (val)
    local v1, v2 = u25(a1)

    if not v1 then
        return nil, (("item: %*"):format(v2))
    end

    local v3 = ItemType.fromValue(a1.itemType)

    if v3 ~= nil and v3 ~= ItemType.Invalid then
        return {itemType = v3, itemId = a1.itemId}
    end

    return nil, u16.invalidField("itemType", a1.itemType)
end

function u16.formatDateInfo(a1) -- Line: 85; upvalues: u31 (val)
    local v1, v2 = u31(a1)

    if not v1 then
        return nil, (("date: %*"):format(v2))
    end

    return {year = a1.year, month = a1.month, day = a1.day}
end

function u16.formatGiftSenderInfo(a1) -- Line: 99; upvalues: u35 (val)
    local v1, v2 = u35(a1)

    if not v1 then
        return nil, (("sender: %*"):format(v2))
    end

    return {
        userId = a1.userId,
        username = a1.username or "",
        displayName = a1.displayName or "",
    }
end

function u16.formatUserRelationshipDetail(a1) -- Line: 113; upvalues: u41 (val), u16 (val), t (val)
    local v1, v2 = u41(a1)

    if not v1 then
        return nil, (("userRelationshipDetail: %*"):format(v2))
    end

    if a1.friendSinceDate ~= nil then
        local v3, v4 = u16.formatDateInfo(a1.friendSinceDate)

        if v3 == nil then
            return nil, (("userRelationshipDetail.friendSinceDate: %*"):format(v4))
        end
    end

    return {
        areFriends = a1.areFriends,
        mutualFriendsCount = a1.mutualFriendsCount,
        friendSinceYear = if not t.number(a1.friendSinceYear) then nil else a1.friendSinceYear,
        friendSinceDate = nil,
        userAccountSinceYear = a1.userAccountSinceYear,
    }
end

return u16