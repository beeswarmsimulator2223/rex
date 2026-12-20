-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.PreviewBox
-- Decompile time: 6.54 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local u22 = game:DefineFastFlag("AbuseReportingUseProfileFrameThumbnail", false)

if u22 then
    u22 = require(Parent.SharedFlags).GetFFlagProfileFrameThumbnailEnabled()
end

local Avatar = Foundation.Avatar
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local useExperienceDetails = require(GenericAbuseReporting.BeduiV2.Hooks.Enrichment.useExperienceDetails)
local TextWithTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.TextWithTranslation)

local function UserPreview(a1)
    -- Line: 29
    -- upvalues: React (val), View (val), Avatar (val), u22 (val), Text (val)
    -- types: a1: table
    local createElement_3, displayName, username, username_2, v1
    local preview = a1.preview

    if not preview then
        return nil
    end

    local createElement = React.createElement
    local v2 = {
        tag = "row align-y-center gap-medium size-full-0 auto-y padding-medium radius-medium bg-surface-200",
        LayoutOrder = a1.layoutOrder,
    }
    local v3 = {}
    local v4 = false

    if preview.id ~= nil then
        v4 = React.createElement(
            Avatar,
            {LayoutOrder = 1, userId = tonumber(preview.id), includeProfileFrame = u22}
        )
    end

    v3.Avatar = v4

    if preview.displayName then
        createElement_3 = React.createElement
        v1 = {}
        displayName = preview.displayName
            and React.createElement(
                Text,
                {
                    RichText = true,
                    tag = "auto-xy text-wrap text-align-x-left content-emphasis",
                    LayoutOrder = 1,
                    Text = preview.displayName,
                }
            )
        v1.DisplayName = displayName
        username_2 = preview.username
            and React.createElement(
                Text,
                {
                    RichText = true,
                    tag = "auto-xy text-wrap text-align-x-left",
                    LayoutOrder = 2,
                    Text = "@" .. preview.username,
                }
            )
        v1.Username = username_2
        username = createElement_3(
            View,
            {tag = "col fill auto-xy", LayoutOrder = 2},
            v1
        )
    else
        username = preview.username

        if username then
            createElement_3 = React.createElement
            v1 = {}
            displayName = preview.displayName
                and React.createElement(
                    Text,
                    {
                        RichText = true,
                        tag = "auto-xy text-wrap text-align-x-left content-emphasis",
                        LayoutOrder = 1,
                        Text = preview.displayName,
                    }
                )
            v1.DisplayName = displayName
            username_2 = preview.username
                and React.createElement(
                    Text,
                    {
                        RichText = true,
                        tag = "auto-xy text-wrap text-align-x-left",
                        LayoutOrder = 2,
                        Text = "@" .. preview.username,
                    }
                )
            v1.Username = username_2
            username = createElement_3(
                View,
                {tag = "col fill auto-xy", LayoutOrder = 2},
                v1
            )
        end
    end

    v3.TextContainer = username

    return createElement(View, v2, v3)
end

local function ChatPreview(a1)
    -- Line: 64
    -- upvalues: React (val), View (val), TextWithTranslation (val)
    -- types: a1: table
    local preview = a1.preview

    if not preview then
        return nil
    end

    return React.createElement(
        View,
        {
            tag = "gap-xsmall size-full-0 auto-y padding-medium radius-medium bg-surface-200",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Message = React.createElement(
                TextWithTranslation,
                {tag = "auto-xy text-wrap text-align-x-left", input = preview.text}
            ),
        }
    )
end

local function ExperiencePreview(a1)
    -- Line: 81
    -- upvalues: useExperienceDetails (val), React (val), View (val), Image (val), Text (val)
    -- types: a1: table
    local preview = a1.preview
    local v1 = useExperienceDetails(preview.id)

    if not preview then
        return nil
    end

    local createElement = React.createElement
    local v2 = {
        tag = "row align-y-center gap-medium size-full-0 auto-y padding-medium radius-medium bg-surface-200",
        LayoutOrder = a1.layoutOrder,
    }
    local v3 = {
        ExperienceIcon = React.createElement(
            Image,
            {
                tag = "radius-medium",
                Image = ("rbxthumb://type=GameIcon&id=%*&w=50&h=50"):format(preview.id),
                Size = UDim2.fromOffset(40, 40),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v4 = {RichText = true, tag = "auto-xy text-wrap text-align-x-left"}
    local name = v1 and v1.name or preview.title or ""
    v4.Text = name
    v3.Name = createElement_3(Text, v4)

    return createElement(View, v2, v3)
end

return React.memo(function(a1)
    -- Line: 108
    -- upvalues: React (val), UserPreview (val), ChatPreview (val), ExperiencePreview (val)
    -- types: a1: table
    local preview = a1.preview

    if preview.type == "user" then
        return React.createElement(
            UserPreview,
            {preview = preview, layoutOrder = a1.layoutOrder}
        )
    end

    if preview.type == "chat" then
        return React.createElement(
            ChatPreview,
            {preview = preview, layoutOrder = a1.layoutOrder}
        )
    end

    if preview.type == "experience" then
        return React.createElement(
            ExperiencePreview,
            {preview = preview, layoutOrder = a1.layoutOrder}
        )
    end

    return nil
end)