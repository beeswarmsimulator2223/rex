-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.UserPicker.PickedUserList
-- Decompile time: 4.24 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local PickedUserRow = require(script.Parent.PickedUserRow)
local List = Foundation.List
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 31
    -- upvalues: React (val), PickedUserRow (val), List (val), InputSize (val)
    -- types: a1: table
    local v1, v2
    local v3 = a1.testId or "picked-user-list"
    local onRemove = a1.onRemove
    local removingUserIds = a1.removingUserIds or {}
    local v4 = {}

    if a1.header ~= nil then
        v4.Header = a1.header
    end

    local v5 = nil
    local v6 = nil

    for i, j in a1.userIds, v5, v6 do
        v1 = ("%*-user-%*"):format(v3, j)
        v2 = ("row-%*"):format(j)
        v4[v2] = (React.createElement(
            PickedUserRow,
            {
                userId = j,
                isRemoving = removingUserIds[j] == true,
                onRemove = onRemove,
                LayoutOrder = i + 1,
                testId = v1,
            }
        ))
    end

    return React.createElement(
        List.Root,
        {
            isContained = true,
            LayoutOrder = a1.layoutOrder,
            hasDivider = {hasDivider = true, isInset = false},
            size = InputSize.Medium,
            testId = v3,
        },
        v4
    )
end