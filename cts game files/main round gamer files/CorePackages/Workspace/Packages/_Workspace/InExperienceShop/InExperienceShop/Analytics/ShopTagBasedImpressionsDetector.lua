-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Analytics.ShopTagBasedImpressionsDetector
-- Decompile time: 4.11 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local CollectionService = game:GetService("CollectionService")
local React = require(Parent.React)
local UnifiedEventLogConstants = (require(Parent.AvatarExperienceAnalytics)).UnifiedEventLogConstants
local ShopScreenSizeImpressionsDetector = require(script.Parent.ShopScreenSizeImpressionsDetector)

return function(a1)
    -- Line: 21
    -- upvalues: React (val), CollectionService (val), UnifiedEventLogConstants (val)
    -- upvalues: ShopScreenSizeImpressionsDetector (val)
    -- types: a1: table
    local u4 = React.useRef({})
    local u8 = React.useRef({})
    local v1 = React.useCallback(
        function(a1) -- Line: 25; upvalues: u4 (val); types: a1: userdata
            return not u4.current[a1:GetFullName()]
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v2 = {a1.extensions}
    local v3 = useCallback_2(
        function(a1_2) -- Line: 29; upvalues: u4 (val), u8 (val), a1 (val); types: a1_2: table
            local v1 = {}
            local v2 = nil
            local v3 = nil

            for i, j in a1_2, v2, v3 do
                local FullName = j:GetFullName()

                if not u4.current[FullName] then
                    v1[FullName] = j

                    if not u8.current[FullName] then
                        u8.current[FullName] = (j.AncestryChanged:Connect(function()
                            -- Line: 39
                            -- upvalues: j (val), u4 (upval), FullName (val), u8 (upval)
                            if not j.Parent then
                                u4.current[FullName] = nil

                                if u8.current[FullName] then
                                    u8.current[FullName]:Disconnect()

                                    u8.current[FullName] = nil
                                end
                            end
                        end))
                    end

                    u4.current[FullName] = true
                end
            end

            if next(v1) and a1.extensions then
                v2 = nil
                v3 = nil

                for k, n in v1, v2, v3 do
                    for m, i5 in a1.extensions do
                        i5({visibleInstance = n})
                    end
                end
            end
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 63; upvalues: u8 (val)
            return function() -- Line: 64; upvalues: u8 (upval)
                for i, j in u8.current do
                    if j then
                        j:Disconnect()
                    end
                end

                u8.current = {}
            end
        end,
        {}
    )

    return React.createElement(
        ShopScreenSizeImpressionsDetector,
        {
            parentRef = a1.parentRef,
            pageFilter = a1.pageFilter,
            onRequestImpressionsSignal = a1.requestImpressionsSignal,
            filterImpressionFunc = v1,
            onImpressionsDetected = v3,
            collectObjectsFunc = React.useCallback(
                function() -- Line: 74; upvalues: CollectionService (upval), UnifiedEventLogConstants (upval)
                    return CollectionService:GetTagged(UnifiedEventLogConstants.TAG_NAME)
                end,
                {}
            ),
        }
    )
end