-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.Responsive
-- Decompile time: 61.18 ms

local GuiService = game:GetService("GuiService")
local VRService = game:GetService("VRService")
local Parent = (script:FindFirstAncestor("Responsive")).Parent
local StandardBreakpoints = require(script.Parent.CommonConfigs.StandardBreakpoints)
local InputMode = require(script.Parent.InputMode)
local Signal = (require(Parent.AppCommonLib)).Signal
local FindFirstAncestorWithTag = require(script.Parent.FindFirstAncestorWithTag)
local u40 = setmetatable(
    {},
    {__mode = "k"}
)
local u41 = {}
u41.__index = u41
local rules = StandardBreakpoints.rules
local u43 = {}
u43.__index = u43

function u43.new(a1) -- Line: 61; upvalues: u43 (val); types: a1: table
    local v1
    local v2 = {_hasSizeRules = false, _hasInputRules = false, _currentKey = "Default", _config = a1 or {}}
    v2._currentRule = {Key = "Default"}
    local v3 = false
    local v4 = false
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        v1 = v3

        if not v1 then
            v1 = true

            if j.minWidth == nil then
                v1 = true

                if j.maxWidth == nil then
                    v1 = true

                    if j.minHeight == nil then
                        v1 = true

                        if j.maxHeight == nil then
                            v1 = true

                            if j.maxRatio == nil then
                                v1 = j.minRatio ~= nil
                            end
                        end
                    end
                end
            end
        end

        v3 = v1
        v1 = v4

        if not v1 then
            v1 = true

            if j.preferredInput == nil then
                v1 = j.lastInput ~= nil
            end
        end

        v4 = v1
    end

    v2._hasSizeRules = v3
    v2._hasInputRules = v4

    return (setmetatable(v2, u43))
end

function u43:hasSizeRules() -- Line: 97
    return self._hasSizeRules
end

function u43:hasInputRules() -- Line: 100
    return self._hasInputRules
end

function u43:currentRule() -- Line: 104
    return self._currentRule
end

function u43:currentKey() -- Line: 107
    return self._currentKey
end

