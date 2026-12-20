-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Hooks.useDescendantSelected
-- Decompile time: 2.83 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)

local function isSelectionWithin(a1, a2, a3) -- Line: 15; types: a1: userdata, a2: boolean, a3: userdata?
    local v1 = a2

    if not v1 then
        v1 = false

        if a3 ~= nil then
            v1 = a3:IsDescendantOf(a1)
        end
    end

    return v1
end

return {
    useDescendantSelected = function() -- Line: 19; upvalues: React (val)
        local u3, u4 = React.useState(nil)
        local v1, u9 = React.useState(false)
        local v2 = React.useCallback(
            function(a1) -- Line: 22; upvalues: u4 (val); types: a1: userdata?
                u4(a1)
            end,
            {}
        )
        local v3 = {u3}

        React.useEffect(
            function() -- Line: 26; upvalues: u9 (val), u3 (val)
                u9(false)

                if not u3 then
                    return
                end

                local u9_2 = u3.SelectionChanged:Connect(function(a1, a2, a3)
                    -- Line: 33
                    -- upvalues: u9 (upval), u3 (upval)
                    -- types: a1: boolean, a2: userdata?, a3: userdata?
                    local v1 = u9
                    local v2 = a1

                    if not v2 then
                        v2 = false

                        if a3 ~= nil then
                            v2 = a3:IsDescendantOf(u3)
                        end
                    end

                    v1(v2)
                end)

                return function() -- Line: 38; upvalues: u9_2 (val)
                    u9_2:Disconnect()
                end
            end,
            v3
        )

        return v1, v2
    end,
}