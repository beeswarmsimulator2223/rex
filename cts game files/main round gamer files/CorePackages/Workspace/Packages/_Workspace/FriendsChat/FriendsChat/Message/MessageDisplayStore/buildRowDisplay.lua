-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.MessageDisplayStore.buildRowDisplay
-- Decompile time: 5.88 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local ChatUIPrimitives = require(Parent.ChatUIPrimitives)
local computeNameColor = ChatUIPrimitives.Utils.computeNameColor
local formatInlineIcon = ChatUIPrimitives.Utils.formatInlineIcon
local escapeRichText = ChatUIPrimitives.Utils.escapeRichText
local NameInfo = require(script.Parent.NameInfo)

require(script.Parent.classifyMessage)

local rowCopy = require(script.Parent.rowCopy)
require(script.Parent.Parent.Parent.Utils.useLocalize)

local u42 = Color3.fromRGB(255, 255, 255)

local function ceilToEven(a1) -- Line: 74; types: a1: number
    local v1 = math.ceil(a1)

    if v1 % 2 == 1 then
        v1 = v1 + 1
    end

    return (math.max(0, v1))
end

local function getSystemIconAttributes(a1) -- Line: 86; types: a1: number?
    if a1 == nil then
        return {weight = "600"}
    end

    local v1 = math.ceil(a1 * 3 / 4)

    if v1 % 2 == 1 then
        v1 = v1 + 1
    end

    return {weight = "600", size = tostring((math.max(0, v1)))}
end

local function makeSystemRow(a1)
    -- Line: 104
    -- upvalues: escapeRichText (val), formatInlineIcon (val), getSystemIconAttributes (val)
    -- types: a1: table
    local v1 = escapeRichText(a1.content)
    return {
        displayStyle = "system",
        content = if a1.icon == nil then
            v1
        else
            ("%* %*"):format(formatInlineIcon(a1.icon, (getSystemIconAttributes(a1.systemTextSize))), v1),
        skeletonWidth = a1.skeletonWidth or "none",
    }
end

local function buildReplyHeader(a1, a2, a3)
    -- Line: 116
    -- upvalues: rowCopy (val), makeSystemRow (val)
    -- types: a1: table, a2: table, a3: table
    local replyLabelText = rowCopy.replyLabelText
    local v1 = {
        senderUserId = a1.senderUserId,
        repliedToUserId = a1.repliedToUserId,
        localUserId = a2.localUserId,
        isGroup = a2.isGroup == true,
    }
    local namesByUserId = a2.namesByUserId or {}
    v1.namesByUserId = namesByUserId
    v1.localize = a3.localize
    local v2 = replyLabelText(v1)

    if v2 == nil then
        return (makeSystemRow({content = "", skeletonWidth = "full"}))
    end

    return (makeSystemRow({content = v2, icon = rowCopy.REPLY_ICON, systemTextSize = a3.systemTextSize}))
end

local function buildHiddenUser(a1, a2)
    -- Line: 141
    -- upvalues: NameInfo (val), makeSystemRow (val), rowCopy (val)
    -- types: a2: table
    if NameInfo.isNameLoading(a1) then
        return (makeSystemRow({content = "", skeletonWidth = "full"}))
    end

    return (makeSystemRow({
        content = rowCopy.hiddenNoticeText(a1.name, a2.localize),
        icon = rowCopy.HIDDEN_ICON,
        systemTextSize = a2.systemTextSize,
    }))
end

local function buildUserText(a1, a2)
    -- Line: 156
    -- upvalues: rowCopy (val), escapeRichText (val), NameInfo (val), computeNameColor (val), u42 (val)
    -- types: a1: table
    local v1 = if not a1.moderated then
        escapeRichText(a1.body)
    else
        rowCopy.maskedBody(a1)

    if NameInfo.isNameLoading(a2) then
        return {skeletonWidth = "prefix", displayStyle = "user", content = (": %*"):format(v1)}
    end

    local username = a2.username

    return {
        skeletonWidth = "none",
        displayStyle = "user",
        content = string.format("<font color=\"#%s\">%s</font>: %s", (if username == nil then u42 else if username == "" then u42 else computeNameColor(username)):ToHex(), escapeRichText(a2.name), v1),
    }
end

return function(a1, a2, a3)
    -- Line: 188
    -- upvalues: makeSystemRow (val), rowCopy (val), buildHiddenUser (val), buildReplyHeader (val), buildUserText (val)
    -- types: a2: table, a3: table
    local localize = a3.localize
    local systemTextSize = a3.systemTextSize
    local namesByUserId = a2.namesByUserId or {}

    if a1.kind == "systemMessage" then
        return (makeSystemRow({
            content = a1.body,
            icon = rowCopy.systemIcon(a1.variant),
            systemTextSize = systemTextSize,
        }))
    end

    if a1.kind == "moderationNotice" then
        return (makeSystemRow({
            content = rowCopy.moderatedNoticeText(localize),
            icon = rowCopy.MODERATED_ICON,
            systemTextSize = systemTextSize,
        }))
    end

    if a1.kind == "hiddenUser" then
        return (buildHiddenUser(
            namesByUserId[a1.senderUserId] or {},
            a3
        ))
    end

    if a1.kind == "replyHeader" then
        return (buildReplyHeader(a1, a2, a3))
    end

    return (buildUserText(
        a1,
        namesByUserId[a1.senderUserId] or {}
    ))
end