function u43:resolve(a2, a3, a4, a5, a6)
    -- Line: 113
    -- types: self: table, a2: number, a3: number, a4: string, a5: string, a6: boolean
    local Key, _config, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local dispatch = 0

    while true do
        if not (dispatch < 25) then
            if not (dispatch < 26) then
                return false
            end

            v1._currentKey = Key
            v1._currentRule = v10

            return true
        end

        if dispatch < 24 then
            Key = "Default"
            v10 = {}
            v11 = a2 / a3
            _config = self._config
            v3 = nil
            v4 = nil
            local dispatchExit = nil
            v2, v6, v7, v8, v9, v1 = a2, a3, a4, a5, a6, self

            for k, n in _config, v3, v4 do
                local dispatch2 = 1

                while true do
                    if dispatch2 < 12 then
                        if dispatch2 < 6 then
                            if dispatch2 < 3 then
                                if dispatch2 < 2 then
                                    dispatch2 = if n.minWidth == nil then 3 else 2
                                else
                                    v5 = false
                                    dispatch2 = if not (n.minWidth <= v2) then 21 else 3
                                end
                            elseif dispatch2 < 4 then
                                dispatch2 = if n.maxWidth == nil then 5 else 4
                            elseif dispatch2 < 5 then
                                v5 = false
                                dispatch2 = if not (v2 <= n.maxWidth) then 21 else 5
                            else
                                dispatch2 = if n.minHeight == nil then 7 else 6
                            end
                        elseif dispatch2 < 9 then
                            if dispatch2 < 7 then
                                v5 = false
                                dispatch2 = if not (n.minHeight <= v6) then 21 else 7
                            elseif dispatch2 < 8 then
                                dispatch2 = if n.maxHeight == nil then 9 else 8
                            else
                                v5 = false
                                dispatch2 = if not (v6 <= n.maxHeight) then 21 else 9
                            end
                        elseif dispatch2 < 10 then
                            dispatch2 = if n.minRatio == nil then 11 else 10
                        elseif dispatch2 < 11 then
                            v5 = false
                            dispatch2 = if not (n.minRatio <= v11) then 21 else 11
                        else
                            dispatch2 = if n.maxRatio == nil then 13 else 12
                        end
                    elseif dispatch2 < 17 then
                        if dispatch2 < 14 then
                            if dispatch2 < 13 then
                                v5 = false
                                dispatch2 = if not (v11 <= n.maxRatio) then 21 else 13
                            else
                                dispatch2 = if n.preferredInput == nil then 15 else 14
                            end
                        elseif dispatch2 < 15 then
                            v5 = false
                            dispatch2 = if v7 ~= n.preferredInput then 21 else 15
                        elseif dispatch2 < 16 then
                            dispatch2 = if n.lastInput == nil then 17 else 16
                        else
                            v5 = false
                            dispatch2 = if v8 ~= n.lastInput then 21 else 17
                        end
                    elseif dispatch2 < 20 then
                        if dispatch2 < 18 then
                            v5 = true
                            dispatch2 = if n.spatial == nil then 21 else 18
                        elseif dispatch2 < 19 then
                            dispatch2 = if v9 == n.spatial then 20 else 19
                        else
                            v5 = false
                            dispatch2 = 21
                        end
                    elseif dispatch2 < 21 then
                        v5 = true
                        dispatch2 = 21
                    else
                        if not (dispatch2 < 22) then
                            v10 = n
                            Key = n.Key
                            dispatchExit = 24
                            break
                        end

                        if not v5 then
                            break
                        else
                            dispatch2 = 22
                        end
                    end
                end

                if dispatchExit then
                    break
                end
            end

            if not dispatchExit then end

            dispatch = 24
        else
            dispatch = if Key == v1._currentKey then 26 else 25
        end
    end
end

function u41.new() -- Line: 153; upvalues: VRService (val), Signal (val), u41 (val), InputMode (val)
    local u0 = {_hasInputRules = false, _hasSizeRules = false, _refCount = 1}
    u0._vrEnabled = VRService.VREnabled
    u0._changed = Signal.new()
    u0._absoluteSize = Vector2.zero
    u0._configResolvers = {default = {}}
    local u12 = setmetatable(u0, u41)
    u0._inputModeConnection = InputMode.connect(function() -- Line: 181; upvalues: u0 (val), u12 (val)
        if u0._hasInputRules then
            u12:resolve()
        end
    end)
    u0._vrEnabledConnection = (VRService:GetPropertyChangedSignal("VREnabled")):Connect(function()
        -- Line: 187
        -- upvalues: u0 (val), VRService (upval), u12 (val)
        u0._vrEnabled = VRService.VREnabled
        u12:resolve()
    end)

    return u12
end

function u41:incRef() -- Line: 195
    self._refCount = self._refCount + 1
end

function u41.destroy(a1) -- Line: 200; upvalues: u40 (val)
    if 1 < a1._refCount then
        a1._refCount = a1._refCount - 1
        return
    end

    if a1._layerCollectorSizeConnection then
        a1._layerCollectorSizeConnection:Disconnect()

        a1._layerCollectorSizeConnection = nil
    end

    if a1._inputModeConnection then
        a1._inputModeConnection:disconnect()

        a1._inputModeConnection = nil
    end

    if a1._vrEnabledConnection then
        a1._vrEnabledConnection:Disconnect()

        a1._vrEnabledConnection = nil
    end

    a1._changed = nil

    for i, j in u40 do
        if j == a1 then
            u40[i] = nil
        end
    end
end

function u41:connect(a2) -- Line: 227
    if self._changed == nil then
        error("Connecting to dead signal!")
    end

    return self._changed:connect(a2)
