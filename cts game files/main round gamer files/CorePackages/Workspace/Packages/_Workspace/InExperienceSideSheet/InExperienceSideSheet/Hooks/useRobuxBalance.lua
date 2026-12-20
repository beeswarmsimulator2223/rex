-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Hooks.useRobuxBalance
-- Decompile time: 1.79 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local fetchRobuxBalance = require(InExperienceSideSheet.Utils.fetchRobuxBalance)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)

return function()
    -- Line: 10
    -- upvalues: React (val), SignalsReact (val), getSideSheetVisibility (val), fetchRobuxBalance (val)
    local v1, u4 = React.useState(nil)
    local u8 = React.useRef(true)
    local u12 = SignalsReact.useSignalState(getSideSheetVisibility)

    React.useEffect(
        function() -- Line: 15; upvalues: u8 (val)
            u8.current = true
            return function() -- Line: 17; upvalues: u8 (upval)
                u8.current = false
            end
        end,
        {}
    )

    local u22 = React.useCallback(
        function() -- Line: 22; upvalues: fetchRobuxBalance (upval), u8 (val), u4 (val)
            fetchRobuxBalance(function(a1) -- Line: 23; upvalues: u8 (upval), u4 (upval); types: a1: number
                if u8.current then
                    u4(a1)
                end
            end)
        end,
        {}
    )
    local v2 = {u12, u22}

    React.useEffect(
        function() -- Line: 30; upvalues: u12 (val), u22 (val)
            if u12 then
                u22()
            end
        end,
        v2
    )

    return v1
end