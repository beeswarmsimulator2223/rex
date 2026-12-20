-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatMessageAttachmentList
-- Decompile time: 12.63 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AttachmentIcon = require(script.Parent.ChatAttachmentTile.AttachmentIcon)
local ChatAttachmentOverflowMenu = require(script.Parent.ChatAttachmentOverflowMenu)

require(BuildExperience.Chat.chatTypes)

local FFlagBuildChatAttachmentOverflowMenu = require(BuildExperience.Flags.FFlagBuildChatAttachmentOverflowMenu)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildChatAttachmentOverflowPreview = require(BuildExperience.Flags.FFlagBuildChatAttachmentOverflowPreview)
local FFlagBuildChatPreviewImages = require(BuildExperience.Flags.FFlagBuildChatPreviewImages)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local pastedTextAttachment = require(BuildExperience.Chat.pastedTextAttachment)
local pickedTextFileAttachment = require(BuildExperience.Chat.pickedTextFileAttachment)
local collapseWhitespace = require(script.Parent.ChatAttachmentTile.collapseWhitespace)
local getChatImageContent = require(BuildExperience.Chat.getChatImageContent)
local useAttachmentPreview = require(script.Parent.useAttachmentPreview)
local Chip = Foundation.Chip
local Icon = Foundation.Icon
local Image = Foundation.Image
local View = Foundation.View
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens

local function ignoreItemPress() -- Line: 53
end

local function getHiddenImageNameStrings(a1) -- Line: 55; upvalues: LocalizationStrings (val); types: a1: number
    local v1
    local v2 = {}

    for i = 4, a1 do
        v1 = ("Image-%*"):format(i)
        v2[v1] = {LocalizationStrings.CHAT_ATTACHMENT_IMAGE_NUMBER, number = i}
    end

    return v2
end

local function getItemText(a1)
    -- Line: 63
    -- upvalues: pastedTextAttachment (val), collapseWhitespace (val), pickedTextFileAttachment (val)
    local v1 = pastedTextAttachment.getPastedText(a1)

    if v1 ~= nil then
        return (collapseWhitespace(v1))
    end

    if a1.type == "resource_link" then
        return a1.name
    end

    return pickedTextFileAttachment.getFileName(a1) or a1.resource.uri
end

