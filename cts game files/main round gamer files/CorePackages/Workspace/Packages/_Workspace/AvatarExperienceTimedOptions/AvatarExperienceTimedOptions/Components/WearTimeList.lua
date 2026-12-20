-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceTimedOptions.AvatarExperienceTimedOptions.Components.WearTimeList
-- Decompile time: 1.09 ms

local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View

require(Parent.AvatarExperienceCommon)

local WearTimeListItem = require(script.Parent.WearTimeListItem)

return function(a1) -- Line: 17; upvalues: React (val), WearTimeListItem (val), View (val); types: a1: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1.options, v3, v4 do
        v1 = "WearTimeListItem_" .. tostring(i)
        v2[v1] = (React.createElement(
            WearTimeListItem,
            {
                days = j.days,
                price = j.price,
                isActive = if j.selected == nil then false else j.selected,
                onActivated = if not a1.onOptionActivated then
                    nil
                else
                    function() -- Line: 26; upvalues: a1 (val), i (val)
                        a1.onOptionActivated(i)
                    end,
                LayoutOrder = i,
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "col gap-small size-full-0 auto-y padding-small radius-medium stroke-default stroke-thick",
            LayoutOrder = a1.LayoutOrder,
        },
        v2
    )
end