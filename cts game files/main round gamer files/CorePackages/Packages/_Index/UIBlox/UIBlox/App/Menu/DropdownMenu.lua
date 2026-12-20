-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Menu.DropdownMenu
-- Decompile time: 11.51 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Cryo = require(Parent_2.Cryo)
local Images = require(Parent.App.ImageSet.Images)
local ControlState = require(Parent.Core.Control.Enum.ControlState)
local DropdownMenuList = require(Parent.App.Menu.DropdownMenuList)
local DropdownMenuCell = require(Parent.App.Menu.DropdownMenuCell)
local validateColorInfo = require(Parent.Core.Style.Validator.validateColorInfo)
local bind = require(Parent.Utility.bind)
local useStyle = require(Parent.Core.Style.useStyle)
local StyleDefaults = require(script.Parent.StyleDefaults)

local function getCellDataKey(a1) -- Line: 27
    if a1.key ~= nil then
        return a1.key
    end

    return a1.text
end

local u60 = Roact.Component:extend("DropdownMenu")
u60.validateProps = t.strictInterface({
    placeholder = t.string,
    onChange = t.callback,
    height = t.optional(t.UDim),
    screenSize = t.Vector2,
    showDropShadow = t.optional(t.boolean),
    fixedListHeight = t.optional(t.number),
    errorState = t.optional(t.boolean),
    isDisabled = t.optional(t.boolean),
    onMenuOpenChange = t.optional(t.callback),
    menuListBackground = t.optional(validateColorInfo),
    cellDatas = t.array(
        t.strictInterface({
            icon = t.optional(t.union(t.table, t.string)),
            text = t.string,
            key = t.optional(t.string),
            disabled = t.optional(t.boolean),
            keyCodeLabel = t.optional(
                t.union(
                    t.enum(Enum.KeyCode),
                    t.strictInterface({
                        key = t.enum(Enum.KeyCode),
                        axis = t.optional(t.string),
                    })
                )
            ),
            iconColorOverride = t.optional(t.Color3),
            textColorOverride = t.optional(t.Color3),
        })
    ),
    menuStateColors = t.optional(
        t.strictInterface({
            buttonDefault = t.optional(validateColorInfo),
            contentDefault = t.optional(validateColorInfo),
            alert = t.optional(validateColorInfo),
        })
    ),
    enableTokenOverride = t.optional(t.boolean),
    isForcedClosed = t.optional(t.boolean),
    selectionOrder = t.optional(t.number),
    dropdownMenuListPositionFixed = t.optional(t.boolean),
    defaultKey = t.optional(t.string),
})
u60.defaultProps = {showDropShadow = false, enableTokenOverride = false, dropdownMenuListPositionFixed = false}

function u60.didUpdate(a1, a2, a3) -- Line: 129
    if a1.props.onMenuOpenChange and a1.state.menuOpen ~= a3.menuOpen then
        a1.props.onMenuOpenChange(a1.state.menuOpen)
    end
end

function u60.init(a1) -- Line: 135; upvalues: Cryo (val), bind (val)
    a1:setState({
        menuOpen = false,
        selectedKey = a1.props.defaultKey,
        absoluteSize = Vector2.new(0, 0),
    })

    function a1.openMenu() -- Line: 142; upvalues: a1 (val)
        a1:setState({menuOpen = true})
    end

    function a1.closeMenu() -- Line: 148; upvalues: a1 (val)
        a1:setState({menuOpen = false})
    end

    function a1.onSelect(a1_2) -- Line: 154; upvalues: a1 (val)
        a1:setState({menuOpen = false, selectedKey = a1_2})
        a1.props.onChange(a1_2)
    end

    function a1.mapCellData(a1_2) -- Line: 162; upvalues: Cryo (upval), bind (upval), a1 (val)
        local key = if a1_2.key == nil then a1_2.text else a1_2.key
        local v1 = Cryo.Dictionary.join(
            a1_2,
            {key = Cryo.None}
        )
        v1.onActivated = bind(a1.onSelect, key)
        v1.selected = a1.state.selectedKey == key

        return v1
    end

    function a1.onResize(a1_2) -- Line: 172; upvalues: a1 (val)
        a1:setState({absoluteSize = a1_2.AbsoluteSize})
    end
end

function u60.getDerivedStateFromProps(a1, a2) -- Line: 179; upvalues: Roact (val)
    local key
    local v1 = false
    local v2 = nil
    local v3 = nil

    for i, j in a1.cellDatas, v2, v3 do
        key = if j.key == nil then j.text else j.key

        if key == v4.selectedKey then
            v1 = true
            break
        end
    end

    if not v1 then
        return {selectedKey = Roact.None}
    end

    return nil
end

