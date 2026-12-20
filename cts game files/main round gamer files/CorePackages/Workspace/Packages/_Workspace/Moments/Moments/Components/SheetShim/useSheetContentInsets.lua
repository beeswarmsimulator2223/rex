-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.SheetShim.useSheetContentInsets
-- Decompile time: 3.85 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)

require(script.Parent.SheetShimTypes)
require(script.Parent.getSheetStructure)

local readSheetContentInsets = require(script.Parent.readSheetContentInsets)
local RunService = game:GetService("RunService")
local u31 = table.freeze({bottom = 0, right = 0})

return function(a1, a2)
    -- Line: 22
    -- upvalues: React (val), readSheetContentInsets (val), RunService (val), u31 (val)
    -- types: a2: function?
    local u5 = React.useRef(a2)
    u5.current = a2
    local u9 = React.useRef(nil)
    local u13 = React.useRef(false)
    local u18 = React.useCallback(
        function(a1) -- Line: 32; upvalues: u9 (val), u5 (val)
            local current = u9.current

            if current ~= nil
                and current.bottom == a1.bottom
                and current.right == a1.right then
                return
            end

            u9.current = a1

            if u5.current ~= nil then
                u5.current(a1)
            end
        end,
        {}
    )
    local u20 = a2 ~= nil
    local v1 = {a1, u20, u18}

    React.useLayoutEffect(
        function()
            -- Line: 45
            -- upvalues: a1 (val), u20 (val), u13 (val), u18 (val), readSheetContentInsets (upval), RunService (upval)
            -- upvalues: u31 (upval)
            if a1 ~= nil and u20 then
                u13.current = false

                local function sample()
                    -- Line: 51
                    -- upvalues: u13 (upval), u18 (upval), readSheetContentInsets (upval), a1 (upval)
                    if not u13.current then
                        u18(readSheetContentInsets(a1))
                    end
                end

                if not u13.current then
                    u18(readSheetContentInsets(a1))
                end

                local PropertyChangedSignal = if a1.scroller == nil then
                    a1.sheet:GetPropertyChangedSignal("Position")
                else
                    a1.scroller:GetPropertyChangedSignal("CanvasPosition")
                local u26 = {}
                u26[1] = (PropertyChangedSignal:Connect(sample))
                u26[2] = RunService.RenderStepped:Connect(sample)

                return function() -- Line: 69; upvalues: u26 (val), u18 (upval), u31 (upval)
                    for i, j in u26 do
                        j:Disconnect()
                    end

                    u18(u31)
                end
            end

            return nil
        end,
        v1
    )

    return React.useCallback(
        function() -- Line: 77; upvalues: u13 (val), u18 (val), u31 (upval)
            u13.current = true
            u18(u31)
        end,
        {u18}
    )
end