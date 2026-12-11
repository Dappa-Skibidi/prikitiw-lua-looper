-- ==========================================
-- PRIKITIW LUA LOOPER V6
-- PLAYER AVATAR EDITION
-- COMPACT + DRAG + SCROLL + CLEAR
-- ==========================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer

-- ==========================================
-- GET PLAYER AVATAR
-- ==========================================

local avatar = ""

local success, result = pcall(function()
    local image, isReady = Players:GetUserThumbnailAsync(
        player.UserId,
        Enum.ThumbnailType.HeadShot,
        Enum.ThumbnailSize.Size420x420
    )

    return image
end)

if success then
    avatar = result
end

-- ==========================================
-- SCREEN GUI
-- ==========================================

local gui = Instance.new("ScreenGui")
gui.Name = "PrikitiwLuaLooper"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- ==========================================
-- MAIN FRAME
-- ==========================================

local main = Instance.new("Frame")
main.Name = "MainFrame"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Size = UDim2.new(0.62, 0, 0.46, 0)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 16)

local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(190, 0, 0)
stroke.Thickness = 2

-- ==========================================
-- HEADER
-- ==========================================

local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 45)
header.BackgroundColor3 = Color3.fromRGB(190, 0, 0)
header.BorderSizePixel = 0
header.Parent = main

Instance.new("UICorner", header).CornerRadius =
    UDim.new(0, 14)

-- PLAYER AVATAR
local profile = Instance.new("ImageLabel")
profile.Name = "PlayerAvatar"
profile.Size = UDim2.new(0, 32, 0, 32)
profile.Position = UDim2.new(0, 9, 0.5, -16)
profile.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
profile.Image = avatar
profile.ScaleType = Enum.ScaleType.Crop
profile.Parent = header

Instance.new("UICorner", profile).CornerRadius =
    UDim.new(1, 0)

local profileStroke = Instance.new("UIStroke", profile)
profileStroke.Color = Color3.fromRGB(255, 255, 255)
profileStroke.Thickness = 1

-- TITLE
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -52, 1, 0)
title.Position = UDim2.new(0, 48, 0, 0)
title.BackgroundTransparency = 1
title.Text = "PRIKITIW LUA LOOPER"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 16
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

-- ==========================================
-- EDITOR FRAME
-- ==========================================

local editorFrame = Instance.new("ScrollingFrame")
editorFrame.Name = "EditorFrame"
editorFrame.Size = UDim2.new(0.92, 0, 0.53, 0)
editorFrame.Position = UDim2.new(0.04, 0, 0, 57)
editorFrame.BackgroundColor3 = Color3.fromRGB(23, 23, 23)
editorFrame.BorderSizePixel = 0
editorFrame.ScrollBarThickness = 5
editorFrame.ScrollBarImageColor3 =
    Color3.fromRGB(190, 0, 0)
editorFrame.ScrollingDirection =
    Enum.ScrollingDirection.Y
editorFrame.AutomaticCanvasSize =
    Enum.AutomaticSize.Y
editorFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
editorFrame.Parent = main

Instance.new("UICorner", editorFrame).CornerRadius =
    UDim.new(0, 10)

-- ==========================================
-- TEXT EDITOR
-- ==========================================

local editor = Instance.new("TextBox")
editor.Name = "ScriptEditor"
editor.Size = UDim2.new(1, -10, 0, 220)
editor.Position = UDim2.new(0, 5, 0, 5)
editor.BackgroundTransparency = 1
editor.TextColor3 = Color3.fromRGB(230, 230, 230)
editor.PlaceholderColor3 =
    Color3.fromRGB(160, 70, 65)
editor.PlaceholderText =
    "-- enter lua script here..."
editor.Text = ""
editor.TextSize = 13
editor.Font = Enum.Font.Code
editor.TextXAlignment = Enum.TextXAlignment.Left
editor.TextYAlignment = Enum.TextYAlignment.Top
editor.MultiLine = true
editor.ClearTextOnFocus = false
editor.TextWrapped = false
editor.AutomaticSize = Enum.AutomaticSize.Y
editor.Parent = editorFrame

-- ==========================================
-- BUTTON CREATOR
-- ==========================================

local function createButton(name, text, position, color)

    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(0.29, 0, 0.14, 0)
    button.Position = position
    button.BackgroundColor3 = color
    button.Text = text
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = main

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 16)

    return button
end

-- START
local start = createButton(
    "Start",
    "▶ START",
    UDim2.new(0.04, 0, 0.81, 0),
    Color3.fromRGB(190, 0, 0)
)

