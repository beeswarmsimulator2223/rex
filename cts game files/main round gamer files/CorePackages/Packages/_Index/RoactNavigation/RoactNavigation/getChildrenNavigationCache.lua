-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.getChildrenNavigationCache
-- Decompile time: 0.87 ms

return function(a1) -- Line: 3
    if not a1 then
        return {}
    end

    if not a1._childrenNavigation then
        a1._childrenNavigation = {}
    end

    local _childrenNavigation = a1._childrenNavigation
    local v1 = {}

    for i, j in a1.state.routes or {} do
        v1[j.key] = true
    end

    if not a1.state.isTransitioning then
        for k, n in _childrenNavigation do
            if not v1[k] then
                _childrenNavigation[k] = nil
            end
        end
    end

    return a1._childrenNavigation
end