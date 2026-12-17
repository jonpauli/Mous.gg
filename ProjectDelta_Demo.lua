--[[
    Project Delta UI v1.1.0
    Backtrack.tech-style menu UI library for Roblox.
    Bundled single-file build — generated from src/ by build.js. Do not hand-edit; edit src/ and run: node build.js

    Usage (executor):
        local UI = loadstring(readfile("ProjectDeltaUI.lua"))()
        local Win = UI.new({ Title = "PROJECT DELTA", Subtitle = "// CONFIG" })
]]
local __modules = {}
local __cache = {}

local function __require(name)
    local cached = __cache[name]
    if cached ~= nil then
        return cached
    end
    local factory = __modules[name]
    if factory == nil then
        error("Project Delta UI: missing module '" .. tostring(name) .. "'", 2)
    end
    local result = factory()
    __cache[name] = result
    return result
end

__modules["Theme"] = function()
return {
    Name = "Project Delta",
    Version = "1.1.0",
    Palette = {
        Outline = Color3.fromRGB(10, 10, 10),
        Inline = Color3.fromRGB(34, 34, 34),
        HighContrast = Color3.fromRGB(13, 13, 13),
        LowContrast = Color3.fromRGB(16, 16, 16),
        SurfaceTop = Color3.fromRGB(41, 41, 55),
        SurfaceBottom = Color3.fromRGB(35, 35, 47),
        Accent = Color3.fromRGB(255, 98, 127),
        AccentHover = Color3.fromRGB(255, 125, 150),
        AccentDeep = Color3.fromRGB(167, 64, 83),
        AccentText = Color3.fromRGB(12, 10, 11),
        Glow = Color3.fromRGB(255, 98, 127),
        Text = Color3.fromRGB(224, 224, 224),
        TextDim = Color3.fromRGB(151, 151, 151),
        TextMuted = Color3.fromRGB(110, 110, 122),
        Control = Color3.fromRGB(34, 34, 34),
        ControlHover = Color3.fromRGB(46, 46, 61),
        Track = Color3.fromRGB(10, 10, 10),
        Border = Color3.fromRGB(10, 10, 10),
        BorderLight = Color3.fromRGB(58, 58, 74),
        Shadow = Color3.fromRGB(0, 0, 0),
        White = Color3.fromRGB(255, 255, 255),
        Success = Color3.fromRGB(122, 255, 117),
        Info = Color3.fromRGB(154, 135, 254),
        Warning = Color3.fromRGB(247, 215, 98),
        Danger = Color3.fromRGB(255, 117, 129),
        DangerDim = Color3.fromRGB(110, 42, 50),
    },
    Fonts = {
        Title = Enum.Font.SourceSansBold,
        Header = Enum.Font.SourceSansSemibold,
        Label = Enum.Font.SourceSans,
        Body = Enum.Font.SourceSans,
        Mono = Enum.Font.Code,
    },
    Sizes = {
        WindowWidth = 604,
        WindowHeight = 631,
        GlowSize = 10,
        TitleBarHeight = 24,
        TabBarHeight = 24,
        StatusBarHeight = 20,
        SectionHeaderHeight = 20,
        SectionPadding = 8,
        RowHeight = 22,
        SliderHeight = 38,
        LabelHeight = 20,
        ControlHeight = 18,
        CornerRadius = 0,
    },
}
end

__modules["Core"] = function()
local Theme = __require("Theme")

local Core = {}

local activePopupCloser = nil

local function isScreenGui(instance)
    if instance == nil then
        return false
    end
    local ok, result = pcall(function()
        return instance:IsA("ScreenGui")
    end)
    if ok and result then
        return true
    end
    return instance.ClassName == "ScreenGui"
end

local function findScreenGui(anchor)
    local current = anchor
    while current ~= nil do
        if isScreenGui(current) then
            return current
        end
        current = current.Parent
    end
    return nil
end

local function clamp(value, minimum, maximum)
    if value < minimum then
        return minimum
    end
    if value > maximum then
        return maximum
    end
    return value
end

local function toChannel(value)
    local channel = math.floor(value * 255 + 0.5)
    if channel < 0 then
        channel = 0
    elseif channel > 255 then
        channel = 255
    end
    return channel
end

function Core.Create(className, properties, children)
    local instance = Instance.new(className)
    local parent = nil

    if type(properties) == "table" then
        for key, value in pairs(properties) do
            if key == "Parent" then
                parent = value
            elseif value ~= nil then
                instance[key] = value
            end
        end
    end

    if parent ~= nil then
        instance.Parent = parent
    end

    if type(children) == "table" then
        for _, child in ipairs(children) do
            if child ~= nil then
                child.Parent = instance
            end
        end
    end

    return instance
end

function Core.Round(instance, radius)
    if radius == nil then
        radius = Theme.Sizes.CornerRadius
    end

    local corner = instance:FindFirstChild("UICorner")
    if corner == nil then
        corner = Instance.new("UICorner")
        corner.Name = "UICorner"
        corner.Parent = instance
    end

    corner.CornerRadius = UDim.new(0, radius)
    return corner
end

function Core.Stroke(instance, color, thickness, transparency)
    if color == nil then
        color = Theme.Palette.Outline
    end
    if thickness == nil then
        thickness = 1
    end
    if transparency == nil then
        transparency = 0
    end

    local stroke = instance:FindFirstChild("UIStroke")
    if stroke == nil then
        stroke = Instance.new("UIStroke")
        stroke.Name = "UIStroke"
        stroke.Parent = instance
    end

    stroke.Color = color
    stroke.Thickness = thickness
    stroke.Transparency = transparency
    return stroke
end

function Core.TextStroke(label, color, thickness)
    if label == nil or typeof(label) ~= "Instance" then
        return nil
    end
    if color == nil then
        color = Theme.Palette.Shadow
    end
    if thickness == nil then
        thickness = 1
    end

    local stroke = label:FindFirstChild("TextStroke")
    if stroke == nil then
        stroke = Instance.new("UIStroke")
        stroke.Name = "TextStroke"
        stroke.Parent = label
    end

    stroke.Color = color
    stroke.Thickness = thickness
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    stroke.LineJoinMode = Enum.LineJoinMode.Miter
    return stroke
end

function Core.Sheen(instance, rotation)
    if instance == nil or typeof(instance) ~= "Instance" then
        return nil
    end
    if rotation == nil then
        rotation = 90
    end

    local gradient = instance:FindFirstChild("Sheen")
    if gradient == nil then
        gradient = Instance.new("UIGradient")
        gradient.Name = "Sheen"
        gradient.Parent = instance
    end

    gradient.Rotation = rotation
    gradient.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(167, 167, 167))
    return gradient
end

function Core.Gradient(instance, topColor, bottomColor, rotation)
    if instance == nil or typeof(instance) ~= "Instance" then
        return nil
    end
    if rotation == nil then
        rotation = 90
    end

    local gradient = instance:FindFirstChild("UIGradient")
    if gradient == nil then
        gradient = Instance.new("UIGradient")
        gradient.Name = "UIGradient"
        gradient.Parent = instance
    end

    gradient.Rotation = rotation
    gradient.Color = ColorSequence.new(topColor, bottomColor)
    return gradient
end

function Core.Padding(instance, sides)
    local padding = instance:FindFirstChild("UIPadding")
    if padding == nil then
        padding = Instance.new("UIPadding")
        padding.Name = "UIPadding"
        padding.Parent = instance
    end

    local top = 0
    local bottom = 0
    local left = 0
    local right = 0

    if type(sides) == "table" then
        local all = sides.All
        if all ~= nil then
            top = all
            bottom = all
            left = all
            right = all
        end
        if sides.Top ~= nil then
            top = sides.Top
        end
        if sides.Bottom ~= nil then
            bottom = sides.Bottom
        end
        if sides.Left ~= nil then
            left = sides.Left
        end
        if sides.Right ~= nil then
            right = sides.Right
        end
    end

    padding.PaddingTop = UDim.new(0, top)
    padding.PaddingBottom = UDim.new(0, bottom)
    padding.PaddingLeft = UDim.new(0, left)
    padding.PaddingRight = UDim.new(0, right)
    return padding
end

function Core.Tween(instance, duration, goals, callback)
    local tweenService = game:GetService("TweenService")
    local info = TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local tween = tweenService:Create(instance, info, goals)

    if callback ~= nil then
        tween.Completed:Once(function()
            callback()
        end)
    end

    tween:Play()
    return tween
end

function Core.Drag(frame, dragArea, options)
    options = options or {}

    local enabled = options.Enabled
    if enabled == nil then
        enabled = true
    end

    local shouldClamp = options.Clamp
    if shouldClamp == nil then
        shouldClamp = true
    end

    dragArea = dragArea or frame

    local startAbs = Vector2.new(0, 0)
    local startInput = Vector2.new(0, 0)
    local activeInput = nil
    local dragKind = nil
    local destroyed = false
    local connections = {}

    local function onInputBegan(input)
        if destroyed or not enabled or activeInput ~= nil or input == nil then
            return
        end

        local inputType = input.UserInputType
        if inputType ~= Enum.UserInputType.MouseButton1 and inputType ~= Enum.UserInputType.Touch then
            return
        end

        startAbs = frame.AbsolutePosition
        startInput = input.Position
        activeInput = input
        dragKind = inputType
    end

    local function onInputChanged(input)
        if destroyed or not enabled or activeInput == nil or input == nil then
            return
        end

        -- Roblox delivers MouseMovement as a different InputObject than the MouseButton1
        -- that started the drag, so match by drag kind rather than object identity.
        local inputType = input.UserInputType
        local isMove = false
        if dragKind == Enum.UserInputType.MouseButton1 then
            isMove = (inputType == Enum.UserInputType.MouseMovement)
        elseif dragKind == Enum.UserInputType.Touch then
            isMove = (inputType == Enum.UserInputType.Touch and input == activeInput)
        end
        if not isMove then
            return
        end

        local position = input.Position
        local nx = startAbs.X + (position.X - startInput.X)
        local ny = startAbs.Y + (position.Y - startInput.Y)

        if shouldClamp then
            local camera = workspace.CurrentCamera
            local viewport = Vector2.new(1920, 1080)
            if camera ~= nil and camera.ViewportSize ~= nil then
                viewport = camera.ViewportSize
            end

            local absoluteSize = frame.AbsoluteSize
            local maxX = viewport.X - absoluteSize.X
            if maxX < 0 then
                maxX = 0
            end
            local maxY = viewport.Y - absoluteSize.Y
            if maxY < 0 then
                maxY = 0
            end

            nx = clamp(nx, 0, maxX)
            ny = clamp(ny, 0, maxY)
        end

        frame.Position = UDim2.fromOffset(nx, ny)
    end

    local function onInputEnded(input)
        if destroyed or activeInput == nil or input == nil then
            return
        end

        if input == activeInput
            or (dragKind == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1)
            or (dragKind == Enum.UserInputType.Touch and input.UserInputType == Enum.UserInputType.Touch)
        then
            activeInput = nil
            dragKind = nil
        end
    end

    local userInputService = game:GetService("UserInputService")
    table.insert(connections, dragArea.InputBegan:Connect(onInputBegan))
    table.insert(connections, userInputService.InputChanged:Connect(onInputChanged))
    table.insert(connections, userInputService.InputEnded:Connect(onInputEnded))

    local controller = {}

    function controller.Enable()
        enabled = true
    end

    function controller.Disable()
        enabled = false
        activeInput = nil
        dragKind = nil
    end

    function controller.Destroy()
        if destroyed then
            return
        end
        destroyed = true
        enabled = false
        activeInput = nil
        dragKind = nil

        for index = 1, #connections do
            local connection = connections[index]
            if connection ~= nil and connection.Disconnect ~= nil then
                connection:Disconnect()
            end
        end
        connections = {}
    end

    return controller
end

function Core.HexToColor(hex)
    if type(hex) ~= "string" then
        return nil
    end

    local trimmed = string.match(hex, "^%s*(.-)%s*$")
    if trimmed == nil then
        return nil
    end

    local r, g, b = string.match(trimmed, "^#?(%x%x)(%x%x)(%x%x)$")
    if r == nil or g == nil or b == nil then
        return nil
    end

    return Color3.fromRGB(tonumber(r, 16), tonumber(g, 16), tonumber(b, 16))
