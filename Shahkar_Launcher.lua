-- Shahkar is back | Three independent GUI launchers
-- Run in a client-side executor. Each option starts its own GUI.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

local function getParent()
    local ok, hui = pcall(function() return gethui and gethui() end)
    if ok and hui then return hui end
    return player:WaitForChild("PlayerGui")
end

local function makeCorner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = obj
    return c
end

-- ============================================================
-- OLD SHAHKAR GUI: asset IDs + slideshow (independent GUI)
-- ============================================================
local function launchOld()
    local config = {
        accentColor = Color3.fromRGB(0, 255, 170),
        bgColor = Color3.fromRGB(18, 18, 24),
        btnColor = Color3.fromRGB(35, 35, 45),
        btnHover = Color3.fromRGB(50, 50, 65),
        textColor = Color3.fromRGB(255, 255, 255)
    }
    local SMALL_SIZE = UDim2.fromOffset(300, 280)
    local BIG_SIZE = UDim2.fromOffset(380, 380)
    local CREAM_COLOR = Color3.fromRGB(255, 220, 180)
    local WHITER_COLOR = Color3.fromRGB(255, 255, 255)
    local PHOTO_FRAMES = {
        "106733877049479", "130272283709267", "107505824130087",
        "101314929488548", "104723382917887", "97149777226010",
        "91958502717475", "130337318267741", "75170253719029",
        "73299371451806"
    }
    local FRAME_TIME, AFTER_LAST_DELAY = 0.35, 2
    local items = {
        {name="تصویر ۱", id="106593725020661", filter=WHITER_COLOR},
        {name="تصویر ۲", id="106205091929165"},
        {name="تصویر ۳", id="75930709075663", filter=WHITER_COLOR},
        {name="تصویر ۴", id="104158085315698", filter=CREAM_COLOR},
        {name="تصویر ۵", id="78691467629915"},
        {name="تصویر ۶", id="127933660053246"},
        {name="تصویر ۷", id="79116293357307"},
        {name="تصویر ۸", id="80575509294264"},
        {name="تصویر ۹", id="101257943267079"},
        {name="تصویر ۱۰", id="127684048967436"},
        {name="استیکر متحرک ۱", isPhotoSlideshow=true}
    }

    local gui = Instance.new("ScreenGui")
    gui.Name = "OldShahkarGUI"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = getParent()

    local main = Instance.new("Frame")
    main.Name = "MainFrame"
    main.Size = SMALL_SIZE
    main.Position = UDim2.new(0.5, -150, 0.5, -140)
    main.BackgroundColor3 = config.bgColor
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    main.Parent = gui
    makeCorner(main, 12)
    local outline = Instance.new("UIStroke", main)
    outline.Color = config.accentColor
    outline.Thickness = 2
    outline.Transparency = 0.35

    local titleBar = Instance.new("Frame")
    titleBar.Size = UDim2.new(1, 0, 0, 36)
    titleBar.BackgroundColor3 = Color3.fromRGB(25,25,33)
    titleBar.BorderSizePixel = 0
    titleBar.Parent = main
    makeCorner(titleBar, 12)
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1,-48,1,0)
    title.Position = UDim2.fromOffset(10,0)
    title.BackgroundTransparency = 1
    title.Text = "Old shahkar gui"
    title.TextColor3 = config.accentColor
    title.Font = Enum.Font.ArialBold
    title.TextSize = 15
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = titleBar
    local close = Instance.new("TextButton")
    close.Size = UDim2.fromOffset(28,26)
    close.Position = UDim2.new(1,-33,0,5)
    close.Text = "X"
    close.TextColor3 = Color3.new(1,1,1)
    close.BackgroundColor3 = Color3.fromRGB(160,45,45)
    close.Parent = titleBar
    makeCorner(close,7)
    close.Activated:Connect(function() gui:Destroy() end)

    local content = Instance.new("Frame")
    content.Size = UDim2.new(1,-16,1,-46)
    content.Position = UDim2.fromOffset(8,40)
    content.BackgroundTransparency = 1
    content.Parent = main
    local menu = Instance.new("ScrollingFrame")
    menu.Size = UDim2.fromScale(1,1)
    menu.BackgroundTransparency = 1
    menu.BorderSizePixel = 0
    menu.ScrollBarThickness = 5
    menu.ScrollBarImageColor3 = config.accentColor
    menu.AutomaticCanvasSize = Enum.AutomaticSize.Y
    menu.CanvasSize = UDim2.new()
    menu.Parent = content
    local list = Instance.new("UIListLayout", menu)
    list.Padding = UDim.new(0,6)
    local pad = Instance.new("UIPadding", menu)
    pad.PaddingRight = UDim.new(0,4)

    local viewer = Instance.new("Frame")
    viewer.Size = UDim2.fromScale(1,1)
    viewer.BackgroundTransparency = 1
    viewer.Visible = false
    viewer.Parent = content
    local backImage = Instance.new("ImageLabel")
    backImage.Size = UDim2.new(1,0,1,-48)
    backImage.BackgroundTransparency = 1
    backImage.ScaleType = Enum.ScaleType.Fit
    backImage.Parent = viewer
    local frontImage = Instance.new("ImageLabel")
    frontImage.Size = UDim2.new(1,0,1,-48)
    frontImage.BackgroundTransparency = 1
    frontImage.ScaleType = Enum.ScaleType.Fit
    frontImage.ZIndex = 2
    frontImage.Parent = viewer
    local replay = Instance.new("TextLabel")
    replay.Size = UDim2.new(1,0,1,-48)
    replay.BackgroundTransparency = 1
    replay.Text = "درحال پخش مجدد"
    replay.TextColor3 = config.accentColor
    replay.Font = Enum.Font.ArialBold
    replay.TextSize = 22
    replay.Visible = false
    replay.ZIndex = 3
    replay.Parent = viewer
    local back = Instance.new("TextButton")
    back.Size = UDim2.new(1,0,0,40)
    back.Position = UDim2.new(0,0,1,-40)
    back.BackgroundColor3 = config.btnColor
    back.Text = "← Back"
    back.TextColor3 = config.textColor
    back.Font = Enum.Font.Arial
    back.TextSize = 16
    back.Parent = viewer
    makeCorner(back,8)

    local running, thread = false, nil
    local function stopSlide()
        running = false
        if thread then pcall(task.cancel, thread); thread = nil end
    end
    local function resize(sz)
        TweenService:Create(main,TweenInfo.new(0.3,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=sz}):Play()
    end
    local function playSlide()
        stopSlide(); running = true
        thread = task.spawn(function()
            frontImage.Image = ""; backImage.Image = ""; replay.Visible = false
            local frontActive = true
            while running do
                for i,id in ipairs(PHOTO_FRAMES) do
                    if not running then return end
                    local active = frontActive and frontImage or backImage
                    local other = frontActive and backImage or frontImage
                    active.Image = "rbxassetid://" .. id
                    if i < #PHOTO_FRAMES then
                        other.Image = "rbxassetid://" .. PHOTO_FRAMES[i+1]
                        task.wait(FRAME_TIME)
                        active.Image = ""
                        frontActive = not frontActive
                    else
                        task.wait(FRAME_TIME)
                        active.Image = ""
                        replay.Visible = true
                        task.wait(AFTER_LAST_DELAY)
                        replay.Visible = false
                        frontImage.Image = ""; backImage.Image = ""
                        frontActive = true
                    end
                end
            end
        end)
    end
    local function showMenu()
        stopSlide(); replay.Visible = false
        viewer.Visible = false; menu.Visible = true
        frontImage.Image = ""; backImage.Image = ""
        frontImage.ImageColor3 = Color3.new(1,1,1)
        resize(SMALL_SIZE)
    end
    local function showItem(item)
        menu.Visible = false; viewer.Visible = true; resize(BIG_SIZE)
        if item.isPhotoSlideshow then
            frontImage.ImageColor3 = Color3.new(1,1,1)
            backImage.ImageColor3 = Color3.new(1,1,1)
            playSlide()
        else
            stopSlide(); replay.Visible = false; backImage.Image = ""
            frontImage.Image = "rbxassetid://" .. item.id
            frontImage.ImageColor3 = item.filter or Color3.new(1,1,1)
        end
    end
    back.Activated:Connect(showMenu)
    for i,item in ipairs(items) do
        local b = Instance.new("TextButton")
        b.Name = "Item" .. i
        b.Size = UDim2.new(1,-8,0,44)
        b.BackgroundColor3 = config.btnColor
        b.Text = item.name
        b.TextColor3 = config.textColor
        b.Font = Enum.Font.Arial
        b.TextSize = 15
        b.TextWrapped = true
        b.BorderSizePixel = 0
        b.LayoutOrder = i
        b.Parent = menu
        makeCorner(b,8)
        b.Activated:Connect(function() showItem(item) end)
        b.MouseEnter:Connect(function() TweenService:Create(b,TweenInfo.new(.15),{BackgroundColor3=config.btnHover}):Play() end)
        b.MouseLeave:Connect(function() TweenService:Create(b,TweenInfo.new(.15),{BackgroundColor3=config.btnColor}):Play() end)
    end

    local dragging, dragInput, mousePos, framePos = false,nil,nil,nil
    titleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; mousePos = input.Position; framePos = main.Position
            input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging=false end end)
        end
    end)
    titleBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput=input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local d=input.Position-mousePos
            main.Position=UDim2.new(framePos.X.Scale,framePos.X.Offset+d.X,framePos.Y.Scale,framePos.Y.Offset+d.Y)
        end
    end)