local function Tile(a1) -- Line: 72; upvalues: React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {
            tag = "size-800-800 radius-medium bg-shift-200",
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        },
        {
            Content = React.createElement(React.Fragment, nil, a1.children),
            Press = if a1.onActivated == nil then
                nil
            else
                React.createElement(
                    View,
                    {
                        tag = "size-full radius-medium",
                        ZIndex = 2,
                        onActivated = a1.onActivated,
                        testId = ("%*.Press"):format(a1.testId),
                    }
                ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 91
    -- upvalues: useTokens (val), useAttachmentPreview (val), FFlagBuildChatAttachmentTelemetry (val)
    -- upvalues: FFlagBuildChatAttachmentOverflowMenu (val), useLocalization (val), getHiddenImageNameStrings (val)
    -- upvalues: React (val), Tile (val), FFlagBuildChatPreviewImages (val), Image (val), getChatImageContent (val)
    -- upvalues: View (val), Icon (val), AttachmentIcon (val), IconSize (val), IconName (val), ignoreItemPress (val)
    -- upvalues: pastedTextAttachment (val), collapseWhitespace (val), pickedTextFileAttachment (val)
    -- upvalues: FFlagBuildChatAttachmentOverflowPreview (val), ChatAttachmentOverflowMenu (val), Chip (val)
    -- upvalues: ChipSize (val), ChipVariant (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = a1.testId or "ChatMessageAttachmentList"
    local v5 = useTokens()
    local v6 = useAttachmentPreview(v4, if not FFlagBuildChatAttachmentTelemetry then nil else "History")
    local v7 = if not FFlagBuildChatAttachmentOverflowMenu then
        nil
    else
        useLocalization((getHiddenImageNameStrings(#a1.images)))
    local v8 = {}
    local v9 = a1

    for i = 1, (math.min(#a1.images, 3)) do
        v3 = v9.images[i]
        v1 = ("%*.Image.%*"):format(v4, i)
        v2 = ("Image-%*"):format(i)
        v8[v2] = (React.createElement(
            Tile,
            {
                LayoutOrder = i,
                onActivated = if not FFlagBuildChatPreviewImages then nil else v6.getOpenImagePreview(v3),
                testId = v1,
            },
            {
                Image = React.createElement(
                    Image,
                    {
                        tag = "size-full radius-medium",
                        ImageContent = getChatImageContent(v3),
                        ScaleType = Enum.ScaleType.Crop,
                        testId = ("%*.Image"):format(v1),
                    }
                ),
            }
        ))
    end

    v1 = #v9.resourceAttachments

    for j = 1, (math.min(v1, 3 - #v9.images)) do
        v3 = v9.resourceAttachments[j]
        v1 = ("%*.Attachment.%*"):format(v4, j)
        v2 = ("Attachment-%*"):format(j)
        v8[v2] = (React.createElement(
            Tile,
            {
                LayoutOrder = #v9.images + j,
                onActivated = v6.getOpenPreview(v3),
                testId = v1,
            },
            {
                Center = React.createElement(
                    View,
                    {tag = "row align-x-center align-y-center size-full"},
                    {
                        Icon = React.createElement(
                            Icon,
                            {
                                name = AttachmentIcon.fromResourceAttachment(v3),
                                size = IconSize.Small,
                                style = v5.Color.Content.Emphasis,
                                testId = ("%*.Icon"):format(v1),
                            }
                        ),
                    }
                ),
            }
        ))
    end

    local v10 = #v9.images + #v9.resourceAttachments - 3

    if not FFlagBuildChatAttachmentOverflowMenu then
        if v10 > 0 then
            v8.Overflow = React.createElement(
                Chip,
                {
                    LayoutOrder = 4,
                    Selectable = false,
                    size = ChipSize.Medium,
                    text = ("+%*"):format((math.min(v10, 999))),
                    variant = ChipVariant.Standard,
                    testId = ("%*.Overflow"):format(v4),
                }
            )
        end
    elseif v10 > 0 then
        local v11, v12
        local v13 = {}
        local v14 = #v9.images

        for k = 4, v14 do
            table.insert(
                v13,
                {
                    id = ("Image-%*"):format(k),
                    text = v7[("Image-%*"):format(k)],
                    icon = IconName.Image,
                    onActivated = FFlagBuildChatPreviewImages and v6.getOpenImagePreview(v9.images[k])
                        or ignoreItemPress,
                }
            )
        end

        v1 = math.max(3 - #v9.images, 0) + 1
        v14 = #v9.resourceAttachments

        for n = v1, v14 do
            v2 = v9.resourceAttachments[n]
            v11 = {id = ("Attachment-%*"):format(n)}
            v12 = pastedTextAttachment.getPastedText(v2)
            v11.text = if v12 == nil then
                if v2.type ~= "resource_link" then
                    pickedTextFileAttachment.getFileName(v2) or v2.resource.uri
                else
                    v2.name
            else
                collapseWhitespace(v12)
            v11.icon = AttachmentIcon.fromResourceAttachment(v2)
            v11.onActivated = FFlagBuildChatAttachmentOverflowPreview and v6.getOpenPreview(v2)
                or ignoreItemPress

            table.insert(v13, v11)
        end

        v8.Overflow = React.createElement(
            ChatAttachmentOverflowMenu,
            {
                LayoutOrder = 4,
                items = v13,
                text = ("+%*"):format((math.min(v10, 999))),
                testId = ("%*.Overflow"):format(v4),
            }
        )
    elseif v10 > 0 then
        v8.Overflow = React.createElement(
            Chip,
            {
                LayoutOrder = 4,
                Selectable = false,
                size = ChipSize.Medium,
                text = ("+%*"):format((math.min(v10, 999))),
                variant = ChipVariant.Standard,
                testId = ("%*.Overflow"):format(v4),
            }
        )
    end

    v8.AttachmentPreview = v6.sheet

    return React.createElement(
        View,
        {
            tag = "row wrap align-x-right align-y-center gap-xsmall size-full-0 auto-y",
            LayoutOrder = v9.LayoutOrder,
            testId = v4,
        },
        v8
    )
end)