end

function Core.ColorToHex(color)
    local r = toChannel(color.R)
    local g = toChannel(color.G)
    local b = toChannel(color.B)
    return string.format("#%02X%02X%02X", r, g, b)
end

function Core.GetPopupLayer(anchor)
    local screenGui = findScreenGui(anchor)
    if screenGui == nil then
        return nil
    end

    local layer = screenGui:FindFirstChild("PDPopupLayer")
    if layer ~= nil then
        return layer
    end

    layer = Core.Create("Frame", {
        Name = "PDPopupLayer",
        Parent = screenGui,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromOffset(0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = false,
        ZIndex = 5000,
    })
    return layer
end

function Core.RegisterPopup(closeFn)
    Core.ClosePopups()
    activePopupCloser = closeFn
end

function Core.ClosePopups()
    local closer = activePopupCloser
    activePopupCloser = nil
    if closer ~= nil then
        pcall(closer)
    end
end

return Core
end

__modules["Controls"] = function()
local Theme = __require("Theme")
local Core = __require("Core")

local Palette = Theme.Palette
local Fonts = Theme.Fonts
local Sizes = Theme.Sizes

local UserInputService = game:GetService("UserInputService")

local Controls = {}

local ButtonStyles = {
    Secondary = {
        FaceBackground = Palette.White,
        GradientTop = Palette.SurfaceTop,
        GradientBottom = Palette.SurfaceBottom,
        LabelColor = Palette.Text,
        HoverLabelColor = Palette.Accent,
    },
    Primary = {
        FaceBackground = Palette.Accent,
        HoverFaceBackground = Palette.AccentHover,
        LabelColor = Palette.AccentText,
    },
    Danger = {
        FaceBackground = Palette.White,
        GradientTop = Palette.HighContrast,
        GradientBottom = Palette.LowContrast,
        LabelColor = Palette.Danger,
        HoverLabelColor = Palette.Text,
        StrokeColor = Palette.Danger,
    },
}

local function resolveOptions(options)
    if type(options) == "table" then
        return options
    end
    return {}
end

local function resolveButtonStyle(style)
    if type(style) == "string" and ButtonStyles[style] ~= nil then
        return style, ButtonStyles[style]
    end
    return "Secondary", ButtonStyles.Secondary
end

local function mapAlign(align)
    if align == "Center" then
        return Enum.TextXAlignment.Center
    elseif align == "Right" then
        return Enum.TextXAlignment.Right
    end
    return Enum.TextXAlignment.Left
end

local function destroyChild(parent, childName)
    local existing = parent:FindFirstChild(childName)
    if existing ~= nil then
        existing:Destroy()
    end
end

local function createRow(parent, name, height)
    return Core.Create("Frame", {
        Name = name,
        Parent = parent,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, height),
    })
end

local function createRowLabel(row, text, widthOffset)
    local label = Core.Create("TextLabel", {
        Name = "Label",
        Parent = row,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, widthOffset, 1, 0),
        Position = UDim2.fromOffset(0, 0),
        Text = text,
        Font = Fonts.Label,
        TextSize = 12,
        TextColor3 = Palette.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    Core.TextStroke(label, Palette.Shadow, 1)
    return label
end

function Controls.Label(parent, options)
    options = resolveOptions(options)

    local text = options.Text
    if text == nil then
        text = ""
    end
    text = tostring(text)

    local height = tonumber(options.Height) or Sizes.LabelHeight
    local color = options.Color or Palette.TextDim

    local label = Core.Create("TextLabel", {
        Name = options.Name or "Label",
        Parent = parent,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, height),
        Text = text,
        TextWrapped = true,
        Font = Fonts.Body,
        TextSize = 12,
        TextColor3 = color,
        TextXAlignment = mapAlign(options.Align),
        TextYAlignment = Enum.TextYAlignment.Center,
    })
    Core.TextStroke(label, Palette.Shadow, 1)

    local destroyed = false

    local handle = {
        Row = label,
        Flag = options.Flag,
    }

    function handle:SetText(value)
        if destroyed then
            return
        end
        label.Text = tostring(value or "")
    end

    function handle:Destroy()
        if destroyed then
            return
        end
        destroyed = true
        label:Destroy()
    end

    return handle
end

function Controls.Button(parent, options)
    options = resolveOptions(options)

    local text = options.Text
    if text == nil then
        text = "Button"
    end
    text = tostring(text)

    local height = tonumber(options.Height) or Sizes.RowHeight
    local styleName, styleDef = resolveButtonStyle(options.Style)
    local callback = options.Callback

    local button = Core.Create("TextButton", {
        Name = options.Name or "Button",
        Parent = parent,
        Size = UDim2.new(1, 0, 0, height),
        BackgroundColor3 = Palette.Outline,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
    })

    local face = Core.Create("Frame", {
        Name = "Face",
        Parent = button,
        Position = UDim2.new(0, 1, 0, 1),
        Size = UDim2.new(1, -2, 1, -2),
        BackgroundColor3 = styleDef.FaceBackground,
        BorderSizePixel = 0,
    })

    local label = Core.Create("TextLabel", {
        Name = "Label",
        Parent = face,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = Fonts.Header,
        TextSize = 12,
        Text = text,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextColor3 = styleDef.LabelColor,
    })
    Core.TextStroke(label, Palette.Shadow, 1)

    local hovered = false
    local destroyed = false
    local connections = {}

    local function applyStyle()
        local current = ButtonStyles[styleName] or ButtonStyles.Secondary
        local faceBackground = current.FaceBackground
        local labelColor = current.LabelColor

        if styleName == "Primary" then
            destroyChild(face, "UIGradient")
            Core.Sheen(face, 0)
            if hovered then
                faceBackground = current.HoverFaceBackground or faceBackground
            end
        else
            destroyChild(face, "Sheen")
            Core.Gradient(face, current.GradientTop, current.GradientBottom, 90)
            if hovered then
                labelColor = current.HoverLabelColor or labelColor
            end
        end

        if current.StrokeColor ~= nil then
            Core.Stroke(face, current.StrokeColor, 1, hovered and 0 or 1)
        else
            destroyChild(face, "UIStroke")
        end

        face.BackgroundColor3 = faceBackground
        label.TextColor3 = labelColor
    end

    applyStyle()

    connections[#connections + 1] = button.MouseEnter:Connect(function()
        if destroyed then
            return
        end
        hovered = true
        applyStyle()
    end)

    connections[#connections + 1] = button.MouseLeave:Connect(function()
        if destroyed then
            return
        end
        hovered = false
        applyStyle()
    end)

    connections[#connections + 1] = button.Activated:Connect(function()
        if destroyed then
            return
        end
        if callback ~= nil then
            callback()
        end
    end)

    local handle = {
        Row = button,
        Button = button,
        Label = label,
        Flag = options.Flag,
    }

    function handle:SetText(value)
        if destroyed then
            return
        end
        label.Text = tostring(value or "")
    end

    function handle:SetStyle(value)
        if destroyed then
            return
        end
        styleName = resolveButtonStyle(value)
        applyStyle()
    end

    function handle:Destroy()
        if destroyed then
            return
        end
        destroyed = true
        for index = 1, #connections do
            connections[index]:Disconnect()
        end
        connections = {}
        button:Destroy()
    end

    return handle
end

function Controls.Checkbox(parent, options)
    options = resolveOptions(options)

    local name = options.Name
    if name == nil then
        name = "Toggle"
    end
    name = tostring(name)

    local value = options.Default and true or false
    local callback = options.Callback

    local row = createRow(parent, name, Sizes.RowHeight)
    createRowLabel(row, name, -24)

    local box = Core.Create("TextButton", {
        Name = "Box",
        Parent = row,
        Size = UDim2.new(0, 14, 0, 14),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        BackgroundColor3 = Palette.Outline,
        AutoButtonColor = false,
        BorderSizePixel = 0,
        Text = "",
    })

    local face = Core.Create("Frame", {
        Name = "Face",
        Parent = box,
        Position = UDim2.new(0, 1, 0, 1),
        Size = UDim2.new(1, -2, 1, -2),
        BackgroundColor3 = value and Palette.Accent or Palette.Inline,
        BorderSizePixel = 0,
    })

    local check = Core.Create("TextLabel", {
        Name = "Check",
        Parent = face,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        Text = "✓",
        Font = Fonts.Header,
        TextSize = 10,
        TextColor3 = Palette.AccentText,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        Visible = value,
    })

    local hovered = false
    local destroyed = false
    local backgroundTween = nil
    local connections = {}

    local handle = {
        Row = row,
        Value = value,
        Flag = options.Flag,
    }

    local function updateVisuals()
        check.Visible = value

        local target = Palette.Inline
        if value then
            target = Palette.Accent
        elseif hovered then
            target = Palette.ControlHover
        end

        if backgroundTween ~= nil then
            backgroundTween:Cancel()
            backgroundTween = nil
        end
        backgroundTween = Core.Tween(face, 0.12, { BackgroundColor3 = target })
    end

    local function setState(newValue)
        value = newValue and true or false
        handle.Value = value
        updateVisuals()
    end

    connections[#connections + 1] = box.MouseEnter:Connect(function()
        if destroyed then
            return
        end
        hovered = true
        if not value then
            if backgroundTween ~= nil then
                backgroundTween:Cancel()
                backgroundTween = nil
            end
            face.BackgroundColor3 = Palette.ControlHover
        end
    end)

    connections[#connections + 1] = box.MouseLeave:Connect(function()
        if destroyed then
            return
        end
        hovered = false
        if not value then
            if backgroundTween ~= nil then
                backgroundTween:Cancel()
                backgroundTween = nil
            end
            face.BackgroundColor3 = Palette.Inline
        end
    end)

    connections[#connections + 1] = box.Activated:Connect(function()
        if destroyed then
            return
        end
        setState(not value)
        if callback ~= nil then
            callback(value)
        end
    end)

    function handle:Set(newValue, silent)
        if destroyed then
            return
        end
        setState(newValue)
        if not silent and callback ~= nil then
            callback(value)
        end
    end

    function handle:Get()
        return value
    end

    function handle:SetCallback(fn)
        callback = fn
    end

    function handle:Destroy()
        if destroyed then
            return
        end
        destroyed = true
        if backgroundTween ~= nil then
            backgroundTween:Cancel()
            backgroundTween = nil
        end
        for index = 1, #connections do
            connections[index]:Disconnect()
        end
        connections = {}
        row:Destroy()
    end

    return handle
end