end

-- ============================================================
-- SHAHKAR GUI NEW: exact image IDs and layout from uploaded file
-- ============================================================
local function launchNew()
    local IMAGE_IDS = {
        127671269169979,119477035309171,123155367931478,
        83393577052537,118295852241906,81189045065530,
        94633062646616,81406708529369,138274606190981
    }
    local function thumb(id)
        return ("rbxthumb://type=Asset&id=%d&w=420&h=420"):format(id)
    end
    local gui = Instance.new("ScreenGui")
    gui.Name = "ShahkarGuiNew"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 100
    gui.Parent = player:WaitForChild("PlayerGui")

    local main = Instance.new("Frame")
    main.Name = "Main"
    main.Size = UDim2.fromOffset(300,380)
    main.Position = UDim2.new(.5,-150,.5,-190)
    main.BackgroundColor3 = Color3.fromRGB(25,25,30)
    main.BorderSizePixel = 0
    main.Parent = gui
    makeCorner(main,12)
    local sizeLimit = Instance.new("UISizeConstraint")
    sizeLimit.MaxSize = Vector2.new(300,380)
    sizeLimit.Parent = main

    local titleBar = Instance.new("Frame")
    titleBar.Name = "TitleBar"
    titleBar.Size = UDim2.new(1,0,0,44)
    titleBar.BackgroundColor3 = Color3.fromRGB(35,35,44)
    titleBar.BorderSizePixel = 0
    titleBar.Parent = main
    makeCorner(titleBar,12)
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1,-50,1,0)
    title.Position = UDim2.fromOffset(12,0)
    title.BackgroundTransparency = 1
    title.Text = "Shahkar gui new"
    title.TextColor3 = Color3.new(1,1,1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 18
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = titleBar
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.fromOffset(32,32)
    closeBtn.Position = UDim2.new(1,-38,0,6)
    closeBtn.BackgroundColor3 = Color3.fromRGB(180,50,50)
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.new(1,1,1)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 16
    closeBtn.Parent = titleBar
    makeCorner(closeBtn,8)
    closeBtn.Activated:Connect(function() gui:Destroy() end)

    local menu = Instance.new("Frame")
    menu.Name = "Menu"
    menu.Size = UDim2.new(1,-20,1,-64)
    menu.Position = UDim2.fromOffset(10,54)
    menu.BackgroundTransparency = 1
    menu.Parent = main
    local grid = Instance.new("UIGridLayout")
    grid.CellSize = UDim2.new(.31,0,.31,0)
    grid.CellPadding = UDim2.new(.035,0,.035,0)
    grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
    grid.VerticalAlignment = Enum.VerticalAlignment.Center
    grid.SortOrder = Enum.SortOrder.LayoutOrder
    grid.Parent = menu

    local viewer = Instance.new("Frame")
    viewer.Name = "Viewer"
    viewer.Size = menu.Size
    viewer.Position = menu.Position
    viewer.BackgroundTransparency = 1
    viewer.Visible = false
    viewer.Parent = main
    local image = Instance.new("ImageLabel")
    image.Size = UDim2.new(1,0,1,-52)
    image.BackgroundColor3 = Color3.fromRGB(15,15,18)
    image.BorderSizePixel = 0
    image.ScaleType = Enum.ScaleType.Fit
    image.Parent = viewer
    makeCorner(image,8)
    local backBtn = Instance.new("TextButton")
    backBtn.Name = "Back"
    backBtn.Size = UDim2.new(1,0,0,44)
    backBtn.Position = UDim2.new(0,0,1,-44)
    backBtn.BackgroundColor3 = Color3.fromRGB(60,120,220)
    backBtn.Text = "Back"
    backBtn.TextColor3 = Color3.new(1,1,1)
    backBtn.Font = Enum.Font.GothamBold
    backBtn.TextSize = 18
    backBtn.Parent = viewer
    makeCorner(backBtn,8)
    local function showImage(id)
        image.Image = thumb(id); menu.Visible = false; viewer.Visible = true
    end
    local function showMenu()
        viewer.Visible = false; image.Image = ""; menu.Visible = true
    end
    backBtn.Activated:Connect(showMenu)
    for i,id in ipairs(IMAGE_IDS) do
        local b = Instance.new("TextButton")
        b.Name = "Btn" .. i
        b.LayoutOrder = i
        b.BackgroundColor3 = Color3.fromRGB(40,40,52)
        b.Text = tostring(i)
        b.TextColor3 = Color3.fromRGB(240,240,240)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 24
        b.Parent = menu
        makeCorner(b,10)
        b.Activated:Connect(function() showImage(id) end)
    end

    local dragging, dragStart, startPos, dragInput = false,nil,nil,nil
    titleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging=true; dragStart=input.Position; startPos=main.Position
            input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then dragging=false end end)
        end
    end)
    titleBar.InputChanged:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then dragInput=input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input==dragInput then
            local delta=input.Position-dragStart
            main.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
        end
    end)
