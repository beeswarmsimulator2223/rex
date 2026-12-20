-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiFoundation.SduiFoundation.Components.SduiFloatingBanner
-- Decompile time: 1.94 ms

local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FloatingBanner = Foundation.FloatingBanner

return React.memo(function(a1) -- Line: 32; upvalues: React (val), FloatingBanner (val); types: a1: table
    local v1 = {
        isOpen = if a1.isOpen ~= nil then a1.isOpen else true,
        title = a1.title,
        description = a1.description,
        actions = if not a1.primaryAction then nil else {primary = {onActivated = a1.primaryAction}},
        onClose = a1.onClose,
        onCloseComplete = a1.onCloseComplete,
        testId = a1.testId,
    }

    if a1.thumbnailComponent then
        v1.thumbnail = {type = "Slot", children = a1.thumbnailComponent}
    elseif a1.thumbnailIcon then
        v1.thumbnail = {type = "Icon", icon = a1.thumbnailIcon}
    elseif a1.thumbnailImage then
        v1.thumbnail = {type = "Image", image = a1.thumbnailImage}
    elseif a1.thumbnailUserId then
        v1.thumbnail = {
            type = "Avatar",
            userId = a1.thumbnailUserId,
            userPresence = a1.thumbnailUserPresence,
        }
    end

    return React.createElement(FloatingBanner, v1)
end)