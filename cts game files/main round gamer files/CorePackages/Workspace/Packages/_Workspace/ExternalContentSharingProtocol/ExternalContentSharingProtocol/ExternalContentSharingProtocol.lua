-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExternalContentSharingProtocol.ExternalContentSharingProtocol.ExternalContentSharingProtocol
-- Decompile time: 5.84 ms

local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local t = require(Parent.t)

require(script.Parent.ExternalContentSharingProtocolTypes)
require(Parent.MessageBus)

local v1 = t.strictInterface({text = t.string, context = t.optional(t.string)})
local v2 = t.strictInterface({url = t.string, context = t.optional(t.string)})
local v3 = t.strictInterface({
    context = t.optional(t.string),
    image = t.string,
    shareSheetTitle = t.optional(t.string),
    url = t.optional(t.string),
})
local v4 = t.strictInterface({
    context = t.optional(t.string),
    shareSheetTitle = t.optional(t.string),
    url = t.optional(t.string),
    video = t.string,
})
local v5 = t.strictInterface({text = t.string, context = t.optional(t.string)})
local u65 = {}
u65.EXTERNAL_CONTENT_SHARING_SHARE_TEXT_DESCRIPTOR = {mid = MessageBus.getMessageId("ExternalContentSharing", "shareText"), validateParams = v1}
u65.EXTERNAL_CONTENT_SHARING_SHARE_URL_DESCRIPTOR = {mid = MessageBus.getMessageId("ExternalContentSharing", "shareUrl"), validateParams = v2}
u65.EXTERNAL_CONTENT_SHARING_SHARE_IMAGE_DESCRIPTOR = {mid = MessageBus.getMessageId("ExternalContentSharing", "shareImage"), validateParams = v3}
u65.EXTERNAL_CONTENT_SHARING_SHARE_VIDEO_DESCRIPTOR = {mid = MessageBus.getMessageId("ExternalContentSharing", "shareVideo"), validateParams = v4}
u65.EXTERNAL_CONTENT_SHARING_SET_CLIPBOARD_TEXT_DESCRIPTOR = {
    mid = MessageBus.getMessageId("ExternalContentSharing", "setClipboardText"),
    validateParams = v5,
}
u65.__index = u65

function u65.new(a1) -- Line: 82; upvalues: MessageBus (val), u65 (val)
    return (setmetatable(
        {messageBus = a1 or MessageBus},
        u65
    ))
end

function u65.shareText(a1, a2) -- Line: 90
    a1.messageBus.publish(a1.EXTERNAL_CONTENT_SHARING_SHARE_TEXT_DESCRIPTOR, a2)
end

function u65.shareUrl(a1, a2) -- Line: 94
    a1.messageBus.publish(a1.EXTERNAL_CONTENT_SHARING_SHARE_URL_DESCRIPTOR, a2)
end

function u65.shareImage(a1, a2) -- Line: 101
    a1.messageBus.publish(a1.EXTERNAL_CONTENT_SHARING_SHARE_IMAGE_DESCRIPTOR, a2)
end

function u65.shareVideo(a1, a2) -- Line: 105
    a1.messageBus.publish(a1.EXTERNAL_CONTENT_SHARING_SHARE_VIDEO_DESCRIPTOR, a2)
end

function u65.setClipboardText(a1, a2) -- Line: 109
    a1.messageBus.publish(a1.EXTERNAL_CONTENT_SHARING_SET_CLIPBOARD_TEXT_DESCRIPTOR, a2)
end

u65.default = u65.new()

return u65