-- CLEAR
local clear = createButton(
    "Clear",
    "CLEAR",
    UDim2.new(0.355, 0, 0.81, 0),
    Color3.fromRGB(65, 65, 65)
)

-- HIDE
local hide = createButton(
    "Hide",
    "HIDE",
    UDim2.new(0.67, 0, 0.81, 0),
    Color3.fromRGB(35, 35, 35)
)

-- ==========================================
-- MINI AVATAR BUTTON
-- ==========================================

local mini = Instance.new("ImageButton")
mini.Name = "MiniButton"
mini.Size = UDim2.new(0, 45, 0, 45)
mini.Position = UDim2.new(0, 12, 0.4, 0)
mini.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
mini.Image = avatar
mini.ScaleType = Enum.ScaleType.Crop
mini.Visible = false
mini.Parent = gui

Instance.new("UICorner", mini).CornerRadius =
    UDim.new(1, 0)

local miniStroke = Instance.new("UIStroke", mini)
miniStroke.Color = Color3.fromRGB(255, 255, 255)
miniStroke.Thickness = 2

-- ==========================================
-- DRAG SYSTEM
-- ==========================================

local function makeDraggable(object, handle, onClick)

    local dragging = false
    local moved = false
    local startInput
    local startPosition

    handle.InputBegan:Connect(function(input)

        if input.UserInputType ==
            Enum.UserInputType.MouseButton1
        or input.UserInputType ==
            Enum.UserInputType.Touch then

            dragging = true
            moved = false
            startInput = input.Position
            startPosition = object.Position

        end
    end)

    UIS.InputChanged:Connect(function(input)

        if not dragging then return end

        if input.UserInputType ==
            Enum.UserInputType.MouseMovement
        or input.UserInputType ==
            Enum.UserInputType.Touch then

            local delta = input.Position - startInput

            if math.abs(delta.X) > 5
            or math.abs(delta.Y) > 5 then
                moved = true
            end

            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )

        end
    end)

    UIS.InputEnded:Connect(function(input)

        if dragging and (
            input.UserInputType ==
                Enum.UserInputType.MouseButton1
            or input.UserInputType ==
                Enum.UserInputType.Touch
        ) then

            dragging = false

            if onClick and not moved then
                onClick()
            end

        end
    end)
end

-- DRAG MAIN GUI
makeDraggable(main, header)

-- DRAG MINI + OPEN
makeDraggable(mini, mini, function()

    main.Visible = true
    mini.Visible = false

end)

-- ==========================================
-- LOOPER ENGINE (REAL EXECUTOR)
-- ==========================================

local running = false
local activeThread = nil

-- kompilasi script dari editor
local function compile()
    local code = editor.Text
    if code == nil or code:gsub("%s", "") == "" then
        return nil, "editor kosong"
    end
    local fn, err = loadstring(code, "PrikitiwLoop")
    if not fn then
        return nil, err
    end
    return fn
end

-- update tampilan tombol
local function setRunningUI(state)
    if state then
        start.Text = "■ STOP"
        start.BackgroundColor3 =
            Color3.fromRGB(90, 90, 90)
    else
        start.Text = "▶ START"
        start.BackgroundColor3 =
            Color3.fromRGB(190, 0, 0)
    end
end

-- jalankan satu iterasi
local function executeOnce(fn)
    local ok, err = pcall(fn)
    if not ok then
        warn("[Prikitiw] Runtime error: " .. tostring(err))
    end
end

-- mulai loop
local function startLoop()
    local fn, err = compile()
    if not fn then
        warn("[Prikitiw] Gagal compile: " .. tostring(err))
        setRunningUI(false)
        running = false
        return
    end

    running = true
    setRunningUI(true)

    activeThread = task.spawn(function()
        while running do
            executeOnce(fn)
            task.wait(1) -- interval loop (ganti sesuai kebutuhan)
        end
        activeThread = nil
    end)
end

-- stop loop
local function stopLoop()
    running = false
    if activeThread then
        pcall(task.cancel, activeThread)
        activeThread = nil
    end
    setRunningUI(false)
end

-- ==========================================
-- START / STOP
-- ==========================================

start.MouseButton1Click:Connect(function()
    if running then
        stopLoop()
    else
        startLoop()
    end
end)

-- ==========================================
-- CLEAR TEXT
-- ==========================================

clear.MouseButton1Click:Connect(function()

    editor.Text = ""
    editorFrame.CanvasPosition = Vector2.new(0, 0)

end)

-- ==========================================
-- HIDE GUI
-- ==========================================

hide.MouseButton1Click:Connect(function()

    main.Visible = false
    mini.Visible = true

end)

print("PRIKITIW LUA LOOPER V6 LOADED")