end

function u41:currentRule(a2) -- Line: 235; types: self: table, a2: string?
    return self._configResolvers[a2 or "default"]:currentRule()
end

function u41:currentKey(a2) -- Line: 240; types: self: table, a2: string?
    return self._configResolvers[a2 or "default"]:currentKey()
end

function u41:updateAbsoluteSize(a2) -- Line: 246; upvalues: GuiService (val)
    local AbsoluteSize = a2.AbsoluteSize

    if a2:IsA("LayerCollector") then
        local success, err = pcall(function() -- Line: 250; upvalues: a2 (val)
            return a2.IgnoreGuiInset
        end)

        if success and err then
            AbsoluteSize = AbsoluteSize + (GuiService:GetGuiInset())
        end
    end

    if AbsoluteSize.X ~= self._absoluteSize.X
        or AbsoluteSize.Y ~= self._absoluteSize.Y then
        self._absoluteSize = AbsoluteSize

        if self._hasSizeRules then
            self:resolve()
        end
    end
end

function u41:resolve() -- Line: 269; upvalues: InputMode (val)
    if not self._configResolvers then
        return
    end

    local v1 = self._absoluteSize.X or 1
    local v2 = self._absoluteSize.Y or 1
    local v3 = InputMode.preferred()
    local v4 = InputMode.last()
    local v5 = false

    for i, j in self._configResolvers do
        if j:resolve(v1, v2, v3, v4, self._vrEnabled) then
            v5 = true
        end
    end

    if v5 then
        self._changed:fire()
    end
end

function is_array(self) -- Line: 292
    local v1 = false

    if type(self) == "table" then
        v1 = self[1] ~= nil
    end

    return v1
end

function u41:setConfig(a2) -- Line: 299; upvalues: u43 (val)
    local v1

    if is_array(a2) then
        a2 = {default = a2}
    end

    local v2 = false
    local v3 = false
    local v4 = {}

    if not a2 then
        v1 = self
    else
        local v5 = nil
        local v6 = nil
        v1 = self

        for i, j in a2, v5, v6 do
            v4[i] = (u43.new(j))
            v2 = v2 or v4[i]:hasSizeRules()
            v3 = v3 or v4[i]:hasInputRules()
        end
    end

    v1._hasInputRules = v3
    v1._hasSizeRules = v2
    v1._configResolvers = v4

    v1:resolve()
end

function u41:setLocalInstance(a2, a3)
    -- Line: 327
    -- upvalues: FindFirstAncestorWithTag (val)
    -- types: self: table, a2: userdata
    if typeof(a2) ~= "Instance" then
        error("setLocalInstance arg1 expects Instance")
        return
    end

    local u29 = if typeof(a3) ~= "string" then
        if typeof(a3) ~= "Instance" then a2:FindFirstAncestorWhichIsA("LayerCollector") else a3
    else
        FindFirstAncestorWithTag(a2, a3) or a2

    if u29 == nil then
        u29 = a2
    end

    if self._layerCollectorSizeConnection then
        self._layerCollectorSizeConnection:Disconnect()

        self._layerCollectorSizeConnection = nil
    end

    if u29 then
        self._layerCollectorSizeConnection = (u29:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
            -- Line: 353
            -- upvalues: self (val), u29 (ref)
            self:updateAbsoluteSize(u29)
        end)
        self:updateAbsoluteSize(u29)
    end
end

return {
    DefaultKey = "Default",
    bindContainer = function(a1, a2) -- Line: 362; upvalues: u40 (val), u41 (val), rules (val); types: a1: userdata, a2: table?
        local v1
        local v2 = u40[a1]

        if a2 == nil and v2 then
            v2:incRef()
            return v2
        end

        v2 = u41.new()
        v2:setLocalInstance(a1, a1)
        v2:setConfig(a2 or rules)

        if v1 then
            u40[a1] = v2
        end

        return v2
    end,
}