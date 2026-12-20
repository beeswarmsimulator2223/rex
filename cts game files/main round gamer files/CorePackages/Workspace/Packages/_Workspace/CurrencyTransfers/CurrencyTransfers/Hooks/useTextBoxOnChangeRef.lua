-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Hooks.useTextBoxOnChangeRef
-- Decompile time: 3.50 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local GetFFlagCurrencyTransferFixTextBoxInput = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFixTextBoxInput)

return function(a1, a2)
    -- Line: 18
    -- upvalues: React (val), GetFFlagCurrencyTransferFixTextBoxInput (val)
    -- types: a1: function, a2: function
    local u5 = React.useRef(nil)
    local u9 = React.useRef(false)

    return React.useCallback(
        function(a1_2)
            -- Line: 29
            -- upvalues: u5 (val), GetFFlagCurrencyTransferFixTextBoxInput (upval), u9 (val), a1 (val), a2 (val)
            -- types: a1_2: userdata?
            if u5.current then
                for i, v in ipairs(u5.current) do
                    v:Disconnect()
                end

                u5.current = nil
            end

            if a1_2 then
                local v1 = {}
                table.insert(
                    v1,
                    ((a1_2:GetPropertyChangedSignal("Text")):Connect(function()
                        -- Line: 41
                        -- upvalues: a1_2 (val), GetFFlagCurrencyTransferFixTextBoxInput (upval), u9 (upval), a1 (upval)
                        local Text = a1_2.Text
                        local v1 = Text:gsub("%D", "")

                        if v1 ~= Text then
                            a1_2.Text = v1
                        end

                        if GetFFlagCurrencyTransferFixTextBoxInput() and u9.current and v1 == "" then
                            return
                        end

                        a1((tonumber(v1)))
                    end))
                )

                if a2 then
                    table.insert(
                        v1,
                        (a1_2.Focused:Connect(function()
                            -- Line: 60
                            -- upvalues: GetFFlagCurrencyTransferFixTextBoxInput (upval), a1_2 (val), u9 (upval)
                            -- upvalues: a2 (upval)
                            if GetFFlagCurrencyTransferFixTextBoxInput() then
                                a1_2.CursorPosition = #a1_2.Text + 1
                                u9.current = true

                                task.delay(
                                    0.1,
                                    function() -- Line: 67; upvalues: u9 (upval)
                                        u9.current = false
                                    end
                                )
                            end

                            a2(true, false)
                        end))
                    )

                    table.insert(
                        v1,
                        (a1_2.FocusLost:Connect(function(a1) -- Line: 77; upvalues: a2 (upval); types: a1: boolean
                            a2(false, a1)
                        end))
                    )
                end

                u5.current = v1
            end
        end,
        {a1, a2}
    )
end