end

-- ============================================================
-- BEST SHAHKAR GUI: external URL download + custom asset loading
-- ============================================================
local function launchBest()
    local urls = {
        "https://i.supaimg.com/65da458c-dab3-4a38-a2ce-57492f84fa65/e17a06d3-4d4d-4421-9e74-bbf1a7e89b22.jpg",
        "https://i.supaimg.com/65da458c-dab3-4a38-a2ce-57492f84fa65/a76b4ede-163f-45e8-a451-e5277a608007.jpg",
        "https://i.supaimg.com/65da458c-dab3-4a38-a2ce-57492f84fa65/f5f1d079-f478-4cb0-9904-0e9a6759997d.jpg",
        "https://i.supaimg.com/65da458c-dab3-4a38-a2ce-57492f84fa65/b8a34883-6ef9-4bab-ba4e-342d1bbb5a8f.jpg",
        "https://i.supaimg.com/65da458c-dab3-4a38-a2ce-57492f84fa65/f4f9ad85-c85c-421d-8ab4-4962a2feaa86.jpg",
        "https://i.supaimg.com/65da458c-dab3-4a38-a2ce-57492f84fa65/b0820e68-3f4d-457d-9b5f-c6aa28f2a0be.jpg",
        "https://i.supaimg.com/65da458c-dab3-4a38-a2ce-57492f84fa65/741938b3-30a1-419f-bc6a-c16ede598bb5.jpg",
        "https://i.supaimg.com/65da458c-dab3-4a38-a2ce-57492f84fa65/03f24ed8-d8a8-4e8c-844d-899ac9de61d9.jpg",
        "https://i.supaimg.com/65da458c-dab3-4a38-a2ce-57492f84fa65/2e7a2c03-ec34-4cbb-b707-ee4865ea6a36.webp"
    }
    local gui = Instance.new("ScreenGui")
    gui.Name = "BestShahkarGUI"
    gui.ResetOnSpawn = false
    gui.Parent = getParent()
    local main = Instance.new("Frame")
    main.Size = UDim2.fromOffset(320,340)
    main.Position = UDim2.new(.5,-160,.5,-170)
    main.BackgroundColor3 = Color3.fromRGB(18,18,24)
    main.BorderSizePixel = 0
    main.Parent = gui
    makeCorner(main,12)
    local stroke = Instance.new("UIStroke",main)
    stroke.Color = Color3.fromRGB(255,190,70)
    stroke.Thickness = 2
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1,0,0,42)
    bar.BackgroundColor3 = Color3.fromRGB(30,30,38)
    bar.BorderSizePixel = 0
    bar.Parent = main
    makeCorner(bar,12)
    local heading = Instance.new("TextLabel")
    heading.Size = UDim2.new(1,-45,1,0)
    heading.Position = UDim2.fromOffset(12,0)
    heading.BackgroundTransparency = 1
    heading.Text = "Shahkar is back"
    heading.TextColor3 = Color3.fromRGB(255,200,90)
    heading.Font = Enum.Font.GothamBold
    heading.TextSize = 17
    heading.TextXAlignment = Enum.TextXAlignment.Left
    heading.Parent = bar
    local close = Instance.new("TextButton")
    close.Size = UDim2.fromOffset(30,28)
    close.Position = UDim2.new(1,-35,0,7)
    close.Text = "X"
    close.TextColor3 = Color3.new(1,1,1)
    close.BackgroundColor3 = Color3.fromRGB(160,45,45)
    close.Parent = bar
    makeCorner(close,7)
    close.Activated:Connect(function() gui:Destroy() end)
    local menu = Instance.new("ScrollingFrame")
    menu.Size = UDim2.new(1,-20,1,-54)
    menu.Position = UDim2.fromOffset(10,48)
    menu.BackgroundTransparency = 1
    menu.BorderSizePixel = 0
    menu.ScrollBarThickness = 5
    menu.AutomaticCanvasSize = Enum.AutomaticSize.Y
    menu.CanvasSize = UDim2.new()
    menu.Parent = main
    local layout = Instance.new("UIListLayout",menu)
    layout.Padding = UDim.new(0,6)
    local viewer = Instance.new("Frame")
    viewer.Size = menu.Size
    viewer.Position = menu.Position
    viewer.BackgroundTransparency = 1
    viewer.Visible = false
    viewer.Parent = main
    local picture = Instance.new("ImageLabel")
    picture.Size = UDim2.new(1,0,1,-48)
    picture.BackgroundTransparency = 1
    picture.ScaleType = Enum.ScaleType.Fit
    picture.Parent = viewer
    local back = Instance.new("TextButton")
    back.Size = UDim2.new(1,0,0,40)
    back.Position = UDim2.new(0,0,1,-40)
    back.Text = "← Back"
    back.TextColor3 = Color3.new(1,1,1)
    back.BackgroundColor3 = Color3.fromRGB(45,45,58)
    back.Parent = viewer
    makeCorner(back,8)
    local function showMenu()
        viewer.Visible=false; picture.Image=""; menu.Visible=true
    end
    back.Activated:Connect(showMenu)
    local function showImage(index)
        menu.Visible=false; viewer.Visible=true
        local fileName = "shahkar_image_" .. index .. (index == 9 and ".webp" or ".jpg")
        task.spawn(function()
            local ok, result = pcall(function()
                if not isfile or not writefile or not getcustomasset then
                    error("Executor must support isfile, writefile and getcustomasset")
                end
                if not isfile(fileName) then
                    local response = game:HttpGet(urls[index])
                    writefile(fileName,response)
                end
                return getcustomasset(fileName)
            end)
            if ok then
                picture.Image = result
            else
                picture.Image = ""
                warn("Shahkar image load failed: " .. tostring(result))
            end
        end)
    end
    for i=1,#urls do
        local b = Instance.new("TextButton")
        b.Name = "ImageButton" .. i
        b.Size = UDim2.new(1,-8,0,38)
        b.LayoutOrder = i
        b.BackgroundColor3 = Color3.fromRGB(38,38,49)
        b.Text = "Image " .. i
        b.TextColor3 = Color3.new(1,1,1)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 15
        b.Parent = menu
        makeCorner(b,8)
        b.Activated:Connect(function() showImage(i) end)
    end
    local dragging, dragStart, startPos, dragInput = false,nil,nil,nil
    bar.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
            dragging=true; dragStart=input.Position; startPos=main.Position
            input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then dragging=false end end)
        end
    end)
    bar.InputChanged:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then dragInput=input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input==dragInput then
            local d=input.Position-dragStart
            main.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
        end
    end)
