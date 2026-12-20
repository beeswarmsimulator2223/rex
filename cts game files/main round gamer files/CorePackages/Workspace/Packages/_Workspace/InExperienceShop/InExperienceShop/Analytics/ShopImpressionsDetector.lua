-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Analytics.ShopImpressionsDetector
-- Decompile time: 5.92 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local FIntScanFrequencyInExperienceShop = require(InExperienceShop.Flags.FIntScanFrequencyInExperienceShop)
local isShopInstanceVisible = require(script.Parent.isShopInstanceVisible)

return function(a1)
    -- Line: 25
    -- upvalues: React (val), FIntScanFrequencyInExperienceShop (val), isShopInstanceVisible (val)
    -- types: a1: table
    local u4 = React.useRef(true)
    local u8 = React.useRef(nil)
    local u12 = React.useRef(nil)
    local scanDebounceSeconds = a1.scanDebounceSeconds

    if not scanDebounceSeconds then
        scanDebounceSeconds = FIntScanFrequencyInExperienceShop
    end

    local useCallback = React.useCallback
    local v1 = {a1.getViewPortBounds, a1.viewPortBounds}
    local u22 = useCallback(
        function() -- Line: 32; upvalues: a1 (val)
            if a1.getViewPortBounds then
                return a1.getViewPortBounds()
            end

            return a1.viewPortBounds
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {
        a1.parentRef,
        a1.pageFilter,
        a1.collectObjectsFunc,
        a1.filterImpressionFunc,
        a1.onImpressionsDetected,
        u22,
    }
    local u35 = useCallback_2(
        function() -- Line: 40; upvalues: u4 (val), a1 (val), u22 (val), isShopInstanceVisible (upval), u8 (val)
            if not u4.current then
                return
            end

            if a1.pageFilter and not a1.pageFilter(nil) then
                return
            end

            local v1 = u22()

            if v1 == nil then
                return
            end

            local parentRef = a1.parentRef and a1.parentRef.current

            if parentRef and isShopInstanceVisible(parentRef, v1) then
                u8.current = tick()
                local v2 = {}
                local collectObjectsFunc = a1.collectObjectsFunc
                local v3 = if not collectObjectsFunc then
                    parentRef:GetChildren()
                else
                    collectObjectsFunc(parentRef)
                local v4 = nil
                local v5 = nil

                for i, j in v3, v4, v5 do
                    if j:IsA("GuiObject") and isShopInstanceVisible(j, v1) then
                        if a1.filterImpressionFunc == nil or a1.filterImpressionFunc(j) then
                            table.insert(v2, j)
                        end
                    end
                end

                if #v2 > 0 then
                    a1.onImpressionsDetected(v2)
                end
            end
        end,
        v2
    )
    local useCallback_3 = React.useCallback
    local v3 = {a1.parentRef, scanDebounceSeconds, u35}
    local u45 = useCallback_3(
        function()
            -- Line: 90
            -- upvalues: u4 (val), u12 (val), a1 (val), u8 (val), scanDebounceSeconds (val), u35 (val)
            if not u4.current or u12.current ~= nil then
                return
            end

            if a1.parentRef and a1.parentRef.current then
                local v1 = 0
                local current = u8.current

                if current ~= nil then
                    local v2 = current + scanDebounceSeconds
                    u12.current = v2
                    v1 = v2 - tick()
                end

                if v1 > 0 then
                    task.delay(
                        v1,
                        function() -- Line: 112; upvalues: u4 (upval), u12 (upval), u35 (upval)
                            if not u4.current then
                                return
                            end

                            if u12.current ~= nil then
                                local v1 = tick()

                                if u12.current < v1 then
                                    u12.current = nil
                                    u35()
                                end
                            end
                        end
                    )
                    return
                end

                u12.current = nil
                u35()
            end
        end,
        v3
    )
    local useEffect = React.useEffect
    local v4 = {a1.onRequestImpressionsSignal, u45}

    useEffect(
        function() -- Line: 127; upvalues: u4 (val), u45 (val), a1 (val)
            u4.current = true
            u45()

            local u9 = a1.onRequestImpressionsSignal:connect(function() -- Line: 131; upvalues: u45 (upval)
                u45()
            end)

            return function() -- Line: 135; upvalues: u4 (upval), u9 (val)
                u4.current = false
                u9:disconnect()
            end
        end,
        v4
    )

    v4 = {u22, u45}
    React.useEffect(
        function() -- Line: 141; upvalues: u45 (val)
            u45()
        end,
        v4
    )

    return nil
end