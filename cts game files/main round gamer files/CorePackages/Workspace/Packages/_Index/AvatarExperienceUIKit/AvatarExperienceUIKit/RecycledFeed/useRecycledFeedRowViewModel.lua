-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.RecycledFeed.useRecycledFeedRowViewModel
-- Decompile time: 3.70 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local ViewRecycler = require(Parent.ViewRecycler)
local RecycledFeedConstants = require(script.Parent.RecycledFeedConstants)
local RecycledFeedRowContext = require(script.Parent.RecycledFeedRowContext)

require(script.Parent.RecycledFeedTypes)

return function(a1)
    -- Line: 21
    -- upvalues: SignalsReact (val), ViewRecycler (val), React (val), RecycledFeedRowContext (val)
    -- upvalues: RecycledFeedConstants (val)
    local u4 = SignalsReact.useSignalState(a1.itemSignal)
    local v1 = SignalsReact.useSignalState((ViewRecycler.useRecyclingIndex()))
    local v2 = React.useContext(RecycledFeedRowContext)
    local onRowCommitted = v2.onRowCommitted
    local u20 = React.useRef(nil)
    local v3 = v2.itemsByKey[u4.key]
    local u26 = v2.rowViews[u4.kind]
    local v4 = false

    if v3 ~= nil then
        v4 = v3.kind == u4.kind
    end

    local u36 = v4

    if u36 then
        u36 = u26 == nil
    end

    local u41 = v4

    if u41 then
        u41 = u26 ~= nil
    end

    local payload = if not u41 then nil else v3.payload
    local useEffect = React.useEffect
    local v5 = {u36, u4.kind}

    useEffect(
        function() -- Line: 38; upvalues: u36 (val), u4 (val)
            if u36 then
                warn((("RecycledFeed: no row view for kind \"%*\""):format(u4.kind)))
            end
        end,
        v5
    )

    local useLayoutEffect = React.useLayoutEffect
    v5 = {u4.key}

    useLayoutEffect(
        function() -- Line: 44; upvalues: u20 (val), RecycledFeedConstants (upval), u4 (val)
            local current = u20.current

            if current ~= nil then
                current:SetAttribute(RecycledFeedConstants.ROW_KEY_ATTRIBUTE, u4.key)
            end
        end,
        v5
    )

    local useEffect_2 = React.useEffect
    v5 = {u4.key, onRowCommitted, payload}

    useEffect_2(
        function() -- Line: 52; upvalues: onRowCommitted (val)
            onRowCommitted()
        end,
        v5
    )

    local clearRemovedRows = false

    if v3 == nil then
        clearRemovedRows = v2.clearRemovedRows
    end

    local u95 = React.useRef(nil)
    local useMemo = React.useMemo
    local v6 = {u41, clearRemovedRows, u4.key, u26, payload}
    v5 = useMemo(
        function()
            -- Line: 59
            -- upvalues: u41 (val), React (upval), u26 (val), u4 (val), payload (val), clearRemovedRows (val), u95 (val)
            if u41 then
                return (React.createElement(
                    u26,
                    {itemKey = u4.key, payload = payload}
                ))
            end

            if clearRemovedRows then
                return nil
            end

            return u95.current
        end,
        v6
    )
    u95.current = v5

    return {name = u4.key, layoutOrder = v1 or 0, frameRef = u20, content = v5}
end