function Controls.Slider(parent, options)
    options = resolveOptions(options)

    local name = options.Name
    if name == nil then
        name = "Slider"
    end
    name = tostring(name)

    local minValue = tonumber(options.Min)
    if minValue == nil or minValue ~= minValue then
        minValue = 0
    end

    local maxValue = tonumber(options.Max)
    if maxValue == nil or maxValue ~= maxValue then
        maxValue = 100
    end

    local step = tonumber(options.Step)
    if step == nil or step ~= step then
        step = 1
    end

    if maxValue <= minValue then
        maxValue = minValue + 1
    end

    if step <= 0 then
        step = 1
    end

    local suffix = options.Suffix
    if suffix == nil then
        suffix = ""
    end
    suffix = tostring(suffix)

    local format = options.Format
    local callback = options.Callback

    local row = createRow(parent, name, Sizes.SliderHeight)

    local label = Core.Create("TextLabel", {
        Name = "Label",
        Parent = row,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, -90, 0, 14),
        Position = UDim2.fromOffset(0, 0),
        Text = name,
        Font = Fonts.Label,
        TextSize = 12,
        TextColor3 = Palette.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    Core.TextStroke(label, Palette.Shadow, 1)

    local readout = Core.Create("TextLabel", {
        Name = "Value",
        Parent = row,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0, 90, 0, 14),
        Text = "",
        Font = Fonts.Header,
        TextSize = 12,
        TextColor3 = Palette.Accent,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    Core.TextStroke(readout, Palette.Shadow, 1)

    local track = Core.Create("Frame", {
        Name = "Track",
        Parent = row,
        BackgroundColor3 = Palette.Outline,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 8),
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.new(0, 0, 1, -10),
        ClipsDescendants = false,
    })

    local inner = Core.Create("Frame", {
        Name = "Inner",
        Parent = track,
        Position = UDim2.new(0, 1, 0, 1),
        Size = UDim2.new(1, -2, 1, -2),
        BackgroundColor3 = Palette.Inline,
        BorderSizePixel = 0,
    })

    local fill = Core.Create("Frame", {
        Name = "Fill",
        Parent = inner,
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = Palette.Accent,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 0, 1, 0),
    })
    Core.Sheen(fill, 0)

    local knob = Core.Create("Frame", {
        Name = "Knob",
        Parent = inner,
        BackgroundColor3 = Palette.Text,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 6, 0, 10),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        ZIndex = 2,
    })

    local hit = Core.Create("TextButton", {
        Name = "Hit",
        Parent = row,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 24),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Text = "",
        AutoButtonColor = false,
        ZIndex = 3,
    })

    local function quantize(input)
        local numeric = tonumber(input)
        if numeric == nil or numeric ~= numeric then
            return nil
        end
        if numeric < minValue then
            numeric = minValue
        elseif numeric > maxValue then
            numeric = maxValue
        end
        local steps = math.floor((numeric - minValue) / step + 0.5)
        local result = minValue + steps * step
        if result < minValue then
            result = minValue
        elseif result > maxValue then
            result = maxValue
        end
        return result
    end

    local initial = options.Default
    if initial == nil then
        initial = minValue
    end
    local value = quantize(initial)
    if value == nil then
        value = minValue
    end

    local destroyed = false
    local dragging = false
    local activeInput = nil
    local connections = {}

    local handle = {
        Row = row,
        Value = value,
        Flag = options.Flag,
    }

    local function formatValue(input)
        if type(format) == "function" then
            return tostring(format(input))
        end
        if step >= 1 and step % 1 == 0 then
            return string.format("%d", math.floor(input + 0.5))
        end
        local decimals = math.ceil(-math.log(step) / math.log(10))
        if decimals < 0 then
            decimals = 0
        elseif decimals > 4 then
            decimals = 4
        end
        return string.format("%." .. decimals .. "f", input)
    end

    local function updateVisuals()
        local fraction = 0
        if maxValue > minValue then
            fraction = (value - minValue) / (maxValue - minValue)
        end
        if fraction < 0 then
            fraction = 0
        elseif fraction > 1 then
            fraction = 1
        end
        fill.Size = UDim2.new(fraction, 0, 1, 0)
        knob.Position = UDim2.new(fraction, 0, 0.5, 0)
        readout.Text = formatValue(value) .. suffix
    end

    local function setValue(newValue, silent, onlyIfChanged)
        if destroyed then
            return
        end
        local quantized = quantize(newValue)
        if quantized == nil then
            return
        end
        local changed = quantized ~= value
        value = quantized
        handle.Value = value
        updateVisuals()
        if not silent and callback and (changed or not onlyIfChanged) then
            callback(value)
        end
    end

    local function applyFromScreenX(screenX)
        local trackX = track.AbsolutePosition.X
        local trackWidth = track.AbsoluteSize.X
        if trackWidth <= 0 then
            trackWidth = 1
        end
        local fraction = (screenX - trackX) / trackWidth
        if fraction < 0 then
            fraction = 0
        elseif fraction > 1 then
            fraction = 1
        end
        setValue(minValue + (maxValue - minValue) * fraction, false, true)
    end

    connections[#connections + 1] = hit.InputBegan:Connect(function(input)
        if destroyed then
            return
        end
        local inputType = input.UserInputType
        if inputType == Enum.UserInputType.MouseButton1 or inputType == Enum.UserInputType.Touch then
            dragging = true
            activeInput = input
            applyFromScreenX(input.Position.X)
        end
    end)

    connections[#connections + 1] = UserInputService.InputChanged:Connect(function(input)
        if destroyed or not dragging or activeInput == nil then
            return
        end
        local inputType = input.UserInputType
        if input == activeInput then
            if inputType == Enum.UserInputType.MouseMovement or inputType == Enum.UserInputType.Touch then
                applyFromScreenX(input.Position.X)
            end
        elseif activeInput.UserInputType == Enum.UserInputType.MouseButton1 and inputType == Enum.UserInputType.MouseMovement then
            applyFromScreenX(input.Position.X)
        end
    end)

    connections[#connections + 1] = UserInputService.InputEnded:Connect(function(input)
        if destroyed or activeInput == nil then
            return
        end
        local activeType = activeInput.UserInputType
        if input == activeInput
            or (activeType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1)
            or (activeType == Enum.UserInputType.Touch and input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            activeInput = nil
        end
    end)

    function handle:Set(newValue, silent)
        setValue(newValue, silent, false)
    end

    function handle:Get()
        return value
    end

    function handle:SetCallback(fn)
        callback = fn
    end

    function handle:SetSuffix(newSuffix)
        suffix = tostring(newSuffix or "")
        if not destroyed then
            updateVisuals()
        end
    end

    function handle:Destroy()
        if destroyed then
            return
        end
        destroyed = true
        dragging = false
        activeInput = nil
        for index = 1, #connections do
            connections[index]:Disconnect()
        end
        connections = {}
        row:Destroy()
    end

    updateVisuals()

    return handle
end

function Controls.Textbox(parent, options)
    options = resolveOptions(options)

    local name = options.Name
    if name == nil then
        name = "Textbox"
    end
    name = tostring(name)

    local width = tonumber(options.Width) or 170

    local placeholder = options.Placeholder
    if placeholder == nil then
        placeholder = "Enter text..."
    end
    placeholder = tostring(placeholder)

    local value = options.Default
    if value == nil then
        value = ""
    end
    value = tostring(value)

    local callback = options.Callback

    local row = createRow(parent, name, Sizes.RowHeight)
    createRowLabel(row, name, -(width + 8))

    local box = Core.Create("TextBox", {
        Name = "Input",
        Parent = row,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0, width, 0, 18),
        BackgroundColor3 = Palette.Inline,
        BorderSizePixel = 0,
        Font = Fonts.Label,
        TextSize = 12,
        TextColor3 = Palette.Text,
        PlaceholderColor3 = Palette.TextMuted,
        PlaceholderText = placeholder,
        Text = value,
        ClearTextOnFocus = false,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    Core.Padding(box, { Left = 5, Right = 5 })
    local stroke = Core.Stroke(box, Palette.Outline, 1)

    local destroyed = false
    local connections = {}

    local handle = {
        Row = row,
        Value = value,
        Flag = options.Flag,
    }

    local function commit()
        value = box.Text
        handle.Value = value
    end

    connections[#connections + 1] = box.Focused:Connect(function()
        if destroyed then
            return
        end
        stroke.Color = Palette.Accent
    end)

    connections[#connections + 1] = box.FocusLost:Connect(function()
        if destroyed then
            return
        end
        stroke.Color = Palette.Outline
        commit()
        if callback ~= nil then
            callback(value)
        end
    end)

    function handle:Set(text, silent)
        if destroyed then
            return
        end
        box.Text = tostring(text or "")
        commit()
        if not silent and callback ~= nil then
            callback(value)
        end
    end

    function handle:Get()
        return value
    end

    function handle:SetCallback(fn)
        callback = fn
    end

    function handle:Destroy()
        if destroyed then
            return
        end
        destroyed = true
        for index = 1, #connections do
            connections[index]:Disconnect()
        end
        connections = {}
        row:Destroy()
    end

    return handle
end

return Controls
end

__modules["Widgets"] = function()
-- Project Delta UI / src/Widgets.lua
-- Dropdown, Keybind and ColorPicker widgets.

local Theme = __require("Theme")
local Core = __require("Core")

local UserInputService = game:GetService("UserInputService")

local Palette = Theme.Palette
local Fonts = Theme.Fonts

local Widgets = {}

-- Module-local cancel hook: only one keybind may listen for a key at a time.
local activeKeybindCancel = nil

local function getViewport()
    local camera = workspace.CurrentCamera
    if camera then
        return camera.ViewportSize
    end
    return Vector2.new(1920, 1080)
end

local function createRow(parent, name)
    return Core.Create("Frame", {
        Name = name,
        Parent = parent,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 22),
    })
end

local function createRowLabel(row, text, rightWidth)
    local label = Core.Create("TextLabel", {
        Name = "Label",
        Parent = row,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(1, -rightWidth, 1, 0),
        Font = Fonts.Label,
        Text = text,
        TextSize = 12,
        TextColor3 = Palette.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    Core.TextStroke(label)
    return label
end

local function createCatcher(layer)
    return Core.Create("TextButton", {
        Name = "PDOutsideClick",
        Parent = layer,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.fromScale(1, 1),
        AutoButtonColor = false,
        Text = "",
        ZIndex = 5001,
    })
end

function Widgets.Dropdown(parent, options)
    local opts = options or {}
    local width = opts.Width or 150
    local callback = opts.Callback

    local optionList = {}
    if type(opts.Options) == "table" then
        local source = opts.Options
        local count = #source
        for i = 1, count do
            local entry = source[i]
            if entry ~= nil then
                optionList[#optionList + 1] = tostring(entry)
            end
        end
    end

    local row = createRow(parent, opts.Name or "Dropdown")
    createRowLabel(row, opts.Name or "Dropdown", width + 10)

    local box = Core.Create("TextButton", {
        Name = "Box",
        Parent = row,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0, width, 0, 18),
        BackgroundColor3 = Palette.Outline,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
    })

    local boxFace = Core.Create("Frame", {
        Name = "Face",
        Parent = box,
        Position = UDim2.fromOffset(1, 1),
        Size = UDim2.new(1, -2, 1, -2),
        BackgroundColor3 = Palette.White,
        BorderSizePixel = 0,
    })
    local boxGradient = Core.Gradient(boxFace, Palette.SurfaceTop, Palette.SurfaceBottom, 90)

    local selectedLabel = Core.Create("TextLabel", {
        Name = "Selected",
        Parent = box,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(6, 0),
        Size = UDim2.new(1, -20, 1, 0),
        Font = Fonts.Label,
        Text = "",
        TextSize = 12,
        TextColor3 = Palette.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 2,
    })
    Core.TextStroke(selectedLabel)

    local chevron = Core.Create("TextLabel", {
        Name = "Chevron",
        Parent = box,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -5, 0.5, 0),
        Size = UDim2.fromOffset(10, 14),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = Fonts.Body,
        Text = "▾",
        TextSize = 10,
        TextColor3 = Palette.TextMuted,
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 2,
    })
    Core.TextStroke(chevron)

    local handle = {}
    handle.Row = row
    handle.Flag = opts.Flag

    local value = nil
    local open = false
    local destroyed = false
    local catcher = nil
    local panel = nil

    local function findOption(candidate)
        if candidate == nil then
            return nil
        end
        local count = #optionList
        for i = 1, count do
            if optionList[i] == candidate then
                return i
            end
        end
        return nil
    end

    local function paintBox()
        if value ~= nil then
            selectedLabel.Text = value
        else
            selectedLabel.Text = "—"
        end
    end

    if opts.Default ~= nil then
        local index = findOption(opts.Default)
        if index then
            value = optionList[index]
        end
    end
    if value == nil then
        value = optionList[1]
    end
    handle.Value = value
    paintBox()

    local function closePopup()
        if not open then
            return
        end
        open = false
        if catcher then
            catcher:Destroy()
            catcher = nil
        end
        if panel then
            panel:Destroy()
            panel = nil
        end
        if box.Parent then
            selectedLabel.TextColor3 = Palette.Text
            boxGradient.Rotation = 90
        end
    end

    local function buildMenu(layer)
        local menuWidth = width
        if menuWidth < 160 then
            menuWidth = 160
        end
        local visibleRows = #optionList
        if visibleRows > 8 then
            visibleRows = 8
        end
        if visibleRows < 1 then
            visibleRows = 1
        end
        local menuHeight = visibleRows * 20 + 6

        panel = Core.Create("Frame", {
            Name = "PDDropdown",
            Parent = layer,
            BackgroundColor3 = Palette.Outline,
            BorderSizePixel = 0,
            Active = true,
            ClipsDescendants = true,
            Size = UDim2.fromOffset(menuWidth, menuHeight),
            ZIndex = 5002,
        })

        local border = Core.Create("Frame", {
            Name = "Border",
            Parent = panel,
            Position = UDim2.fromOffset(1, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BackgroundColor3 = Palette.Inline,
            BorderSizePixel = 0,
            ZIndex = 5002,
        })

        local face = Core.Create("Frame", {
            Name = "Face",
            Parent = border,
            Position = UDim2.fromOffset(1, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BackgroundColor3 = Palette.White,
            BorderSizePixel = 0,
            ZIndex = 5002,
        })
        Core.Gradient(face, Palette.HighContrast, Palette.LowContrast, 90)

        local scroller = Core.Create("ScrollingFrame", {
            Name = "Items",
            Parent = panel,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(2, 2),
            Size = UDim2.new(1, -4, 1, -4),
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = Palette.Accent,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollingEnabled = true,
            ZIndex = 5002,
        })
        Core.Create("UIListLayout", {
            Name = "Layout",
            Parent = scroller,
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0),
        })

        local count = #optionList
        for i = 1, count do
            local option = optionList[i]
            local isSelected = option == value
            local item = Core.Create("TextButton", {
                Name = "Option" .. tostring(i),
                Parent = scroller,
                BackgroundColor3 = Palette.ControlHover,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 20),
                AutoButtonColor = false,
                Font = Fonts.Label,
                Text = option,
                TextSize = 12,
                TextColor3 = isSelected and Palette.Accent or Palette.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                LayoutOrder = i,
                ZIndex = 5002,
            })
            Core.Padding(item, { Left = 8, Right = 6 })
            Core.TextStroke(item)

            if isSelected then
                Core.Create("Frame", {
                    Name = "Bar",
                    Parent = item,
                    Position = UDim2.fromOffset(0, 0),
                    Size = UDim2.new(0, 2, 1, 0),
                    BackgroundColor3 = Palette.Accent,
                    BorderSizePixel = 0,
                    ZIndex = 5002,
                })
            end

            item.MouseEnter:Connect(function()
                if destroyed then
                    return
                end
                if option ~= value then
                    item.BackgroundTransparency = 0
                    item.TextColor3 = Palette.Text
                end
            end)

            item.MouseLeave:Connect(function()
                if destroyed then
                    return
                end
                if option ~= value then
                    item.BackgroundTransparency = 1
                    item.TextColor3 = Palette.Text
                else
                    item.BackgroundTransparency = 1
                    item.TextColor3 = Palette.Accent
                end
            end)

            item.Activated:Connect(function()
                if destroyed then
                    return
                end
                value = option
                handle.Value = value
                paintBox()
                closePopup()
                if callback then
                    callback(value)
                end
            end)
        end

        local viewport = getViewport()
        local layerPos = layer.AbsolutePosition
        local boxAbs = box.AbsolutePosition
        local boxSize = box.AbsoluteSize
        local x = boxAbs.X - layerPos.X
        local y = boxAbs.Y - layerPos.Y + boxSize.Y + 4
        if y + menuHeight > viewport.Y - 8 - layerPos.Y then
            y = boxAbs.Y - layerPos.Y - menuHeight - 4
        end
        x = math.clamp(x, 4, math.max(4, viewport.X - menuWidth - 4))
        panel.Position = UDim2.fromOffset(x, y)
    end

    local function openPopup()
        if destroyed or open then
            return
        end
        local layer = Core.GetPopupLayer(parent)
        if not layer then
            return
        end
        Core.RegisterPopup(closePopup)
        open = true
        catcher = createCatcher(layer)
        catcher.Activated:Connect(closePopup)
        buildMenu(layer)
        if box.Parent then
            selectedLabel.TextColor3 = Palette.Accent
            boxGradient.Rotation = -90
        end
    end

    box.Activated:Connect(function()
        if destroyed then
            return
        end
        if open then
            closePopup()
        else
            openPopup()
        end
    end)

    box.MouseEnter:Connect(function()
        if not open and not destroyed then
            selectedLabel.TextColor3 = Palette.Accent
        end
    end)

    box.MouseLeave:Connect(function()
        if not open and not destroyed then
            selectedLabel.TextColor3 = Palette.Text
        end
    end)

    function handle:Set(newValue, silent)
        if destroyed then
            return
        end
        local index = findOption(newValue)
        if not index then
            return
        end
        local nextValue = optionList[index]
        local changed = nextValue ~= value
        value = nextValue
        handle.Value = value
        paintBox()
        if changed and not silent and callback then
            callback(value)
        end
    end

    function handle:Get()
        return value
    end

    function handle:SetOptions(list)
        if destroyed then
            return
        end
        if open then
            closePopup()
        end
        local nextList = {}
        if type(list) == "table" then
            local count = #list
            for i = 1, count do
                local entry = list[i]
                if entry ~= nil then
                    nextList[#nextList + 1] = tostring(entry)
                end
            end
        end
        optionList = nextList
        if value == nil or findOption(value) == nil then
            value = optionList[1]
        end
        handle.Value = value
        paintBox()
    end

    function handle:SetCallback(fn)
        callback = fn
    end

    function handle:Destroy()
        if destroyed then
            return
        end
        destroyed = true
        closePopup()
        row:Destroy()
    end

    return handle
end

function Widgets.Keybind(parent, options)
    local opts = options or {}
    local width = opts.Width or 108
    local callback = opts.Callback

    local value = nil
    if typeof(opts.Default) == "EnumItem" then
        value = opts.Default
    end

    local row = createRow(parent, opts.Name or "Keybind")
    createRowLabel(row, opts.Name or "Keybind", width + 34)

    local chip = Core.Create("TextButton", {
        Name = "Chip",
        Parent = row,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -18, 0.5, 0),
        Size = UDim2.new(0, width, 0, 18),
        BackgroundColor3 = Palette.Outline,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
    })

    local chipFace = Core.Create("Frame", {
        Name = "Face",
        Parent = chip,
        Position = UDim2.fromOffset(1, 1),
        Size = UDim2.new(1, -2, 1, -2),
        BackgroundColor3 = Palette.White,
        BorderSizePixel = 0,
    })
    local chipGradient = Core.Gradient(chipFace, Palette.SurfaceTop, Palette.SurfaceBottom, 90)

    local chipLabel = Core.Create("TextLabel", {
        Name = "Label",
        Parent = chipFace,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        Font = Fonts.Header,
        Text = "NONE",
        TextSize = 10,
        TextColor3 = Palette.TextMuted,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    Core.TextStroke(chipLabel)

    local clearButton = Core.Create("TextButton", {
        Name = "Clear",
        Parent = row,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0, 14, 0, 18),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Fonts.Body,
        Text = "×",
        TextSize = 13,
        TextColor3 = Palette.TextMuted,
        ZIndex = 2,
    })

    local handle = {}
    handle.Row = row
    handle.Value = value
    handle.Flag = opts.Flag

    local listening = false
    local connection = nil
    local destroyed = false

    local function paint()
        if destroyed then
            return
        end
        if listening then
            chipLabel.Text = "PRESS A KEY..."
            chipLabel.TextSize = 9
            chipLabel.TextColor3 = Palette.Accent
            chipGradient.Rotation = -90
            clearButton.Visible = false
        else
            chipGradient.Rotation = 90
            if value ~= nil then
                chipLabel.Text = string.upper(value.Name)
                chipLabel.TextSize = 10
                chipLabel.TextColor3 = Palette.Text
            else
                chipLabel.Text = "NONE"
                chipLabel.TextSize = 10
                chipLabel.TextColor3 = Palette.TextMuted
            end
            clearButton.Visible = value ~= nil
        end
    end

    local function stopListening()
        if not listening then
            return
        end
        listening = false
        if connection then
            connection:Disconnect()
            connection = nil
        end
        if activeKeybindCancel == stopListening then
            activeKeybindCancel = nil
        end
        paint()
    end

    local function startListening()
        if destroyed or listening then
            return
        end
        if activeKeybindCancel then
            local cancel = activeKeybindCancel
            activeKeybindCancel = nil
            cancel()
        end
        listening = true
        activeKeybindCancel = stopListening
        connection = UserInputService.InputBegan:Connect(function(input)
            if destroyed or not listening then
                return
            end
            if input.UserInputType ~= Enum.UserInputType.Keyboard then
                return
            end
            if input.KeyCode == Enum.KeyCode.Escape then
                stopListening()
                return
            end
            local keyCode = input.KeyCode
            stopListening()
            value = keyCode
            handle.Value = value
            paint()
            if callback then
                callback(value)
            end
        end)
        paint()
    end

    chip.Activated:Connect(function()
        if destroyed then
            return
        end
        if listening then
            stopListening()
        else
            startListening()
        end
    end)

    chip.MouseEnter:Connect(function()
        if not listening and not destroyed then
            if value ~= nil then
                chipLabel.TextColor3 = Palette.Text
            else
                chipLabel.TextColor3 = Palette.TextDim
            end
        end
    end)

    chip.MouseLeave:Connect(function()
        if not listening and not destroyed then
            if value ~= nil then
                chipLabel.TextColor3 = Palette.Text
            else
                chipLabel.TextColor3 = Palette.TextMuted
            end
        end
    end)

    clearButton.MouseEnter:Connect(function()
        if not destroyed then
            clearButton.TextColor3 = Palette.Danger
        end
    end)

    clearButton.MouseLeave:Connect(function()
        if not destroyed then
            clearButton.TextColor3 = Palette.TextMuted
        end
    end)

    clearButton.Activated:Connect(function()
        if destroyed or listening then
            return
        end
        value = nil
        handle.Value = value
        paint()
        if callback then
            callback(value)
        end
    end)

    function handle:Set(keyCode, silent)
        if destroyed then
            return
        end
        stopListening()
        if keyCode ~= nil and typeof(keyCode) ~= "EnumItem" then
            keyCode = nil
        end
        value = keyCode
        handle.Value = value
        paint()
        if not silent and callback then
            callback(value)
        end
    end

    function handle:Get()
        return value
    end

    function handle:SetCallback(fn)
        callback = fn
    end

    function handle:Destroy()
        if destroyed then
            return
        end
        destroyed = true
        stopListening()
        if connection then
            connection:Disconnect()
            connection = nil
        end
        if activeKeybindCancel == stopListening then
            activeKeybindCancel = nil
        end
        row:Destroy()
    end

    paint()
    return handle
end

function Widgets.ColorPicker(parent, options)
    local opts = options or {}
    local callback = opts.Callback

    local value = opts.Default
    if typeof(value) ~= "Color3" then
        value = Color3.fromRGB(255, 158, 43)
    end
    local h, s, v = value:ToHSV()

    local row = createRow(parent, opts.Name or "Color")
    createRowLabel(row, opts.Name or "Color", 58)

    local swatch = Core.Create("TextButton", {
        Name = "Swatch",
        Parent = row,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0, 40, 0, 16),
        BackgroundColor3 = Palette.Outline,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
    })

    local swatchFace = Core.Create("Frame", {
        Name = "Face",
        Parent = swatch,
        Position = UDim2.fromOffset(1, 1),
        Size = UDim2.new(1, -2, 1, -2),
        BackgroundColor3 = value,
        BorderSizePixel = 0,
    })
    local hoverStroke = Core.Stroke(swatchFace, Palette.Accent, 1)
    hoverStroke.Name = "HoverStroke"
    hoverStroke.Transparency = 1

    local handle = {}
    handle.Row = row
    handle.Value = value
    handle.Flag = opts.Flag

    local open = false
    local destroyed = false
    local catcher = nil
    local panel = nil
    local svBase = nil
    local svIndicator = nil
    local hueBar = nil
    local hueIndicator = nil
    local preview = nil
    local hexBox = nil
    local hexStroke = nil
    local activeInput = nil
    local dragMode = nil

    local function applyVisuals()
        if destroyed then
            return
        end
        swatchFace.BackgroundColor3 = value
        if not open then
            return
        end
        if svBase then
            svBase.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
        end
        if svIndicator then
            svIndicator.Position = UDim2.new(s, 0, 1 - v, 0)
        end
        if hueIndicator then
            hueIndicator.Position = UDim2.new(h, 0, 0.5, 0)
        end
        if preview then
            preview.BackgroundColor3 = value
        end
        if hexBox then
            hexBox.Text = Core.ColorToHex(value)
        end
    end

    local function applySVPoint(position)
        if not svBase then
            return
        end
        local absolute = svBase.AbsolutePosition
        local size = svBase.AbsoluteSize
        s = math.clamp((position.X - absolute.X) / math.max(size.X, 1), 0, 1)
        v = 1 - math.clamp((position.Y - absolute.Y) / math.max(size.Y, 1), 0, 1)
        value = Color3.fromHSV(h, s, v)
        handle.Value = value
        applyVisuals()
        if callback then
            callback(value)
        end
    end

    local function applyHuePoint(position)
        if not hueBar then
            return
        end
        local absolute = hueBar.AbsolutePosition
        local size = hueBar.AbsoluteSize
        h = math.clamp((position.X - absolute.X) / math.max(size.X, 1), 0, 1)
        value = Color3.fromHSV(h, s, v)
        handle.Value = value
        applyVisuals()
        if callback then
            callback(value)
        end
    end

    local function beginDrag(mode, input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        activeInput = input
        dragMode = mode
        if mode == "sv" then
            applySVPoint(input.Position)
        else
            applyHuePoint(input.Position)
        end
    end

    local function closePopup()
        if not open then
            return
        end
        open = false
        activeInput = nil
        dragMode = nil
        if catcher then
            catcher:Destroy()
            catcher = nil
        end
        if panel then
            panel:Destroy()
            panel = nil
        end
        svBase = nil
        svIndicator = nil
        hueBar = nil
        hueIndicator = nil
        preview = nil
        hexBox = nil
        hexStroke = nil
        if swatchFace.Parent then
            hoverStroke.Transparency = 1
        end
    end

    local function buildPopup(layer)
        panel = Core.Create("Frame", {
            Name = "PDColorPicker",
            Parent = layer,
            BackgroundColor3 = Palette.Outline,
            BorderSizePixel = 0,
            Active = true,
            ClipsDescendants = true,
            Size = UDim2.fromOffset(232, 198),
            ZIndex = 5002,
        })

        local border = Core.Create("Frame", {
            Name = "Border",
            Parent = panel,
            Position = UDim2.fromOffset(1, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BackgroundColor3 = Palette.Inline,
            BorderSizePixel = 0,
            ZIndex = 5002,
        })

        local face = Core.Create("Frame", {
            Name = "Face",
            Parent = border,
            Position = UDim2.fromOffset(1, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BackgroundColor3 = Palette.White,
            BorderSizePixel = 0,
            ZIndex = 5002,
        })
        Core.Gradient(face, Palette.HighContrast, Palette.LowContrast, 90)

        svBase = Core.Create("Frame", {
            Name = "SV",
            Parent = face,
            BackgroundColor3 = Color3.fromHSV(h, 1, 1),
            BorderSizePixel = 0,
            Active = true,
            ClipsDescendants = true,
            Position = UDim2.fromOffset(10, 10),
            Size = UDim2.fromOffset(208, 116),
            ZIndex = 5002,
        })

        local saturation = Core.Create("Frame", {
            Name = "Saturation",
            Parent = svBase,
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            ZIndex = 1,
        })
        Core.Create("UIGradient", {
            Name = "SaturationGradient",
            Parent = saturation,
            Rotation = 0,
            Transparency = NumberSequence.new(0, 1),
        })

        local shade = Core.Create("Frame", {
            Name = "Value",
            Parent = svBase,
            BackgroundColor3 = Color3.new(0, 0, 0),
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            ZIndex = 2,
        })
        Core.Create("UIGradient", {
            Name = "ValueGradient",
            Parent = shade,
            Rotation = 90,
            Transparency = NumberSequence.new(1, 0),
        })

        svIndicator = Core.Create("Frame", {
            Name = "SVIndicator",
            Parent = svBase,
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(s, 0, 1 - v, 0),
            Size = UDim2.fromOffset(10, 10),
            ZIndex = 3,
        })
        Core.Create("UICorner", {
            Name = "UICorner",
            Parent = svIndicator,
            CornerRadius = UDim.new(0.5, 0),
        })
        Core.Stroke(svIndicator, Palette.Shadow, 1.5)

        svBase.InputBegan:Connect(function(input)
            beginDrag("sv", input)
        end)

        hueBar = Core.Create("Frame", {
            Name = "Hue",
            Parent = face,
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
            Active = true,
            Position = UDim2.fromOffset(10, 138),
            Size = UDim2.fromOffset(208, 12),
            ZIndex = 5002,
        })
        Core.Create("UIGradient", {
            Name = "HueGradient",
            Parent = hueBar,
            Rotation = 0,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
                ColorSequenceKeypoint.new(1 / 6, Color3.fromRGB(255, 255, 0)),
                ColorSequenceKeypoint.new(2 / 6, Color3.fromRGB(0, 255, 0)),
                ColorSequenceKeypoint.new(3 / 6, Color3.fromRGB(0, 255, 255)),
                ColorSequenceKeypoint.new(4 / 6, Color3.fromRGB(0, 0, 255)),
                ColorSequenceKeypoint.new(5 / 6, Color3.fromRGB(255, 0, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
            }),
        })

        hueIndicator = Core.Create("Frame", {
            Name = "HueIndicator",
            Parent = hueBar,
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(h, 0, 0.5, 0),
            Size = UDim2.fromOffset(4, 16),
            ZIndex = 2,
        })
        Core.Stroke(hueIndicator, Palette.Shadow, 1)

        hueBar.InputBegan:Connect(function(input)
            beginDrag("hue", input)
        end)

        preview = Core.Create("Frame", {
            Name = "Preview",
            Parent = face,
            BackgroundColor3 = value,
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(10, 162),
            Size = UDim2.fromOffset(40, 22),
            ZIndex = 5002,
        })
        Core.Stroke(preview, Palette.Outline, 1)

        hexBox = Core.Create("TextBox", {
            Name = "Hex",
            Parent = face,
            BackgroundColor3 = Palette.Inline,
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(58, 162),
            Size = UDim2.fromOffset(90, 22),
            Font = Fonts.Mono,
            Text = Core.ColorToHex(value),
            TextSize = 11,
            TextColor3 = Palette.Text,
            TextXAlignment = Enum.TextXAlignment.Left,
            ClearTextOnFocus = false,
            ZIndex = 5002,
        })
        Core.Padding(hexBox, { Left = 4, Right = 4 })
        hexStroke = Core.Stroke(hexBox, Palette.Outline, 1)

        hexBox.Focused:Connect(function()
            if hexStroke then
                hexStroke.Color = Palette.Accent
            end
        end)

        hexBox.FocusLost:Connect(function()
            if destroyed or not open or not hexBox then
                return
            end
            local parsed = Core.HexToColor(hexBox.Text)
            if parsed then
                value = parsed
                h, s, v = parsed:ToHSV()
                handle.Value = value
                applyVisuals()
                if callback then
                    callback(value)
                end
            else
                hexBox.Text = Core.ColorToHex(value)
            end
            if hexBox and hexStroke then
                hexStroke.Color = Palette.Outline
            end
        end)
    end

    local function openPopup()
        if destroyed or open then
            return
        end
        local layer = Core.GetPopupLayer(parent)
        if not layer then
            return
        end
        Core.RegisterPopup(closePopup)
        open = true
        catcher = createCatcher(layer)
        catcher.Activated:Connect(closePopup)
        buildPopup(layer)

        local viewport = getViewport()
        local layerPos = layer.AbsolutePosition
        local swatchAbs = swatch.AbsolutePosition
        local swatchSize = swatch.AbsoluteSize
        local popupWidth = 232
        local popupHeight = 198
        local x = swatchAbs.X + swatchSize.X - popupWidth - layerPos.X
        local y = swatchAbs.Y - layerPos.Y + swatchSize.Y + 6
        if y + popupHeight > viewport.Y - 8 - layerPos.Y then
            y = swatchAbs.Y - layerPos.Y - popupHeight - 6
        end
        x = math.clamp(x, 4, math.max(4, viewport.X - popupWidth - 4))
        panel.Position = UDim2.fromOffset(x, y)

        applyVisuals()
        if swatchFace.Parent then
            hoverStroke.Transparency = 0
        end
    end

    swatch.Activated:Connect(function()
        if destroyed then
            return
        end
        if open then
            closePopup()
        else
            openPopup()
        end
    end)

    swatch.MouseEnter:Connect(function()
        if not open and not destroyed then
            hoverStroke.Transparency = 0
        end
    end)

    swatch.MouseLeave:Connect(function()
        if not open and not destroyed then
            hoverStroke.Transparency = 1
        end
    end)

    local function isDragMove(input)
        if activeInput == nil then
            return false
        end
        if input == activeInput then
            return input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch
        end
        if activeInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement then
            return true
        end
        return false
    end

    local function isDragEnd(input)
        if activeInput == nil then
            return false
        end
        if input == activeInput then
            return true
        end
        if activeInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1 then
            return true
        end
        if input.UserInputType == Enum.UserInputType.Touch then
            return true
        end
        return false
    end

    local inputChangedConnection = UserInputService.InputChanged:Connect(function(input)
        if not open then
            return
        end
        if not isDragMove(input) then
            return
        end
        if dragMode == "sv" then
            applySVPoint(input.Position)
        elseif dragMode == "hue" then
            applyHuePoint(input.Position)
        end
    end)

    local inputEndedConnection = UserInputService.InputEnded:Connect(function(input)
        if activeInput == nil then
            return
        end
        if isDragEnd(input) then
            activeInput = nil
            dragMode = nil
        end
    end)

    function handle:Set(color, silent)
        if destroyed then
            return
        end
        if typeof(color) ~= "Color3" then
            return
        end
        value = color
        h, s, v = color:ToHSV()
        handle.Value = value
        applyVisuals()
        if not silent and callback then
            callback(value)
        end
    end

    function handle:Get()
        return value
    end

    function handle:SetCallback(fn)
        callback = fn
    end

    function handle:Destroy()
        if destroyed then
            return
        end
        destroyed = true
        closePopup()
        if inputChangedConnection then
            inputChangedConnection:Disconnect()
            inputChangedConnection = nil
        end
        if inputEndedConnection then
            inputEndedConnection:Disconnect()
            inputEndedConnection = nil
        end
        row:Destroy()
    end

    applyVisuals()
    return handle
end

return Widgets
end

__modules["Section"] = function()
local Theme = __require("Theme")
local Core = __require("Core")
local Controls = __require("Controls")
local Widgets = __require("Widgets")

local Palette = Theme.Palette
local Fonts = Theme.Fonts

local Section = {}

function Section.new(parent, optionsOrName)
    local name = "Section"
    if type(optionsOrName) == "string" then
        name = optionsOrName
    elseif type(optionsOrName) == "table" then
        name = optionsOrName.Name or "Section"
    end
    name = tostring(name)

    local layoutOrder = 1
    if parent ~= nil then
        layoutOrder = #parent:GetChildren() + 1
    end

    local frame = Core.Create("Frame", {
        Name = "Section",
        Parent = parent,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Palette.Inline,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        LayoutOrder = layoutOrder,
    })

    local inner = Core.Create("Frame", {
        Name = "Inner",
        Parent = frame,
        Position = UDim2.fromOffset(1, 1),
        Size = UDim2.new(1, -2, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Palette.Outline,
        BorderSizePixel = 0,
    })

    local surface = Core.Create("Frame", {
        Name = "Surface",
        Parent = inner,
        Position = UDim2.fromOffset(1, 1),
        Size = UDim2.new(1, -2, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Palette.White,
        BorderSizePixel = 0,
    })
    Core.Gradient(surface, Palette.SurfaceTop, Palette.SurfaceBottom, 90)

    local accentStrip = Core.Create("Frame", {
        Name = "AccentStrip",
        Parent = surface,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = Palette.Accent,
        BorderSizePixel = 0,
    })
    Core.Sheen(accentStrip, 90)

    local title = Core.Create("TextLabel", {
        Name = "Title",
        Parent = surface,
        Position = UDim2.fromOffset(6, 4),
        Size = UDim2.new(0, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = name,
        Font = Fonts.Header,
        TextSize = 12,
        TextColor3 = Palette.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    Core.TextStroke(title, Palette.Shadow, 1)

    local body = Core.Create("Frame", {
        Name = "Body",
        Parent = surface,
        Position = UDim2.new(0, 0, 0, 20),
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    })

    Core.Create("UIListLayout", {
        Parent = body,
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 4),
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
    })

    Core.Create("UIPadding", {
        Parent = body,
        PaddingTop = UDim.new(0, 0),
        PaddingBottom = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8),
    })

    local destroyed = false

    local handle = {
        Name = name,
        Frame = frame,
        Header = title,
        Body = body,
    }

    function handle:Checkbox(opts)
        return Controls.Checkbox(handle.Body, opts)
    end

    handle.Toggle = handle.Checkbox

    function handle:Slider(opts)
        return Controls.Slider(handle.Body, opts)
    end

    function handle:Textbox(opts)
        return Controls.Textbox(handle.Body, opts)
    end

    function handle:Button(opts)
        return Controls.Button(handle.Body, opts)
    end

    function handle:Label(opts)
        return Controls.Label(handle.Body, opts)
    end

    function handle:Dropdown(opts)
        return Widgets.Dropdown(handle.Body, opts)
    end

    function handle:Keybind(opts)
        return Widgets.Keybind(handle.Body, opts)
    end

    function handle:ColorPicker(opts)
        return Widgets.ColorPicker(handle.Body, opts)
    end

    function handle:Destroy()
        if destroyed then
            return
        end
        destroyed = true
        frame:Destroy()
    end

    return handle
end

return Section
end

__modules["Window"] = function()
local Theme = __require("Theme")
local Core = __require("Core")
local Section = __require("Section")

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Window = {}

local function getViewport()
    local camera = workspace.CurrentCamera
    if camera and camera.ViewportSize then
        local viewport = camera.ViewportSize
        if viewport.X > 0 and viewport.Y > 0 then
            return viewport
        end
    end
    return Vector2.new(1920, 1080)
end

function Window.new(config)
    config = config or {}

    local width = config.Width or Theme.Sizes.WindowWidth
    local height = config.Height or Theme.Sizes.WindowHeight
    local glow = Theme.Sizes.GlowSize or 10
    local titleBarHeight = Theme.Sizes.TitleBarHeight or 24
    local tabBarHeight = Theme.Sizes.TabBarHeight or 24
    local statusBarHeight = Theme.Sizes.StatusBarHeight or 20
    local title = tostring(config.Title or "PROJECT DELTA")
    local subtitle = tostring(config.Subtitle or "// CONFIG")
    local version = tostring(config.Version or Theme.Version)

    local initialToggleKey
    if config.ToggleKey == nil then
        initialToggleKey = Enum.KeyCode.Insert
    elseif config.ToggleKey == false then
        initialToggleKey = nil
    else
        initialToggleKey = config.ToggleKey
    end

    local gui = Instance.new("ScreenGui")
    gui.Name = "ProjectDeltaUI"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function()
        gui.DisplayOrder = 999
    end)
    pcall(function()
        gui.Parent = game:GetService("CoreGui")
    end)
    if not gui.Parent then
        local player = Players.LocalPlayer
        if player then
            gui.Parent = player:WaitForChild("PlayerGui")
        end
    end

    local root = Core.Create("Frame", {
        Name = "Root",
        Parent = gui,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.fromOffset(width + 2 * glow, height + 2 * glow),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = false,
    })

    local viewport = getViewport()
    local scaleValue = math.min(1, viewport.X / (width + 2 * glow + 24), viewport.Y / (height + 2 * glow + 24))
    Core.Create("UIScale", {
        Name = "UIScale",
        Parent = root,
        Scale = scaleValue,
    })

    local function createHalo(name, inset, sizeInset, transparency)
        Core.Create("Frame", {
            Name = name,
            Parent = root,
            Position = UDim2.fromOffset(inset, inset),
            Size = UDim2.new(1, sizeInset, 1, sizeInset),
            BackgroundColor3 = Theme.Palette.Glow,
            BackgroundTransparency = transparency,
            BorderSizePixel = 0,
            ClipsDescendants = false,
        })
    end

    createHalo("Halo1", glow - 2, -2 * glow + 4, 0.86)
    createHalo("Halo2", glow - 5, -2 * glow + 10, 0.92)
    createHalo("Halo3", glow - 9, -2 * glow + 18, 0.96)

    local windowFrame = Core.Create("Frame", {
        Name = "Window",
        Parent = root,
        Position = UDim2.fromOffset(glow, glow),
        Size = UDim2.new(1, -2 * glow, 1, -2 * glow),
        BackgroundColor3 = Theme.Palette.Outline,
        BorderSizePixel = 0,
        ClipsDescendants = true,
    })

    local accentBorder = Core.Create("Frame", {
        Name = "AccentBorder",
        Parent = windowFrame,
        Position = UDim2.fromOffset(1, 1),
        Size = UDim2.new(1, -2, 1, -2),
        BackgroundColor3 = Theme.Palette.Accent,
        BorderSizePixel = 0,
    })

    local surface = Core.Create("Frame", {
        Name = "Surface",
        Parent = accentBorder,
        Position = UDim2.fromOffset(1, 1),
        Size = UDim2.new(1, -2, 1, -2),
        BackgroundColor3 = Theme.Palette.White,
        BorderSizePixel = 0,
    })
    Core.Gradient(surface, Theme.Palette.SurfaceTop, Theme.Palette.SurfaceBottom, 90)

    local titleBar = Core.Create("Frame", {
        Name = "TitleBar",
        Parent = surface,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(1, 0, 0, titleBarHeight),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = false,
    })

    local titleLabel = Core.Create("TextLabel", {
        Name = "Title",
        Parent = titleBar,
        Position = UDim2.fromOffset(8, 0),
        Size = UDim2.new(0, 200, 1, 0),
        BackgroundTransparency = 1,
        Text = title,
        Font = Theme.Fonts.Title,
        TextSize = 12,
        TextColor3 = Theme.Palette.Accent,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    Core.TextStroke(titleLabel)

    local subtitleLabel = Core.Create("TextLabel", {
        Name = "Subtitle",
        Parent = titleBar,
        Position = UDim2.fromOffset(136, 0),
        Size = UDim2.new(0, 170, 1, 0),
        BackgroundTransparency = 1,
        Text = subtitle,
        Font = Theme.Fonts.Mono,
        TextSize = 10,
        TextColor3 = Theme.Palette.TextMuted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    Core.TextStroke(subtitleLabel)

    local keyHint = Core.Create("TextLabel", {
        Name = "KeyHint",
        Parent = titleBar,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -62, 0.5, 0),
        Size = UDim2.new(0, 60, 0, 16),
        BackgroundTransparency = 1,
        Text = "",
        Font = Theme.Fonts.Mono,
        TextSize = 10,
        TextColor3 = Theme.Palette.TextMuted,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    Core.TextStroke(keyHint)

    local minButton = Core.Create("TextButton", {
        Name = "Minimize",
        Parent = titleBar,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -26, 0.5, 0),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = Theme.Palette.Inline,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "—",
        Font = Theme.Fonts.Body,
        TextSize = 13,
        TextColor3 = Theme.Palette.TextDim,
    })

    local closeButton = Core.Create("TextButton", {
        Name = "Close",
        Parent = titleBar,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -4, 0.5, 0),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = Theme.Palette.Inline,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "×",
        Font = Theme.Fonts.Body,
        TextSize = 14,
        TextColor3 = Theme.Palette.TextDim,
    })

    local tabBar = Core.Create("Frame", {
        Name = "TabBar",
        Parent = surface,
        Position = UDim2.fromOffset(0, titleBarHeight),
        Size = UDim2.new(1, 0, 0, tabBarHeight),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
    })

    local contentHolder = Core.Create("Frame", {
        Name = "ContentHolder",
        Parent = surface,
        Position = UDim2.fromOffset(0, titleBarHeight + tabBarHeight),
        Size = UDim2.new(1, 0, 1, -(titleBarHeight + tabBarHeight + statusBarHeight)),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
    })

    local statusBar = Core.Create("Frame", {
        Name = "StatusBar",
        Parent = surface,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, statusBarHeight),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    })

    Core.Create("Frame", {
        Name = "Dot",
        Parent = statusBar,
        Position = UDim2.fromOffset(8, 8),
        Size = UDim2.fromOffset(4, 4),
        BackgroundColor3 = Theme.Palette.Accent,
        BorderSizePixel = 0,
    })

    local readyLabel = Core.Create("TextLabel", {
        Name = "Ready",
        Parent = statusBar,
        Position = UDim2.fromOffset(16, 0),
        Size = UDim2.new(0, 240, 1, 0),
        BackgroundTransparency = 1,
        Text = string.upper(tostring(Theme.Name)) .. " // READY",
        Font = Theme.Fonts.Mono,
        TextSize = 10,
        TextColor3 = Theme.Palette.TextMuted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    Core.TextStroke(readyLabel)

    local statusHint = Core.Create("TextLabel", {
        Name = "Hint",
        Parent = statusBar,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -8, 0.5, 0),
        Size = UDim2.new(0, 300, 0, 16),
        BackgroundTransparency = 1,
        Text = "",
        Font = Theme.Fonts.Mono,
        TextSize = 10,
        TextColor3 = Theme.Palette.TextMuted,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    Core.TextStroke(statusHint)

    local drag = Core.Drag(root, titleBar)

    local window = {
        Gui = gui,
        Root = root,
        Window = windowFrame,
        Tabs = {},
        ActiveTab = nil,
        ToggleKey = initialToggleKey,
        Visible = true,
        Minimized = false,
    }

    local destroyed = false
    local minimized = false
    local notificationContainer = nil
    local notificationCounter = 0
    local toggleConnection = nil
    local typeColors = {
        Info = Theme.Palette.Info,
        Success = Theme.Palette.Success,
        Warning = Theme.Palette.Warning,
        Error = Theme.Palette.Danger,
    }

    local function refreshToggleHints()
        local key = window.ToggleKey
        if key then
            keyHint.Text = string.upper(key.Name)
            statusHint.Text = string.upper(key.Name) .. "  —  TOGGLE   •   v" .. version
        else
            keyHint.Text = ""
            statusHint.Text = "UI HIDDEN KEY OFF   •   v" .. version
        end
    end

    local function layoutTabs(tabs)
        local padX = 6
        local gap = 2
        local available = width - 4 - 2 * padX
        local count = #tabs
        if count <= 0 then
            return
        end
        local tabWidth = math.floor((available - gap * (count - 1)) / count)
        if tabWidth < 1 then
            tabWidth = 1
        end
        for index, tab in ipairs(tabs) do
            tab.Button.Size = UDim2.new(0, tabWidth, 0, 22)
            tab.Button.Position = UDim2.fromOffset(padX + (index - 1) * (tabWidth + gap), 1)
        end
    end

    local function applyMinimized(value)
        minimized = value and true or false
        window.Minimized = minimized
        if minimized then
            tabBar.Visible = false
            contentHolder.Visible = false
            statusBar.Visible = false
            root.Size = UDim2.fromOffset(width + 2 * glow, titleBarHeight + 2 * glow)
            minButton.Text = "□"
        else
            tabBar.Visible = true
            contentHolder.Visible = true
            statusBar.Visible = true
            root.Size = UDim2.fromOffset(width + 2 * glow, height + 2 * glow)
            minButton.Text = "—"
        end
    end

    local function ensureNotificationContainer()
        if notificationContainer and notificationContainer.Parent then
            return notificationContainer
        end
        if not gui or not gui.Parent then
            return nil
        end
        notificationContainer = Core.Create("Frame", {
            Name = "Notifications",
            Parent = gui,
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, -14, 1, -14),
            Size = UDim2.new(0, 288, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 4000,
        })
        Core.Create("UIListLayout", {
            Parent = notificationContainer,
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6),
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
        })
        return notificationContainer
    end

    function window:AddTab(nameOrOptions)
        if destroyed then
            return nil
        end
        local options = nameOrOptions
        if type(options) == "string" then
            options = { Name = options }
        elseif type(options) ~= "table" then
            options = {}
        end
        local name = tostring(options.Name or ("Tab " .. tostring(#self.Tabs + 1)))

        local button = Core.Create("TextButton", {
            Name = "Tab_" .. name,
            Parent = tabBar,
            Position = UDim2.fromOffset(6, 1),
            Size = UDim2.new(0, 0, 0, 22),
            BackgroundColor3 = Theme.Palette.Outline,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
        })

        local face = Core.Create("Frame", {
            Name = "Face",
            Parent = button,
            Position = UDim2.fromOffset(1, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BackgroundColor3 = Theme.Palette.White,
            BorderSizePixel = 0,
        })
        Core.Gradient(face, Theme.Palette.SurfaceTop, Theme.Palette.SurfaceBottom, 90)

        local label = Core.Create("TextLabel", {
            Name = "Label",
            Parent = face,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Text = name,
            Font = Theme.Fonts.Header,
            TextSize = 12,
            TextColor3 = Theme.Palette.Text,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd,
        })
        Core.TextStroke(label)

        local bar = Core.Create("Frame", {
            Name = "Bar",
            Parent = face,
            Position = UDim2.new(0, 0, 1, -2),
            Size = UDim2.new(1, 0, 0, 2),
            BackgroundColor3 = Theme.Palette.Accent,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = 2,
        })
        Core.Sheen(bar, 0)

        local content = Core.Create("ScrollingFrame", {
            Name = "TabContent_" .. name,
            Parent = contentHolder,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = Theme.Palette.Accent,
            ScrollBarImageTransparency = 0,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollingEnabled = true,
            Visible = false,
            ClipsDescendants = true,
        })
        pcall(function()
            content.ElasticBehavior = Enum.ElasticBehavior.Never
        end)
        Core.Create("UIListLayout", {
            Parent = content,
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6),
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
        })
        Core.Padding(content, { Top = 6, Bottom = 8, Left = 6, Right = 6 })

        local tab = {
            Name = name,
            Button = button,
            Face = face,
            Label = label,
            Bar = bar,
            Content = content,
            Window = self,
        }

        function tab:AddSection(optionsOrName)
            return Section.new(self.Content, optionsOrName)
        end

        function tab:Select()
            self.Window:SetActiveTab(self)
        end

        button.Activated:Connect(function()
            window:SetActiveTab(tab)
        end)
        button.MouseEnter:Connect(function()
            if window.ActiveTab ~= tab then
                label.TextColor3 = Theme.Palette.Accent
            end
        end)
        button.MouseLeave:Connect(function()
            if window.ActiveTab ~= tab then
                label.TextColor3 = Theme.Palette.Text
            end
        end)

        table.insert(self.Tabs, tab)
        layoutTabs(self.Tabs)
        if #self.Tabs == 1 then
            self:SetActiveTab(tab)
        end
        return tab
    end

    function window:SetActiveTab(tabOrName)
        if destroyed then
            return nil
        end
        local target = nil
        if type(tabOrName) == "table" then
            target = tabOrName
        elseif type(tabOrName) == "string" then
            for _, tab in ipairs(self.Tabs) do
                if tab.Name == tabOrName then
                    target = tab
                    break
                end
            end
        end
        if not target then
            return nil
        end
        for _, tab in ipairs(self.Tabs) do
            local active = tab == target
            tab.Content.Visible = active
            tab.Bar.Visible = active
            tab.Label.TextColor3 = active and Theme.Palette.Accent or Theme.Palette.Text
            local gradient = tab.Face:FindFirstChild("UIGradient")
            if gradient then
                Core.Tween(gradient, 0.15, { Rotation = active and -90 or 90 })
            end
        end
        self.ActiveTab = target
        Core.ClosePopups()
        return target
    end

    function window:Notify(options)
        if type(options) ~= "table" then
            options = {}
        end
        local container = ensureNotificationContainer()
        if not container then
            return { Dismiss = function() end }
        end

        local toastTitle = tostring(options.Title or "Notification")
        local toastText = tostring(options.Text or "")
        local duration = tonumber(options.Duration)
        if duration == nil then
            duration = 3
        end
        local color = typeColors[options.Type] or Theme.Palette.Info

        local existing = {}
        for _, child in ipairs(container:GetChildren()) do
            if child:IsA("Frame") then
                table.insert(existing, child)
            end
        end
        if #existing >= 4 then
            table.sort(existing, function(a, b)
                return a.LayoutOrder < b.LayoutOrder
            end)
            local overflow = #existing - 3
            for i = 1, overflow do
                existing[i]:Destroy()
            end
        end

        notificationCounter = notificationCounter + 1
        local toast = Core.Create("Frame", {
            Name = "Toast",
            Parent = container,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Theme.Palette.Outline,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            LayoutOrder = notificationCounter,
        })

        local inner = Core.Create("Frame", {
            Name = "Inner",
            Parent = toast,
            Position = UDim2.fromOffset(1, 1),
            Size = UDim2.new(1, -2, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Theme.Palette.Inline,
            BorderSizePixel = 0,
        })

        local face = Core.Create("Frame", {
            Name = "Face",
            Parent = inner,
            Position = UDim2.fromOffset(1, 1),
            Size = UDim2.new(1, -2, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Theme.Palette.White,
            BorderSizePixel = 0,
        })
        Core.Gradient(face, Theme.Palette.HighContrast, Theme.Palette.LowContrast, 90)

        Core.Create("Frame", {
            Name = "AccentBar",
            Parent = face,
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.new(0, 2, 1, 0),
            BackgroundColor3 = color,
            BorderSizePixel = 0,
        })

        local content = Core.Create("Frame", {
            Name = "Content",
            Parent = face,
            Position = UDim2.fromOffset(0, 2),
            Size = UDim2.new(1, -2, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        })
        Core.Create("UIListLayout", {
            Parent = content,
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 2),
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
        })
        Core.Padding(content, { Top = 6, Bottom = 6, Left = 8, Right = 8 })

        local titleText = Core.Create("TextLabel", {
            Name = "Title",
            Parent = content,
            Size = UDim2.new(1, 0, 0, 14),
            BackgroundTransparency = 1,
            Text = toastTitle,
            Font = Theme.Fonts.Header,
            TextSize = 12,
            TextColor3 = color,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            LayoutOrder = 1,
        })
        Core.TextStroke(titleText)

        if toastText ~= "" then
            local bodyText = Core.Create("TextLabel", {
                Name = "Text",
                Parent = content,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Text = toastText,
                TextWrapped = true,
                Font = Theme.Fonts.Body,
                TextSize = 12,
                TextColor3 = Theme.Palette.TextDim,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                LayoutOrder = 2,
            })
            Core.TextStroke(bodyText)
        end

        local dismissed = false
        local function dismiss()
            if dismissed then
                return
            end
            dismissed = true
            if toast and toast.Parent then
                toast:Destroy()
            end
        end

        if duration > 0 then
            task.delay(duration, function()
                dismiss()
            end)
        end

        return { Dismiss = dismiss }
    end

    function window:SetVisible(value)
        if destroyed or not root then
            return
        end
        local visibleNow = value and true or false
        self.Visible = visibleNow
        root.Visible = visibleNow
        if not visibleNow then
            Core.ClosePopups()
        end
    end

    function window:Toggle()
        if destroyed or not root then
            return
        end
        self:SetVisible(not root.Visible)
    end

    function window:IsVisible()
        if destroyed or not root then
            return false
        end
        return root.Visible == true
    end

    function window:SetToggleKey(keyCodeOrFalse)
        if keyCodeOrFalse == nil or keyCodeOrFalse == false then
            self.ToggleKey = nil
        else
            self.ToggleKey = keyCodeOrFalse
        end
        if not destroyed then
            refreshToggleHints()
        end
    end

    function window:Destroy()
        if destroyed then
            return
        end
        destroyed = true
        Core.ClosePopups()
        if toggleConnection then
            toggleConnection:Disconnect()
            toggleConnection = nil
        end
        if drag then
            drag.Destroy()
            drag = nil
        end
        notificationContainer = nil
        if gui then
            gui:Destroy()
            gui = nil
        end
        root = nil
        self.Gui = nil
        self.Root = nil
        self.Window = nil
        self.Tabs = {}
        self.ActiveTab = nil
        self.Visible = false
    end

    minButton.Activated:Connect(function()
        applyMinimized(not minimized)
    end)
    minButton.MouseEnter:Connect(function()
        minButton.BackgroundTransparency = 0
        minButton.TextColor3 = Theme.Palette.Text
    end)
    minButton.MouseLeave:Connect(function()
        minButton.BackgroundTransparency = 1
        minButton.TextColor3 = Theme.Palette.TextDim
    end)

    closeButton.Activated:Connect(function()
        window:SetVisible(false)
    end)
    closeButton.MouseEnter:Connect(function()
        closeButton.BackgroundTransparency = 0
        closeButton.TextColor3 = Theme.Palette.Danger
    end)
    closeButton.MouseLeave:Connect(function()
        closeButton.BackgroundTransparency = 1
        closeButton.TextColor3 = Theme.Palette.TextDim
    end)

    toggleConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then
            return
        end
        local key = window.ToggleKey
        if key and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == key then
            window:Toggle()
        end
    end)

    refreshToggleHints()

    return window
end

return Window
end

__modules["Library"] = function()
-- Project Delta UI — public entry table

local Theme = __require("Theme")
local Window = __require("Window")

local Library = {
    Name = Theme.Name,
    Version = Theme.Version,
    Theme = Theme,
    Window = Window,
}

function Library.new(config)
    return Window.new(config)
end

Library.CreateWindow = Library.new

return Library
end

-- Baked-in demo (ProjectDelta_Demo.lua)
local UI = __require("Library")
if not UI then
    error("ProjectDeltaUI.lua not found — keep it in the executor workspace folder next to this demo")
end

-- Demo script for Project Delta UI. UI state and notifications only.
local Flags = {}

local Win = UI.new({
    Title = "PROJECT DELTA",
    Subtitle = "// DOMINION",
    ToggleKey = Enum.KeyCode.Insert,
})

-- Combat

local combatTab = Win:AddTab("Combat")
local rageSection = combatTab:AddSection("Rage")

local aimEnabled = rageSection:Checkbox({
    Name = "Enable Aimbot",
    Default = true,
    Flag = "aim_enabled",
    Callback = function(value)
        Flags.aim_enabled = value
        if value then
            Win:Notify({
                Title = "Aimbot",
                Text = "Rage aim enabled.",
                Duration = 3,
                Type = "Success",
            })
        else
            Win:Notify({
                Title = "Aimbot",
                Text = "Rage aim disabled.",
                Duration = 3,
                Type = "Info",
            })
        end
    end,
})

local aimKey = rageSection:Keybind({
    Name = "Aim Key",
    Default = Enum.KeyCode.Q,
    Flag = "aim_key",
    Callback = function(key)
        Flags.aim_key = key
    end,
})

local aimFov = rageSection:Slider({
    Name = "Field of View",
    Min = 1,
    Max = 180,
    Default = 74,
    Step = 1,
    Suffix = "°",
    Flag = "aim_fov",
    Callback = function(value)
        Flags.aim_fov = value
    end,
})

local aimSmooth = rageSection:Slider({
    Name = "Smoothing",
    Min = 0.01,
    Max = 1,
    Default = 0.28,
    Step = 0.01,
    Flag = "aim_smooth",
    Callback = function(value)
        Flags.aim_smooth = value
    end,
})

local aimPred = rageSection:Slider({
    Name = "Prediction",
    Min = 0,
    Max = 2,
    Default = 0.12,
    Step = 0.01,
    Suffix = "s",
    Flag = "aim_pred",
    Callback = function(value)
        Flags.aim_pred = value
    end,
})

local aimPriority = rageSection:Dropdown({
    Name = "Priority",
    Options = { "Crosshair", "Distance", "Lowest Health" },
    Default = "Crosshair",
    Flag = "aim_priority",
    Callback = function(value)
        Flags.aim_priority = value
    end,
})

local aimHitbox = rageSection:Dropdown({
    Name = "Hitbox",
    Options = { "Head", "Neck", "Chest", "Nearest" },
    Default = "Head",
    Flag = "aim_hitbox",
    Callback = function(value)
        Flags.aim_hitbox = value
    end,
})

local aimColor = rageSection:ColorPicker({
    Name = "FOV Color",
    Default = Color3.fromRGB(255, 158, 43),
    Flag = "fov_color",
    Callback = function(color)
        Flags.fov_color = color
    end,
})

rageSection:Button({
    Name = "Reset Combat Defaults",
    Text = "Reset Combat Defaults",
    Style = "Primary",
    Flag = "aim_reset",
    Callback = function()
        aimEnabled:Set(true, true)
        aimKey:Set(Enum.KeyCode.Q, true)
        aimFov:Set(74, true)
        aimSmooth:Set(0.28, true)
        aimPred:Set(0.12, true)
        aimPriority:Set("Crosshair", true)
        aimHitbox:Set("Head", true)
        aimColor:Set(Color3.fromRGB(255, 158, 43), true)

        Flags.aim_enabled = true
        Flags.aim_key = Enum.KeyCode.Q
        Flags.aim_fov = 74
        Flags.aim_smooth = 0.28
        Flags.aim_pred = 0.12
        Flags.aim_priority = "Crosshair"
        Flags.aim_hitbox = "Head"
        Flags.fov_color = Color3.fromRGB(255, 158, 43)

        Win:Notify({
            Title = "Combat",
            Text = "Combat defaults restored.",
            Duration = 3,
            Type = "Success",
        })
    end,
})

-- Visuals

local visualsTab = Win:AddTab("Visuals")
local espSection = visualsTab:AddSection("ESP")

espSection:Checkbox({
    Name = "Enable ESP",
    Default = true,
    Flag = "esp_enabled",
    Callback = function(value)
        Flags.esp_enabled = value
        if value then
            Win:Notify({
                Title = "ESP",
                Text = "ESP enabled.",
                Duration = 3,
                Type = "Success",
            })
        else
            Win:Notify({
                Title = "ESP",
                Text = "ESP disabled.",
                Duration = 3,
                Type = "Info",
            })
        end
    end,
})

espSection:Checkbox({
    Name = "Boxes",
    Default = true,
    Flag = "esp_boxes",
    Callback = function(value)
        Flags.esp_boxes = value
    end,
})

espSection:Checkbox({
    Name = "Health Bars",
    Default = true,
    Flag = "esp_health",
    Callback = function(value)
        Flags.esp_health = value
    end,
})

espSection:Checkbox({
    Name = "Names",
    Default = false,
    Flag = "esp_names",
    Callback = function(value)
        Flags.esp_names = value
    end,
})

espSection:Checkbox({
    Name = "Distance",
    Default = true,
    Flag = "esp_distance",
    Callback = function(value)
        Flags.esp_distance = value
    end,
})

espSection:Dropdown({
    Name = "Box Style",
    Options = { "Full", "Corner", "Outline" },
    Default = "Corner",
    Flag = "esp_box_style",
    Callback = function(value)
        Flags.esp_box_style = value
    end,
})

espSection:ColorPicker({
    Name = "Box Color",
    Default = Color3.fromRGB(255, 158, 43),
    Flag = "esp_box_color",
    Callback = function(color)
        Flags.esp_box_color = color
    end,
})

local chamsSection = visualsTab:AddSection("Chams")

chamsSection:Checkbox({
    Name = "Enable Chams",
    Default = false,
    Flag = "chams_enabled",
    Callback = function(value)
        Flags.chams_enabled = value
        if value then
            Win:Notify({
                Title = "Chams",
                Text = "Chams enabled.",
                Duration = 3,
                Type = "Success",
            })
        end
    end,
})

chamsSection:ColorPicker({
    Name = "Visible Color",
    Default = Color3.fromRGB(84, 212, 136),
    Flag = "chams_visible",
    Callback = function(color)
        Flags.chams_visible = color
    end,
})

chamsSection:ColorPicker({
    Name = "Occluded Color",
    Default = Color3.fromRGB(84, 160, 255),
    Flag = "chams_occluded",
    Callback = function(color)
        Flags.chams_occluded = color
    end,
})

chamsSection:Slider({
    Name = "Opacity",
    Min = 0,
    Max = 100,
    Default = 65,
    Step = 1,
    Suffix = "%",
    Flag = "chams_opacity",
    Callback = function(value)
        Flags.chams_opacity = value
    end,
})

-- Player

local playerTab = Win:AddTab("Player")
local movementSection = playerTab:AddSection("Movement")

movementSection:Slider({
    Name = "Walk Speed",
    Min = 16,
    Max = 200,
    Default = 16,
    Step = 1,
    Suffix = " studs/s",
    Flag = "walk_speed",
    Callback = function(value)
        Flags.walk_speed = value
    end,
})

movementSection:Slider({
    Name = "Jump Power",
    Min = 50,
    Max = 300,
    Default = 50,
    Step = 1,
    Flag = "jump_power",
    Callback = function(value)
        Flags.jump_power = value
    end,
})

movementSection:Checkbox({
    Name = "Infinite Stamina",
    Default = false,
    Flag = "inf_stamina",
    Callback = function(value)
        Flags.inf_stamina = value
    end,
})

movementSection:Checkbox({
    Name = "No Clip",
    Default = false,
    Flag = "noclip",
    Callback = function(value)
        Flags.noclip = value
        if value then
            Win:Notify({
                Title = "No Clip",
                Text = "No Clip enabled — expected behaviour on each tick.",
                Duration = 4,
                Type = "Warning",
            })
        else
            Win:Notify({
                Title = "No Clip",
                Text = "No Clip disabled.",
                Duration = 3,
                Type = "Info",
            })
        end
    end,
})

movementSection:Keybind({
    Name = "Speed Toggle",
    Default = Enum.KeyCode.LeftShift,
    Flag = "speed_toggle",
    Callback = function(key)
        Flags.speed_toggle = key
    end,
})

movementSection:Label({
    Text = "Values are applied to the local character only.",
})

movementSection:Button({
    Name = "Reset Character",
    Text = "Reset Character",
    Style = "Danger",
    Flag = "reset_character",
    Callback = function()
        Win:Notify({
            Title = "Player",
            Text = "Character reset requested.",
            Duration = 3,
            Type = "Info",
        })
    end,
})

-- World

local worldTab = Win:AddTab("World")
local environmentSection = worldTab:AddSection("Environment")

environmentSection:Dropdown({
    Name = "Time of Day",
    Options = { "Dawn", "Noon", "Dusk", "Night" },
    Default = "Dusk",
    Flag = "time_of_day",
    Callback = function(value)
        Flags.time_of_day = value
    end,
})

environmentSection:Checkbox({
    Name = "Full Bright",
    Default = false,
    Flag = "fullbright",
    Callback = function(value)
        Flags.fullbright = value
    end,
})

environmentSection:Slider({
    Name = "Camera FOV",
    Min = 70,
    Max = 120,
    Default = 70,
    Step = 1,
    Suffix = "°",
    Flag = "camera_fov",
    Callback = function(value)
        Flags.camera_fov = value
    end,
})

environmentSection:Checkbox({
    Name = "Remove Fog",
    Default = false,
    Flag = "remove_fog",
    Callback = function(value)
        Flags.remove_fog = value
    end,
})

local radarSection = worldTab:AddSection("Radar")

radarSection:Checkbox({
    Name = "Enable Radar",
    Default = true,
    Flag = "radar_enabled",
    Callback = function(value)
        Flags.radar_enabled = value
    end,
})

radarSection:Slider({
    Name = "Radar Range",
    Min = 50,
    Max = 500,
    Default = 200,
    Step = 10,
    Suffix = "m",
    Flag = "radar_range",
    Callback = function(value)
        Flags.radar_range = value
    end,
})

radarSection:ColorPicker({
    Name = "Radar Color",
    Default = Color3.fromRGB(84, 160, 255),
    Flag = "radar_color",
    Callback = function(color)
        Flags.radar_color = color
    end,
})

radarSection:Textbox({
    Name = "Radar Tag",
    Placeholder = "delta",
    Default = "DELTA-1",
    Flag = "radar_tag",
    Callback = function(value)
        Flags.radar_tag = value
    end,
})

-- Config

local configTab = Win:AddTab("Config")
local profilesSection = configTab:AddSection("Profiles")

local profileName = profilesSection:Textbox({
    Name = "Profile Name",
    Default = "default",
    Placeholder = "profile name",
    Flag = "profile_name",
    Callback = function(value)
        Flags.profile_name = value
    end,
})

profilesSection:Button({
    Name = "Save Profile",
    Text = "Save Profile",
    Style = "Primary",
    Flag = "save_profile",
    Callback = function()
        local name = Flags.profile_name
        if name == nil or name == "" then
            name = "default"
        end
        Win:Notify({
            Title = "Profiles",
            Text = 'Saved profile "' .. name .. '".',
            Duration = 3,
            Type = "Success",
        })
    end,
})

profilesSection:Button({
    Name = "Load Profile",
    Text = "Load Profile",
    Style = "Secondary",
    Flag = "load_profile",
    Callback = function()
        local name = Flags.profile_name
        if name == nil or name == "" then
            name = "default"
        end
        Win:Notify({
            Title = "Profiles",
            Text = 'Loaded profile "' .. name .. '".',
            Duration = 3,
            Type = "Info",
        })
    end,
})

profilesSection:Button({
    Name = "Delete Profile",
    Text = "Delete Profile",
    Style = "Danger",
    Flag = "delete_profile",
    Callback = function()
        local name = Flags.profile_name
        if name == nil or name == "" then
            name = "default"
        end
        Win:Notify({
            Title = "Profiles",
            Text = 'Profile "' .. name .. '" deleted.',
            Duration = 3,
            Type = "Error",
        })
    end,
})

local panicSection = configTab:AddSection("Panic")

panicSection:Keybind({
    Name = "Panic Key",
    Default = Enum.KeyCode.Delete,
    Flag = "panic_key",
    Callback = function(key)
        Flags.panic_key = key
        if key ~= nil then
            Win:SetVisible(false)
            Win:Notify({
                Title = "Panic",
                Text = "Panic key armed — menu hidden. Press INSERT to reopen.",
                Duration = 4,
                Type = "Info",
            })
        end
    end,
})

panicSection:Label({
    Text = "Project Delta UI v1.1.0 — backtrack.tech style menu library.",
})

-- Initial flag state mirrors each widget's Default.

Flags.aim_enabled = aimEnabled:Get()
Flags.aim_key = aimKey:Get()
Flags.aim_fov = aimFov:Get()
Flags.aim_smooth = aimSmooth:Get()
Flags.aim_pred = aimPred:Get()
Flags.aim_priority = aimPriority:Get()
Flags.aim_hitbox = aimHitbox:Get()
Flags.fov_color = aimColor:Get()

Flags.esp_enabled = true
Flags.esp_boxes = true
Flags.esp_health = true
Flags.esp_names = false
Flags.esp_distance = true
Flags.esp_box_style = "Corner"
Flags.esp_box_color = Color3.fromRGB(255, 158, 43)
Flags.chams_enabled = false
Flags.chams_visible = Color3.fromRGB(84, 212, 136)
Flags.chams_occluded = Color3.fromRGB(84, 160, 255)
Flags.chams_opacity = 65

Flags.walk_speed = 16
Flags.jump_power = 50
Flags.inf_stamina = false
Flags.noclip = false
Flags.speed_toggle = Enum.KeyCode.LeftShift

Flags.time_of_day = "Dusk"
Flags.fullbright = false
Flags.camera_fov = 70
Flags.remove_fog = false
Flags.radar_enabled = true
Flags.radar_range = 200
Flags.radar_color = Color3.fromRGB(84, 160, 255)
Flags.radar_tag = "DELTA-1"

Flags.profile_name = profileName:Get()
Flags.panic_key = Enum.KeyCode.Delete

Win:SetActiveTab(combatTab)

task.wait(0.15)
Win:Notify({
    Title = "Project Delta UI",
    Text = "Loaded — press INSERT to toggle the menu.",
    Duration = 4,
    Type = "Success",
})
