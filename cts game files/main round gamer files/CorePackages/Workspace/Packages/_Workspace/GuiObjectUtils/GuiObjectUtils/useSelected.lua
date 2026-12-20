-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GuiObjectUtils.GuiObjectUtils.useSelected
-- Decompile time: 4.01 ms

local GuiService = game:GetService("GuiService")
local Parent = (script:FindFirstAncestor("GuiObjectUtils")).Parent
local React = require(Parent.React)

local function isGuiObjectSelected(a1) -- Line: 12; upvalues: GuiService (val); types: a1: table
    if a1.current == nil then
        return false
    end

    local v1 = true

    if GuiService.SelectedCoreObject ~= a1.current then
        v1 = GuiService.SelectedObject == a1.current
    end

    return v1
end

return function(a1) -- Line: 19; upvalues: React (val), GuiService (val); types: a1: table
    local v1, u5 = React.useState(function() -- Line: 20; upvalues: a1 (val), GuiService (upval)
        if a1.current == nil then
            return false
        end

        local v1 = true

        if GuiService.SelectedCoreObject ~= a1.current then
            v1 = GuiService.SelectedObject == a1.current
        end

        return v1
    end)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 25; upvalues: u5 (val), a1 (val), GuiService (upval)
            local v1

            if a1.current ~= nil then
                v1 = true

                if GuiService.SelectedCoreObject ~= a1.current then
                    v1 = GuiService.SelectedObject == a1.current
                end
            else
                v1 = false
            end

            u5(v1)
        end,
        v2
    )

    v2 = {a1}
    React.useEffect(
        function() -- Line: 33; upvalues: a1 (val), u5 (val)
            local u0 = {}
            local current = a1.current

            if current then
                table.insert(
                    u0,
                    (current.SelectionGained:Connect(function() -- Line: 39; upvalues: u5 (upval)
                        u5(true)
                    end))
                )

                table.insert(
                    u0,
                    (current.SelectionLost:Connect(function() -- Line: 45; upvalues: u5 (upval)
                        u5(false)
                    end))
                )
            end

            return function() -- Line: 51; upvalues: u0 (val)
                for i, v in ipairs(u0) do
                    v:Disconnect()
                end
            end
        end,
        v2
    )

    return v1
end