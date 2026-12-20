-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useTtsStartTimeDrag
-- Decompile time: 3.81 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local React = require(Parent.React)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local useState = React.useState
local clampTtsStartTime = require(MomentsCreation.Utils.clampTtsStartTime)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 31
    -- upvalues: useRef (val), useState (val), useEffect (val), useCallback (val), clampTtsStartTime (val)
    -- types: a1: boolean, a2: number, a3: number, a4: function, a5: function?, a6: function?
    local u8 = useRef(nil)
    local u11 = useRef(false)
    local v1, u15 = useState(false)
    local u18 = useRef(a3)
    local u21 = useRef(0)
    local v2 = {a3}

    useEffect(
        function() -- Line: 50; upvalues: u18 (val), a3 (val)
            u18.current = a3
        end,
        v2
    )

    v2 = {a5}
    local u31 = useCallback(
        function() -- Line: 54; upvalues: u11 (val), u21 (val), u18 (val), u15 (val), a5 (val)
            if u11.current then
                return
            end

            u11.current = true
            u21.current = u18.current

            u15(true)

            if a5 ~= nil then
                a5()
            end
        end,
        v2
    )
    local v3 = {a2, a4}
    local u37 = useCallback(
        function()
            -- Line: 66
            -- upvalues: u11 (val), u8 (val), a2 (val), a4 (val), clampTtsStartTime (upval), u21 (val)
            if not u11.current then
                return
            end

            local current = u8.current

            if current ~= nil and not (a2 <= 0) then
                local v1 = current.DragUDim2.X.Scale * a2
                a4(clampTtsStartTime(u21.current + v1, a2))
            end
        end,
        v3
    )
    local v4 = {a6}
    local u42 = useCallback(
        function() -- Line: 78; upvalues: u11 (val), u15 (val), a6 (val)
            if not u11.current then
                return
            end

            u11.current = false
            u15(false)

            if a6 ~= nil then
                a6(false)
            end
        end,
        v4
    )
    local v5 = {a1, u31, u37, u42, a6}

    useEffect(
        function()
            -- Line: 89
            -- upvalues: a1 (val), u8 (val), u31 (val), u37 (val), u42 (val), u11 (val), u15 (val), a6 (val)
            if not a1 then
                return
            end

            local current = u8.current

            if current == nil then
                return
            end

            local u3 = {}
            local v1 = current.DragStart:Connect(u31)
            local v2 = current.DragContinue:Connect(u37)
            u3[1] = v1
            u3[2] = v2
            u3[3] = current.DragEnd:Connect(u42)

            return function() -- Line: 102; upvalues: u3 (val), u11 (upval), u15 (upval), a6 (upval)
                for i, j in u3 do
                    j:Disconnect()
                end

                if u11.current then
                    u11.current = false
                    u15(false)

                    if a6 ~= nil then
                        a6(true)
                    end
                end
            end
        end,
        v5
    )

    return {dragDetectorRef = u8, isSelected = v1}
end