-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Types
-- Decompile time: 6.07 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local t = require(Parent.t)
local FFlagExpChatIdentityDisplayColor = require(ChatUIPrimitives.Flags.FFlagExpChatIdentityDisplayColor)
local FFlagExpChatTextChannelWindowPlayerRoles = require(Parent.SharedFlags).FFlagExpChatTextChannelWindowPlayerRoles
local PlainTextTypes = require(script.Parent.ContentKinds.PlainText.PlainTextTypes)
local PresetTypes = require(script.Parent.ContentKinds.Preset.PresetTypes)
local EmojiTypes = require(script.Parent.ContentKinds.Emoji.EmojiTypes)
local SystemTypes = require(script.Parent.ContentKinds.System.SystemTypes)

require(script.Parent.Identity.IdentityTypes)

local u70 = t.array(
    t.union(
        t.strictInterface({plainText = PlainTextTypes.isValid}),
        t.strictInterface({preset = PresetTypes.isValid}),
        t.strictInterface({emoji = EmojiTypes.isValid}),
        t.strictInterface({system = SystemTypes.isValid})
    )
)
local v1 = t.array(
    t.union(
        t.strictInterface({plainText = PlainTextTypes.isValidDraft}),
        t.strictInterface({preset = PresetTypes.isValidDraft}),
        t.strictInterface({emoji = EmojiTypes.isValidDraft})
    )
)
local v2 = t.interface({
    userId = t.string,
    displayName = t.string,
    displayColor = if not FFlagExpChatIdentityDisplayColor then nil else t.optional(t.Color3),
    roles = if not FFlagExpChatTextChannelWindowPlayerRoles then
        nil
    else
        t.optional(
            t.array(
                t.interface({displayText = t.string, color = t.Color3})
            )
        ),
})
local v3 = t.interface({contents = v1, repliesToIds = t.optional(t.array(t.string))})
local v4 = t.interface({
    id = t.string,
    sentAtUnixMilliseconds = t.number,
    author = t.optional(v2),
    contents = function(a1) -- Line: 149; upvalues: u70 (val)
        local v1, v2 = u70(a1)

        if not v1 then
            return false, v2
        end

        if #a1 > 1 then
            for i, j in a1 do
                if j.system ~= nil then
                    return false, "a system content must be the message's only content"
                end
            end
        end

        return true
    end,
    repliesTo = t.optional(
        t.array(
            t.interface({
                id = t.string,
                preview = t.optional(
                    t.interface({author = t.optional(v2), fallbackText = t.string})
                ),
                label = t.optional(t.string),
            })
        )
    ),
})
local v5 = t.strictInterface({
    state = t.literal("sending"),
    attemptedAtUnixMilliseconds = t.number,
    resolvedAtUnixMilliseconds = t.optional(t.number),
})
local v6 = t.strictInterface({
    state = t.literal("failed"),
    attemptedAtUnixMilliseconds = t.number,
    resolvedAtUnixMilliseconds = t.optional(t.number),
})
local v7 = t.strictInterface({kind = t.literal("draft"), draft = v3, author = t.optional(v2)})
local u234 = t.union(
    t.strictInterface({
        direction = t.literal("incoming"),
        stableId = t.string,
        payload = t.strictInterface({kind = t.literal("message"), message = v4}),
    }),
    t.strictInterface({
        direction = t.literal("outgoing"),
        stableId = t.string,
        payload = v7,
        delivery = v5,
    }),
    t.strictInterface({
        direction = t.literal("outgoing"),
        stableId = t.string,
        payload = v7,
        delivery = v6,
    }),
    t.strictInterface({
        direction = t.literal("outgoing"),
        stableId = t.string,
        payload = t.strictInterface({kind = t.literal("message"), message = v4}),
        delivery = t.strictInterface({
            state = t.literal("acknowledged"),
            attemptedAtUnixMilliseconds = t.number,
            resolvedAtUnixMilliseconds = t.number,
        }),
    })
)

return {
    isValidMessageDraft = v3,
    isValidMessage = v4,
    isValidMessageEnvelope = function(a1) -- Line: 262; upvalues: u234 (val)
        local v1, v2 = u234(a1)

        if not v1 then
            return false, v2
        end

        if a1.direction == "incoming" and a1.stableId ~= a1.payload.message.id then
            return false, "incoming envelope stableId must equal message.id"
        end

        return true
    end,
}