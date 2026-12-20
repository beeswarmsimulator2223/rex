-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Panel.CommentsPanelBody.useVisibleContentHeight
-- Decompile time: 2.92 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 11; upvalues: React (val); types: a2: userdata?
    local v1, u6 = React.useBinding(0)
    local v2 = {a1, a2}

    React.useEffect(
        function() -- Line: 17; upvalues: a1 (val), a2 (val), u6 (val)
            local current = a1.current

            if current == nil then
                return
            end

            local function update() -- Line: 23; upvalues: current (val), a2 (upval), u6 (upval)
                local Y = current.AbsolutePosition.Y
                local v1 = Y + current.AbsoluteWindowSize.Y

                if a2 ~= nil then
                    v1 = math.min(v1, a2.AbsolutePosition.Y)
                end

                u6((math.max(0, v1 - Y)))
            end

            local Y = current.AbsolutePosition.Y
            local v1 = Y + current.AbsoluteWindowSize.Y

            if a2 ~= nil then
                v1 = math.min(v1, a2.AbsolutePosition.Y)
            end

            u6((math.max(0, v1 - Y)))

            local u24 = {}
            v1 = (current:GetPropertyChangedSignal("AbsolutePosition")):Connect(update)
            local PropertyChangedSignal_2 = current:GetPropertyChangedSignal("AbsoluteWindowSize")
            u24[1] = v1
            u24[2] = PropertyChangedSignal_2:Connect(update)

            if a2 ~= nil then
                table.insert(u24, ((a2:GetPropertyChangedSignal("AbsolutePosition")):Connect(update)))
            end

            return function() -- Line: 40; upvalues: u24 (val)
                for i, j in u24 do
                    j:Disconnect()
                end
            end
        end,
        v2
    )

    return v1
end