-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.components.WhatsNewAnchor
-- Decompile time: 6.59 ms

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Parent = WhatsNew.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local GetWhatsNewStore = require(WhatsNew.store.GetWhatsNewStore)
local View = Foundation.View

local function isGuiObjectReady(a1) -- Line: 26; types: a1: userdata
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = false

    if 0 < AbsoluteSize.X then
        v1 = 0 < AbsoluteSize.Y
    end

    return v1
end

return React.memo(function(a1)
    -- Line: 31
    -- upvalues: GetWhatsNewStore (val), React (val), View (val)
    -- types: a1: table
    local u2 = GetWhatsNewStore()
    local anchorId = a1.anchorId
    local u7 = React.useRef(nil)
    local v1 = {u2, anchorId}
    local u14 = React.useCallback(
        function(a1) -- Line: 36; upvalues: u2 (val), anchorId (val); types: a1: userdata?
            if a1 == nil then
                return
            end

            local setAnchorReady = u2.setAnchorReady
            local AbsoluteSize = a1.AbsoluteSize
            local v1 = false

            if 0 < AbsoluteSize.X then
                v1 = 0 < AbsoluteSize.Y
            end

            setAnchorReady(anchorId, v1, a1)
        end,
        v1
    )
    local v2 = {u2, anchorId, u14}
    local v3 = React.useCallback(
        function(a1) -- Line: 43; upvalues: u7 (val), u2 (val), anchorId (val), u14 (val); types: a1: userdata?
            if a1 == nil then
                local current = u7.current
                u7.current = nil

                if current ~= nil then
                    u2.unregisterAnchor(anchorId, current)
                end

                return
            end

            u7.current = a1
            u2.registerAnchor(anchorId, a1)

            if u2.getAnchorRef(anchorId) == a1 then
                u14(a1)
            end
        end,
        v2
    )
    local v4 = {u2, anchorId}

    React.useEffect(
        function() -- Line: 59; upvalues: u2 (val), anchorId (val), u7 (val)
            return function() -- Line: 60; upvalues: u2 (upval), anchorId (upval), u7 (upval)
                u2.unregisterAnchor(anchorId, u7.current)
            end
        end,
        v4
    )

    return React.createElement(
        View,
        {
            ref = v3,
            tag = a1.tag or "size-full-0 auto-y",
            LayoutOrder = a1.LayoutOrder,
            onAbsoluteSizeChanged = React.useCallback(
                function(a1) -- Line: 65; upvalues: u14 (val); types: a1: userdata
                    u14(a1)
                end,
                {u14}
            ),
        },
        a1.children
    )
end)