-- Script path: game:GetService("CorePackages").Packages._Index["Motion-31ab8d40-0.0.7"].Motion.AnimatePresence.AnimatePresence
-- Decompile time: 6.60 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local PresenceChild = require(script.Parent.PresenceChild)
local PresenceState = require(Parent_2.Enums.PresenceState)

local function getCompositeKey(a1, a2) -- Line: 55; types: a1: string
    if typeof(a2) == "table" and a2.props and a2.props.presenceId then
        return string.format("%s:%s", a1, (tostring(a2.props.presenceId)))
    end

    return a1
end

return function(a1) -- Line: 63; upvalues: React (val), PresenceState (val), PresenceChild (val); types: a1: table
    local children = a1.children
    local childData = if a1.childData == nil then nil else a1.childData
    local onExitComplete = if a1.onExitComplete == nil then nil else a1.onExitComplete
    local u12, u13 = React.useState({})
    local u17 = React.useRef({})
    local v1 = {children}

    React.useEffect(
        function() -- Line: 73; upvalues: children (val), PresenceState (upval), u12 (val), u13 (val), u17 (val)
            local format_2, presenceId_2, v1, v2, v3
            local u0 = {}

            if children ~= nil and typeof(children) == "table" then
                local format, presenceId

                for k, v in pairs(children) do
                    if typeof(v) == "table" and v.type ~= nil then
                        if typeof(v) ~= "table" or not v.props or not v.props.presenceId then
                            v2 = k
                        else
                            format = string.format
                            presenceId = v.props.presenceId
                            v2 = format("%s:%s", k, (tostring(presenceId)))
                        end

                        u0[v2] = {type = PresenceState.Entering, component = v, dictionaryKey = k}
                    end
                end
            end

            for k2, i in pairs(u12) do
                v2 = false

                if children ~= nil and typeof(children) == "table" then
                    for k3, j in pairs(children) do
                        if typeof(j) == "table" and j.type ~= nil then
                            if typeof(j) ~= "table"
                                or not j.props
                                or not j.props.presenceId then
                                v1 = k3
                            else
                                format_2 = string.format
                                presenceId_2 = j.props.presenceId
                                v1 = format_2("%s:%s", k3, (tostring(presenceId_2)))
                            end

                            if v1 == k2 then
                                v2 = true
                                break
                            end
                        end
                    end
                end

                if not v2 and i.isPresent then
                    v3 = {
                        type = PresenceState.Exiting,
                        component = i.component,
                        dictionaryKey = i.dictionaryKey,
                    }
                    u0[k2] = v3
                end
            end

            if next(u0) ~= nil then
                u13(function(a1) -- Line: 120; upvalues: u0 (val), PresenceState (upval), u17 (upval)
                    local v1
                    local v2 = table.clone(a1)

                    for k, v in pairs(u0) do
                        if v.type == PresenceState.Entering then
                            v1 = {
                                isPresent = true,
                                safeToRemove = false,
                                component = v.component,
                                dictionaryKey = v.dictionaryKey,
                            }
                            v2[k] = v1
                        elseif v.type == PresenceState.Exiting
                            and v2[k]
                            and v2[k].isPresent then
                            v1 = {
                                isPresent = false,
                                safeToRemove = false,
                                component = v.component,
                                dictionaryKey = v.dictionaryKey,
                            }
                            v2[k] = v1
                            u17.current[k] = true
                        end
                    end

                    return v2
                end)
            end
        end,
        v1
    )

    local u30 = React.useCallback(
        function(a1) -- Line: 150; upvalues: u17 (val), u13 (val)
            if u17.current[a1] then
                u17.current[a1] = nil
                u13(function(a1_2) -- Line: 154; upvalues: a1 (val)
                    local v1 = table.clone(a1_2)

                    if v1[a1] then
                        v1[a1] = {
                            isPresent = false,
                            safeToRemove = true,
                            component = v1[a1].component,
                            dictionaryKey = v1[a1].dictionaryKey,
                        }
                    end

                    return v1
                end)
            end
        end,
        {}
    )
    local v2 = {u12}

    React.useEffect(
        function() -- Line: 170; upvalues: u12 (val), u13 (val), onExitComplete (val)
            local u0 = {}
            local v1 = false

            for k, v in pairs(u12) do
                if v.safeToRemove then
                    v1 = true
                    u0[k] = true
                end
            end

            if v1 then
                u13(function(a1) -- Line: 182; upvalues: u0 (val), onExitComplete (upval)
                    local v1 = {}

                    for k, v in pairs(a1) do
                        if not u0[k] then
                            v1[k] = v
                        elseif onExitComplete then
                            onExitComplete(k)
                        end
                    end

                    return v1
                end)
            end
        end,
        v2
    )

    local v3 = {}

    for k, v in pairs(u12) do
        if not v.safeToRemove then
            table.insert(
                v3,
                (React.createElement(
                    PresenceChild,
                    {
                        key = k,
                        presenceId = k,
                        isPresent = v.isPresent,
                        onExitComplete = function() -- Line: 208; upvalues: u30 (val), k (val)
                            u30(k)
                        end,
                        childData = childData,
                        children = v.component,
                    },
                    v.component
                ))
            )
        end
    end

    return React.createElement(
        React.Fragment,
        {},
        v3
    )
end