end

-- ============================================================
-- MAIN LAUNCHER
-- ============================================================
local oldLauncher = getParent():FindFirstChild("ShahkarMainLauncher")
if oldLauncher then oldLauncher:Destroy() end
local launcher = Instance.new("ScreenGui")
launcher.Name = "ShahkarMainLauncher"
launcher.ResetOnSpawn = false
launcher.DisplayOrder = 1000
launcher.Parent = getParent()

local frame = Instance.new("Frame")
frame.Name = "LauncherFrame"
frame.Size = UDim2.fromOffset(290,250)
frame.Position = UDim2.new(.5,-145,.5,-125)
frame.BackgroundColor3 = Color3.fromRGB(17,17,23)
frame.BorderSizePixel = 0
frame.Parent = launcher
makeCorner(frame,14)
local border = Instance.new("UIStroke",frame)
border.Color = Color3.fromRGB(255,190,70)
border.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-20,0,38)
title.Position = UDim2.fromOffset(10,8)
title.BackgroundTransparency = 1
title.Text = "Shahkar is back"
title.TextColor3 = Color3.fromRGB(255,200,90)
title.Font = Enum.Font.GothamBlack
title.TextSize = 22
title.Parent = frame
local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1,-20,0,22)
subtitle.Position = UDim2.fromOffset(10,43)
subtitle.BackgroundTransparency = 1
subtitle.Text = "روبلاکس بترس"
subtitle.TextColor3 = Color3.fromRGB(230,230,230)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 14
subtitle.Parent = frame

local function launcherButton(text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-28,0,42)
    b.Position = UDim2.fromOffset(14,y)
    b.BackgroundColor3 = Color3.fromRGB(38,38,49)
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 15
    b.AutoButtonColor = true
    b.Parent = frame
    makeCorner(b,9)
    b.Activated:Connect(function()
        launcher:Destroy()
        local ok,err = pcall(callback)
        if not ok then warn("Shahkar GUI launch error: " .. tostring(err)) end
    end)
end
launcherButton("Old shahkar gui",76,launchOld)
launcherButton("Shahkar gui new",126,launchNew)
launcherButton("Best shahkar gui",176,launchBest)

-- Launcher drag (touch + mouse)
local dragging, dragStart, startPos, dragInput = false,nil,nil,nil
frame.InputBegan:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
        dragging=true; dragStart=input.Position; startPos=frame.Position
        input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then dragging=false end end)
    end
end)
frame.InputChanged:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then dragInput=input end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input==dragInput then
        local d=input.Position-dragStart
        frame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
    end
end)

print("Shahkar launcher loaded successfully")
