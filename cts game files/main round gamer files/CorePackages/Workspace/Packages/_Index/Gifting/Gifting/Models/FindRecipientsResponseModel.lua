-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Models.FindRecipientsResponseModel
-- Decompile time: 1.96 ms

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local t = require(Parent.t)
local UserRelationship = require(Gifting.Enums.UserRelationship)
local GiftModelUtils = require(Gifting.Models.GiftModelUtils)

require(Gifting.Types)

local u23 = t.interface({userId = t.number})

local function formatRecipientResult(a1)
    -- Line: 29
    -- upvalues: u23 (val), UserRelationship (val), GiftModelUtils (val)
    local v1, v2 = u23(a1)

    if not v1 then
        return nil, (("recipient: %*"):format(v2))
    end

    local v3 = UserRelationship.fromValue(a1.userRelationship)

    if v3 == nil then
        return nil, GiftModelUtils.invalidField("recipient.userRelationship", a1.userRelationship)
    end

    return {
        userId = a1.userId,
        username = a1.username or "",
        displayName = a1.displayName or "",
        thumbnailUrl = a1.thumbnailUrl or "",
        userRelationship = v3,
    }
end

return {
    format = function(self) -- Line: 51; upvalues: GiftModelUtils (val), formatRecipientResult (val)
        local v1, v2 = GiftModelUtils.formatList(
            "recipients",
            self.recipients or {},
            formatRecipientResult
        )

        if v1 == nil then
            return nil, v2
        end

        return {recipients = v1, nextCursor = self.nextCursor}
    end,
}