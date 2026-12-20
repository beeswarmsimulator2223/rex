-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.StudioPanels.usePanel
-- Decompile time: 11.10 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local Flags = require(Foundation.Utility.Flags)

require(Foundation.Utility.Plugin.StudioUri)
require(script.Parent.Types)

return function(a1) -- Line: 15; upvalues: React (val), ReactUtils (val), Flags (val); types: a1: table
    local v1, v2, value
    local u4 = React.useRef(nil)
    local u20 = ReactUtils.useRefToState({
        anchorUri = a1.anchorUri,
        position = a1.position,
        depth = a1.depth,
        parentPopoverId = a1.parentPopoverId,
        isFocusable = a1.isFocusable,
        initialSize = if not Flags.FoundationPopoverPluginPoolReclaim then nil else a1.initialSize,
    })
    local u25 = React.useRef(a1.onClose)
    u25.current = a1.onClose
    local u30 = React.useRef(a1.registerPanelAsync)
    u30.current = a1.registerPanelAsync
    local u39 = if not Flags.FoundationPopoverPluginSettleRenders then nil else React.useRef(nil)

    if not Flags.FoundationPopoverPluginSettleRenders then
        local u96, u97 = React.useState(false)
        local u102 = React.useCallback(
            function() -- Line: 114; upvalues: u97 (val), u25 (val)
                u97(true)
                u25.current()
            end,
            {}
        )
        local useAsync = ReactUtils.useAsync
        local v3 = {a1.isOpen, u20, u96}
        v1 = useAsync(
            function()
                -- Line: 119
                -- upvalues: a1 (val), u96 (val), u30 (val), u20 (val), u102 (val), Flags (upval), u4 (val)
                if a1.isOpen and not u96 then
                    local v1, v2 = u30.current(u20.current.anchorUri, u20.current.position, u102, u20.current.depth, u20.current.parentPopoverId, u20.current.isFocusable, if not Flags.FoundationPopoverPluginPoolReclaim then nil else u20.current.initialSize)
                    u4.current = v2

                    return v1
                end

                if u4.current then
                    u4.current()

                    u4.current = nil
                end

                return nil
            end,
            v3
        )
        value = if u96 then nil else if v1.status ~= "ok" then nil else v1.value
        local useEffect_3 = React.useEffect
        local v4 = {a1.isOpen}

        useEffect_3(
            function() -- Line: 146; upvalues: a1 (val), u97 (val)
                if not a1.isOpen then
                    u97(false)
                end
            end,
            v4
        )
    else
        local u57
        local v5, u46 = React.useState(false)
        local u52 = React.useCallback(
            function() -- Line: 60; upvalues: u46 (val), u25 (val)
                u46(true)
                u25.current()
            end,
            {}
        )
        v1, u57 = React.useState(nil)
        local isOpen = a1.isOpen

        if isOpen then
            isOpen = not v5
        end

        local v6 = {isOpen}
        React.useEffect(
            function()
                -- Line: 68
                -- upvalues: isOpen (val), u4 (val), u39 (val), u57 (val), u20 (val), u30 (val), u52 (val)
                -- upvalues: Flags (upval)
                if isOpen then
                    local current = u20.current
                    local u18 = task.spawn(function()
                        -- Line: 80
                        -- upvalues: u30 (upval), current (val), u52 (upval), Flags (upval), u57 (upval), u4 (upval)
                        -- upvalues: u39 (upval)
                        local current_2 = u30.current
                        local anchorUri = current.anchorUri
                        local position = current.position
                        local depth = current.depth
                        local parentPopoverId = current.parentPopoverId
                        local isFocusable = current.isFocusable
                        local initialSize = if not Flags.FoundationPopoverPluginPoolReclaim then
                            nil
                        else
                            current.initialSize
                        local success, err, v1 = pcall(current_2, anchorUri, position, u52, depth, parentPopoverId, isFocusable, initialSize)

                        if not success then
                            u57(nil)
                            return
                        end

                        u4.current = v1
                        u39.current = {anchorUri = current.anchorUri, position = current.position}

                        u57(err)
                    end)

                    return function() -- Line: 99; upvalues: u18 (val)
                        task.cancel(u18)
                    end
                end

                if u4.current then
                    u4.current()

                    u4.current = nil
                end

                u39.current = nil
                u57(nil)

                return nil
            end,
            v6
        )

        value = if v5 then nil else v1
        local useEffect_2 = React.useEffect
        v6 = {a1.isOpen}

        useEffect_2(
            function() -- Line: 106; upvalues: a1 (val), u46 (val)
                if not a1.isOpen then
                    u46(false)
                end
            end,
            v6
        )
    end

    if not Flags.FoundationPopoverPluginSettleRenders then
        local useAsync_2 = ReactUtils.useAsync
        v2 = {value, a1.anchorUri, a1.position}

        useAsync_2(
            function() -- Line: 177; upvalues: value (ref), a1 (val)
                if not value then
                    return nil
                end

                value.updateAsync({
                    targetWidgetUri = a1.anchorUri,
                    targetAnchorPoint = a1.position.targetAnchorPoint,
                    subjectAnchorPoint = a1.position.subjectAnchorPoint,
                    offset = a1.position.offset,
                })

                return nil
            end,
            v2
        )
    else
        local useEffect_4 = React.useEffect
        v2 = {value, a1.anchorUri, a1.position}

        useEffect_4(
            function() -- Line: 154; upvalues: value (ref), u39 (val), a1 (val)
                if not value then
                    return nil
                end

                local current = u39.current

                if current
                    and current.anchorUri == a1.anchorUri
                    and current.position == a1.position then
                    return nil
                end

                u39.current = {anchorUri = a1.anchorUri, position = a1.position}
                local u19 = task.spawn(function() -- Line: 164; upvalues: value (upval), a1 (upval)
                    value.updateAsync({
                        targetWidgetUri = a1.anchorUri,
                        targetAnchorPoint = a1.position.targetAnchorPoint,
                        subjectAnchorPoint = a1.position.subjectAnchorPoint,
                        offset = a1.position.offset,
                    })
                end)

                return function() -- Line: 172; upvalues: u19 (val)
                    task.cancel(u19)
                end
            end,
            v2
        )
    end

    React.useEffect(
        function() -- Line: 191; upvalues: u4 (val)
            return function() -- Line: 192; upvalues: u4 (upval)
                if u4.current then
                    u4.current()
                end
            end
        end,
        {}
    )

    return value
end