-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupsList.SearchBarWrapper
-- Decompile time: 2.89 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FFlagLuaAppAddTestIdsForArrow = (require(Parent.SharedFlags)).FFlagLuaAppAddTestIdsForArrow
local TextInput = Foundation.TextInput
local IconName = Foundation.Enums.IconName

return function(a1)
    -- Line: 25
    -- upvalues: React (val), TextInput (val), FFlagLuaAppAddTestIdsForArrow (val), IconName (val)
    -- types: a1: table
    local v1, u5 = React.useState("")
    local u9 = React.useRef(nil)
    local u14 = React.useCallback(
        function() -- Line: 29; upvalues: u9 (val)
            if u9.current then
                task.cancel(u9.current)

                u9.current = nil
            end
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v2 = {a1.onTextChanged, u14}
    local v3 = useCallback_2(
        function(a1_2) -- Line: 36; upvalues: u5 (val), u14 (val), u9 (val), a1 (val); types: a1_2: string
            u5(a1_2)
            u14()

            u9.current = task.delay(
                0.4,
                function() -- Line: 40; upvalues: a1 (upval), a1_2 (val)
                    if a1.onTextChanged then
                        a1.onTextChanged(a1_2)
                    end
                end
            )
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 47; upvalues: u14 (val)
            return u14
        end,
        {}
    )

    return React.createElement(
        TextInput,
        {
            label = "",
            leadingIcon = "icons/common/search",
            testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--communities-list-input-search",
            text = v1,
            width = UDim.new(1, 0),
            placeholder = a1.placeholderText or "",
            onChanged = v3,
            iconTrailing = if v1 == "" then
                nil
            else
                {
                    name = IconName.CircleX,
                    onActivated = React.useCallback(
                        function() -- Line: 51; upvalues: u14 (val), u5 (val), a1 (val)
                            u14()
                            u5("")

                            if a1.onTextChanged then
                                a1.onTextChanged("")
                            end
                        end,
                        {a1.onTextChanged, u14}
                    ),
                },
        }
    )
end