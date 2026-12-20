-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiAvatarGroup
-- Decompile time: 2.25 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local function normalizeAvatars(a1) -- Line: 26; types: a1: table?
    local v1

    if typeof(a1) ~= "table" then
        return nil
    end

    local v2 = {}

    for i, j in a1 do
        if typeof(j) ~= "table" then
            v1 = tonumber(j)

            if v1 then
                table.insert(
                    v2,
                    {userId = v1}
                )
            end
        else
            v1 = tonumber(j.userId)

            if v1 then
                table.insert(
                    v2,
                    {userId = v1, userPresence = j.userPresence}
                )
            end
        end
    end

    return v2
end

return React.memo(function(a1)
    -- Line: 52
    -- upvalues: normalizeAvatars (val), React (val), Foundation (val)
    -- types: a1: table
    local v1 = normalizeAvatars(a1.avatars)

    if not v1 then
        return nil
    end

    return React.createElement(
        Foundation.AvatarGroup,
        {
            LayoutOrder = a1.layoutOrder,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
            avatars = v1,
            backplateStyle = a1.backplateStyle,
            max = a1.max,
            size = a1.size,
            testId = a1.testId,
            type = a1.type,
        }
    )
end)