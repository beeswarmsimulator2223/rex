-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useFirstFocusableDescendantRef
-- Decompile time: 2.77 ms

local Parent = (script:FindFirstAncestor("FocusNavigationUtils")).Parent
local React = require(Parent.React)
local getFirstFocusableDescendant = require(script.Parent.getFirstFocusableDescendant)

local function safeDisconnect(a1) -- Line: 6; types: a1: userdata?
    if a1 then
        a1:Disconnect()
    end
end

return function(a1) -- Line: 23; upvalues: React (val), getFirstFocusableDescendant (val); types: a1: userdata?
    local u4 = React.useRef(nil)
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 26; upvalues: getFirstFocusableDescendant (upval), u4 (val), a1 (val)
            local updateFirstFocusable
            local u0 = nil
            local u1 = nil
            local u2 = nil

            function updateFirstFocusable(a1)
                -- Line: 31
                -- upvalues: u0 (ref), u2 (ref), getFirstFocusableDescendant (upval), updateFirstFocusable (val)
                -- upvalues: u4 (upval)
                local v1 = u0

                if v1 then
                    v1:Disconnect()
                end

                v1 = u2

                if v1 then
                    v1:Disconnect()
                end

                v1 = getFirstFocusableDescendant(a1)

                if v1 then
                    u0 = (v1:GetPropertyChangedSignal("Selectable")):Connect(function()
                        -- Line: 38
                        -- upvalues: updateFirstFocusable (upval), a1 (val)
                        updateFirstFocusable(a1)
                    end)
                    u2 = v1.AncestryChanged:Connect(function()
                        -- Line: 42
                        -- upvalues: updateFirstFocusable (upval), a1 (val)
                        updateFirstFocusable(a1)
                    end)
                end

                u4.current = v1
            end

            if not a1 then
                u4.current = nil
            else
                updateFirstFocusable(a1)

                u1 = a1.DescendantAdded:Connect(function()
                    -- Line: 51
                    -- upvalues: updateFirstFocusable (val), a1 (upval)
                    updateFirstFocusable(a1)
                end)
            end

            return function() -- Line: 58; upvalues: u0 (ref), u1 (ref), u2 (ref)
                local v1 = u0

                if v1 then
                    v1:Disconnect()
                end

                v1 = u1

                if v1 then
                    v1:Disconnect()
                end

                v1 = u2

                if v1 then
                    v1:Disconnect()
                end
            end
        end,
        v1
    )

    return u4
end