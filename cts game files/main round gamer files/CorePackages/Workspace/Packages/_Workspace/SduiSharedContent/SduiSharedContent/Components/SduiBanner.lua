-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiBanner
-- Decompile time: 5.51 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local Banner = Foundation.Banner

local function getThumbnail(a1) -- Line: 45; types: a1: table
    if a1.thumbnailComponent then
        return {type = "Slot", children = a1.thumbnailComponent}
    end

    if a1.thumbnailIcon then
        return {type = "Icon", icon = a1.thumbnailIcon}
    end

    if a1.thumbnailImage then
        return {type = "Image", image = a1.thumbnailImage}
    end

    if a1.thumbnailUserId then
        return {
            type = "Avatar",
            userId = a1.thumbnailUserId,
            userPresence = a1.thumbnailUserPresence,
        }
    end

    return nil
end

local function withOnClose(a1, a2) -- Line: 73; types: a2: function?
    if a2 then
        a1.onClose = a2
    end

    return a1
end

return React.memo(function(a1)
    -- Line: 80
    -- upvalues: React (val), Banner (val), getThumbnail (val)
    -- types: a1: table
    local v1

    if a1.size == "Small" then
        local createElement = React.createElement
        local v2 = {
            size = "Small",
            density = a1.density,
            title = a1.title,
            description = a1.description,
            thumbnail = getThumbnail(a1),
            actions = if not a1.primaryAction then nil else {primary = {onActivated = a1.primaryAction}},
            LayoutOrder = a1.layoutOrder,
            AnchorPoint = a1.anchorPoint,
            Position = a1.position,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
            testId = a1.testId,
        }
        local onClose = a1.onClose

        if onClose then
            v2.onClose = onClose
        end

        return createElement(Banner, v2)
    end

    local media = a1.media

    if a1.media and a1.mediaWidth then
        media = {image = a1.media, width = a1.mediaWidth}
    end

    local createElement_2 = React.createElement
    local v3 = {
        size = a1.size,
        density = a1.density,
        title = a1.title,
        description = a1.description,
        media = media,
    }

    if a1.primaryAction then
        v1 = {
            primary = if not a1.primaryAction then nil else {onActivated = a1.primaryAction},
        }
        v1.secondary = if not a1.secondaryActionText or not a1.secondaryAction then
            nil
        else
            {text = a1.secondaryActionText, onActivated = a1.secondaryAction}
    elseif not a1.secondaryActionText or not a1.secondaryAction then
        v1 = nil
    else
        v1 = {
            primary = if not a1.primaryAction then nil else {onActivated = a1.primaryAction},
        }
        v1.secondary = if not a1.secondaryActionText or not a1.secondaryAction then
            nil
        else
            {text = a1.secondaryActionText, onActivated = a1.secondaryAction}
    end

    v3.actions = v1
    v3.LayoutOrder = a1.layoutOrder
    v3.AnchorPoint = a1.anchorPoint
    v3.Position = a1.position
    v3.Visible = a1.visible
    v3.ZIndex = a1.zIndex
    v3.testId = a1.testId
    local onClose_2 = a1.onClose

    if onClose_2 then
        v3.onClose = onClose_2
    end

    return createElement_2(Banner, v3)
end)