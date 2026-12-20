-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useAutoFocus
-- Decompile time: 7.24 ms

local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("FocusNavigationUtils").Parent
local React = require(Parent.React)
local FocusNavigationContext = (require(Parent.ReactFocusNavigation)).FocusNavigationContext

local function u23(a1, a2, a3) -- Line: 17; upvalues: GuiService (val), CoreGui (val); types: a1: number, a2: table
    local focus
    local u5 = #a2 == 0
    local u6 = {}
    local u7 = {}

    local function disconnect() -- Line: 22; upvalues: u5 (ref), u6 (val)
        if not u5 then
            u5 = true

            for i, j in u6 do
                j:Disconnect()
            end
        end
    end

    function focus(a1_2)
        -- Line: 37
        -- upvalues: a1 (val), u5 (ref), GuiService (upval), a2 (val), u6 (val), CoreGui (upval), a3 (val), focus (val)
        -- upvalues: u7 (val)
        -- types: a1_2: number
        table.insert(
            u7,
            (task.delay(
                a1,
                function()
                    -- Line: 38
                    -- upvalues: u5 (upval), GuiService (upval), a2 (upval), u6 (upval), a1_2 (val), CoreGui (upval)
                    -- upvalues: a3 (upval), focus (upval)
                    if not u5 then
                        local SelectedCoreObject = GuiService.SelectedCoreObject

                        if SelectedCoreObject then
                            for i, j in a2 do
                                if SelectedCoreObject ~= j and not SelectedCoreObject:IsDescendantOf(j) then
                                    continue
                                end

                                if not u5 then
                                    u5 = true

                                    for k, n in u6 do
                                        n:Disconnect()
                                    end
                                end

                                return
                            end
                        end

                        local v1 = a2[a1_2]

                        if v1 and v1:IsDescendantOf(CoreGui) then
                            a3:focusGuiObject(v1, false)
                        end

                        local v2 = if not (#a2 < a1_2) then a1_2 % #a2 + 1 else 1
                        focus(v2)
                    end
                end
            ))
        )
    end

    for i, j in a2 do
        table.insert(
            u6,
            (j.SelectionChanged:Connect(function(a1, a2, a3) -- Line: 31; upvalues: u5 (ref), u6 (val)
                if a3 and not u5 then
                    u5 = true

                    for i, j in u6 do
                        j:Disconnect()
                    end
                end
            end))
        )
    end

    local delay = task.delay
    local u28 = 1

    table.insert(
        u7,
        (delay(
            a1,
            function()
                -- Line: 38
                -- upvalues: u5 (ref), GuiService (upval), a2 (val), u6 (val), u28 (val), CoreGui (upval), a3 (val)
                -- upvalues: focus (val)
                if not u5 then
                    local SelectedCoreObject = GuiService.SelectedCoreObject

                    if SelectedCoreObject then
                        for i, j in a2 do
                            if SelectedCoreObject ~= j and not SelectedCoreObject:IsDescendantOf(j) then
                                continue
                            end

                            if not u5 then
                                u5 = true

                                for k, n in u6 do
                                    n:Disconnect()
                                end
                            end

                            return
                        end
                    end

                    local v1 = a2[u28]

                    if v1 and v1:IsDescendantOf(CoreGui) then
                        a3:focusGuiObject(v1, false)
                    end

                    focus(if not (#a2 < u28) then u28 % #a2 + 1 else 1)
                end
            end
        ))
    )

    return {
        cancel = function() -- Line: 67; upvalues: u7 (val), u5 (ref), u6 (val)
            for i, j in u7 do
                task.cancel(j)
            end

            table.clear(u7)

            if not u5 then
                u5 = true

                for k, n in u6 do
                    n:Disconnect()
                end
            end
        end,
    }
end

return function(a1, a2)
    -- Line: 95
    -- upvalues: React (val), FocusNavigationContext (val), u23 (val)
    -- types: a1: table, a2: number
    local u5 = React.useContext(FocusNavigationContext)
    return React.useCallback(
        function() -- Line: 98; upvalues: u5 (val), u23 (upval), a2 (val), a1 (val)
            if u5 then
                return (u23(a2, a1, u5))
            end

            return nil
        end,
        {u5, a1, a2}
    )
end