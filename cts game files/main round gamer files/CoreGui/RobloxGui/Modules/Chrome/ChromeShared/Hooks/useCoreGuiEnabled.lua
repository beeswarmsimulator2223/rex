-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Hooks.useCoreGuiEnabled
-- Decompile time: 1.02 ms

local CorePackages = game:GetService("CorePackages")
local StarterGui = game:GetService("StarterGui")
local React = require(CorePackages.Packages.React)

function useCoreGuiEnabled(a1) -- Line: 5; upvalues: React (val), StarterGui (val)
    local v1, u9 = React.useState(StarterGui:GetCoreGuiEnabled(a1))
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 7; upvalues: StarterGui (upval), a1 (val), u9 (val)
            local u5 = StarterGui.CoreGuiChangedSignal:Connect(function(a1_2, a2)
                -- Line: 9
                -- upvalues: a1 (upval), u9 (upval)
                -- types: a2: boolean
                if a1_2 == a1 then
                    u9(a2)
                end
            end)
            u9(StarterGui:GetCoreGuiEnabled(a1))

            return function() -- Line: 16; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v2
    )

    return v1
end

return useCoreGuiEnabled