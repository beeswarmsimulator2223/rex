-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiListItem
-- Decompile time: 2.69 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local IconName = Foundation.Enums.IconName
local List = Foundation.List

return React.memo(function(a1) -- Line: 31; upvalues: React (val), IconName (val), List (val); types: a1: table
    return React.createElement(
        List.Item,
        {
            leading = React.useMemo(
                function() -- Line: 32; upvalues: a1 (val), IconName (upval)
                    if not a1.leadingIcon then
                        return nil
                    end

                    return IconName[a1.leadingIcon] or {iconName = a1.leadingIcon}
                end,
                {a1.leadingIcon}
            ),
            title = React.useMemo(
                function() -- Line: 41; upvalues: a1 (val)
                    if a1.titleMetadata then
                        return {title = a1.title or "", metadata = a1.titleMetadata}
                    end

                    return a1.title or ""
                end,
                {a1.title, a1.titleMetadata}
            ),
            description = a1.description,
            trailing = a1.trailing,
            onActivated = a1.onActivated,
            input = React.useMemo(
                function() -- Line: 54; upvalues: a1 (val)
                    local input = a1.input

                    if typeof(input) ~= "table" then
                        return input
                    end

                    local onActivated = input.onActivated

                    if typeof(onActivated) ~= "function" then
                        return input
                    end

                    local v1 = table.clone(input)

                    function v1.onActivated(a1) -- Line: 67; upvalues: onActivated (val); types: a1: boolean
                        onActivated(
                            nil,
                            nil,
                            {isChecked = a1}
                        )
                    end

                    return v1
                end,
                {a1.input}
            ),
            LayoutOrder = a1.layoutOrder,
            testId = a1.testId,
        }
    )
end)