function u60.render(a1)
    -- Line: 197
    -- upvalues: Cryo (val), ControlState (val), Roact (val), DropdownMenuCell (val), Images (val)
    -- upvalues: DropdownMenuList (val)
    local v1, v2
    local v3 = Cryo.List.map(a1.props.cellDatas, a1.mapCellData)
    local selectionOrder = a1.props.selectionOrder
    local v4 = Cryo.List.findWhere(
        v3,
        function(a1) -- Line: 203
            return a1.selected
        end
    )
    local text = if v4 == nil then a1.props.placeholder else v3[v4].text
    local v5 = 640 < a1.state.absoluteSize.X

    if not a1.props.enableTokenOverride then
        local v6 = "SecondaryDefault"
        local v7 = "SecondaryOnHover"

        if a1.state.menuOpen then
            v7 = v6
        end

        if a1.props.errorState then
            v6 = "Alert"
            v7 = "Alert"
        end

        v1 = {[ControlState.Default] = v6, [ControlState.Hover] = v7}
        v2 = {[ControlState.Default] = "TextEmphasis"}
    else
        local buttonDefault = a1.props.menuStateColors.buttonDefault
        local contentDefault = a1.props.menuStateColors.contentDefault

        if a1.props.errorState then
            buttonDefault = a1.props.menuStateColors.alert
        end

        v1 = {[ControlState.Default] = buttonDefault}
        v2 = {[ControlState.Default] = contentDefault}
    end

    if a1.props.isForcedClosed and a1.state.menuOpen then
        a1:setState({menuOpen = false})
    end

    local createElement = Roact.createElement
    local v8 = {
        Size = UDim2.new(UDim.new(1, 0), a1.props.height),
        BackgroundTransparency = 1,
    }
    v8[Roact.Change.AbsoluteSize] = a1.onResize
    v8[Roact.Ref] = a1.props[Roact.Ref]
    local v9 = {}
    local createElement_2 = Roact.createElement
    local v10 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v11 = {}
    local createElement_3 = Roact.createElement
    local v12 = {
        isLoading = false,
        userInteractionEnabled = true,
        Size = UDim2.fromScale(1, 1),
        buttonImage = Images["component_assets/circle_17_stroke_1"],
        buttonStateColorMap = v1,
        contentStateColorMap = v2,
    }
    local v13 = a1.state.menuOpen and Images["truncate_arrows/actions_truncationCollapse"]
        or Images["truncate_arrows/actions_truncationExpand"]
    v12.icon = v13
    v12.text = text
    v12.isDisabled = a1.props.isDisabled
    v12.isActivated = a1.state.menuOpen
    v12.hasContent = v4 ~= nil

    function v12.onActivated() -- Line: 276; upvalues: a1 (val)
        if a1.state.menuOpen then
            a1.closeMenu()
            return
        end

        a1.openMenu()
    end

    v12.enableTokenOverride = a1.props.enableTokenOverride
    v12.SelectionOrder = selectionOrder
    v11.SpawnButton = createElement_3(DropdownMenuCell, v12)
    v11.DropdownMenuList = Roact.createElement(
        DropdownMenuList,
        {
            zIndex = 2,
            closeBackgroundVisible = false,
            buttonProps = v3,
            open = a1.state.menuOpen,
            openPositionY = UDim.new(0, 12),
            buttonSize = UDim2.fromScale(1, 1),
            menuListBackground = a1.props.menuListBackground,
            screenSize = a1.props.screenSize,
            showDropShadow = a1.props.showDropShadow,
            fixedListHeight = a1.props.fixedListHeight,
            onDismiss = a1.closeMenu,
            enableTokenOverride = a1.props.enableTokenOverride,
            selectionOrder = if not selectionOrder then nil else selectionOrder + 1,
            menuPositionFixed = a1.props.dropdownMenuListPositionFixed,
        }
    )
    local v14 = v5 and Roact.createElement(
        "UISizeConstraint",
        {MaxSize = Vector2.new(300, (1 / 0))}
    )
        or nil
    v11.UISizeConstraint = v14
    v9.InnerFrame = createElement_2("Frame", v10, v11) or nil

    return createElement("Frame", v8, v9)
end

return Roact.forwardRef(function(a1, a2)
    -- Line: 311
    -- upvalues: useStyle (val), StyleDefaults (val), Cryo (val), Roact (val), u60 (val)
    local v1

    if not a1.enableTokenOverride then
        v1 = a1
    else
        local v2 = StyleDefaults.getDropdownMenuDefaultTokens((useStyle()))
        local v3 = Cryo.Dictionary.join(
            v2.menuStateColors,
            a1.menuStateColors or {}
        )
        local join_2 = Cryo.Dictionary.join
        local v4 = {}
        local height = a1.height or v2.height
        v4.height = height
        v4.menuStateColors = v3
        v1 = join_2(a1, v4)
    end

    return Roact.createElement(
        u60,
        Cryo.Dictionary.join(
            v1,
            {[Roact.Ref] = a2}
        )
    )
end)