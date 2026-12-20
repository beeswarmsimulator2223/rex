-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Hooks.useShopImpressionsDetector
-- Decompile time: 7.48 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Signal = (require(Parent.AppCommonLib)).Signal

return function(a1) -- Line: 20; upvalues: React (val), Signal (val), InExperienceShop (val); types: a1: table
    local u5 = React.useMemo(
        function() -- Line: 21; upvalues: Signal (upval)
            return Signal.new()
        end,
        {}
    )
    local u9 = React.useRef(nil)
    local useEffect = React.useEffect
    local v1 = {a1.externalScrollSignal, u5}

    useEffect(
        function() -- Line: 27; upvalues: a1 (val), u5 (val)
            local externalScrollSignal = a1.externalScrollSignal

            if externalScrollSignal == nil then
                return function() -- Line: 30
                end
            end

            local u6 = externalScrollSignal:connect(function() -- Line: 33; upvalues: u5 (upval)
                u5:fire()
            end)

            return function() -- Line: 37; upvalues: u6 (val)
                u6:disconnect()
            end
        end,
        v1
    )

    v1 = {u5}
    local v2 = React.useCallback(
        function() -- Line: 42; upvalues: u5 (val)
            u5:fire()
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1.isPageActive}
    local u28 = useCallback_2(
        function() -- Line: 46; upvalues: a1 (val)
            return a1.isPageActive
        end,
        v3
    )
    local useMemo_2 = React.useMemo
    local v4 = {a1.pageType, u28, u5}

    return {
        gridRef = u9,
        onLayoutChange = v2,
        impressionsDetector = useMemo_2(
            function()
                -- Line: 50
                -- upvalues: InExperienceShop (upval), React (upval), u9 (val), u28 (val), u5 (val), a1 (val)
                local Analytics = require(InExperienceShop.Analytics)
                return React.createElement(
                    Analytics.ShopTagBasedImpressionsDetector,
                    {
                        parentRef = u9,
                        pageFilter = u28,
                        requestImpressionsSignal = u5,
                        extensions = {
                            Analytics.InExperienceShopUnifiedImpressionsReporter(a1.pageType),
                        },
                    }
                )
            end,
            v4
        ),
    }
end