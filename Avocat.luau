-- ----------------------------------------------------
-- Dеobfuѕсаtеԁ Wіtһ LеаκD
-- https://leakd.fr
-- ----------------------------------------------------

local players, tweenService, userInputService, runService, workspaceService, replicatedStorage,
  teleportService, httpService, lighting, replicatedFirst, starterPack, starterPlayer,
  starterGui, virtualInputManager, localPlayer, currentCamera, getMouse, jsonDecode2, avocatHub,
  v2, v3, circle, list, list2, frame4, frame5, map3, scrollingFrame2, textButton2, textLabel2,
  textButton3, textButton4, textLabel3, textButton5, textLabel4, textButton6, textLabel5,
  instance17, instance20, instance21, instance22, scrollingFrame3, textButton8, textButton9,
  textButton10, textLabel6, textButton11, textButton12, textButton13, textButton14,
  textButton15, textButton16, textButton17, textButton18, frame6, instance25, instance27,
  textButton19, textButton20, textButton21, textButton22, textButton23, textButton24, frame7,
  instance29, instance31, scrollingFrame5, textButton27, textButton28, textButton29,
  textLabel10, textLabel11, instance35, instance36, v24, instance38, parent6, textButton30,
  instance40, scrollingFrame6, textButton31, scrollingFrame7, instance46, instance48, v62,
  flag10, v87, v89

do
  players = game:GetService("Players")
  tweenService = game:GetService("TweenService")
  userInputService = game:GetService("UserInputService")
  local coreGui = game:GetService("CoreGui")
  runService = game:GetService("RunService")
  workspaceService = game:GetService("Workspace")
  replicatedStorage = game:GetService("ReplicatedStorage")
  teleportService = game:GetService("TeleportService")
  httpService = game:GetService("HttpService")
  lighting = game:GetService("Lighting")
  replicatedFirst = game:GetService("ReplicatedFirst")
  starterPack = game:GetService("StarterPack")
end

starterPlayer = game:GetService("StarterPlayer")
starterGui = game:GetService("StarterGui")
virtualInputManager = game:GetService("VirtualInputManager")
localPlayer = players.LocalPlayer
currentCamera = workspaceService.CurrentCamera
getMouse = localPlayer:GetMouse()

pcall(function() settings().Physics.AllowSleep = false end)

pcall(function()
  settings().Physics.PhysicsEnvironmentalThrottle = Enum.EnviromentalPhysicsThrottle.Disabled
end)

local map = {
  toggleKey = "RightShift",
  flyKey = "F5",
  noclipKey = "N",
  freecamKey = "F6",
  godKey = "G",
  espKey = "",
  touchFlingKey = "T",
  flingAllKey = "",
  infJumpKey = "",
  antiVoidKey = "",
  fullbrightKey = "",
  noFogKey = "",
  antiAfkKey = "",
  antiSlowKey = "",
  autoload = false,
}

local function getJsonDecode()
  local v1 = 0
  local jsonDecode

  while true do
    if v1 == 1 then
      if not jsonDecode then
        jsonDecode = {}
      end

      for key, value in pairs(map) do
        if jsonDecode[key] == nil then
          jsonDecode[key] = value
        end
      end

      v1 = 2
    end

    if v1 == 2 then
      return jsonDecode
    elseif v1 == 0 then
      jsonDecode = nil

      pcall(function()
        if readfile then
          jsonDecode = httpService:JSONDecode(readfile("AvocatHubCFG.json"))
        end
      end)

      v1 = 1
    end
  end
end

local function f1(p1)
  pcall(function()
    if writefile then
      writefile("AvocatHubCFG.json", httpService:JSONEncode(p1))
    end
  end)
end

jsonDecode2 = getJsonDecode()

avocatHub = Instance.new("ScreenGui")
avocatHub.Name = "AvocatHub"
avocatHub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
avocatHub.ResetOnSpawn = false
avocatHub.Parent = localPlayer:WaitForChild("PlayerGui")

v2 = {
  Bg = Color3.fromRGB(10, 10, 10),
  Bg2 = Color3.fromRGB(18, 18, 18),
  Bg3 = Color3.fromRGB(28, 28, 28),
  Ac = Color3.fromRGB(48, 48, 48),
  AcH = Color3.fromRGB(62, 62, 62),
  AcL = Color3.fromRGB(35, 35, 35),
  W = Color3.fromRGB(255, 255, 255),
  D = Color3.fromRGB(130, 130, 130),
  R = Color3.fromRGB(160, 35, 35),
  RH = Color3.fromRGB(200, 50, 50),
}

v3 = {
  on = false,
  fov = 150,
  showFov = true,
  smooth = false,
  smoothV = 0.15,
  pred = false,
  predV = 0.165,
  team = false,
  wall = false,
  tgtP = true,
  tgtN = false,
}

pcall(function()
  circle = Drawing.new("Circle")
  circle.Radius = 150
  circle.Color = v2.W
  circle.Thickness = 1.5
  circle.Filled = false
  circle.Visible = false
end)

local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude

local function f2(position, position2)
  local v4 = 0
  local raycast

  while true do
    if v4 == 0 then
      raycastParams.FilterDescendantsInstances = { localPlayer.Character or {} }
      raycast = workspaceService:Raycast(position, position2 - position, raycastParams)
      v4 = 1
    end

    if v4 == 1 then
      return not raycast or raycast.Distance >= (position2 - position).Magnitude * 0.95
    end
  end
end

local function getCharacter()
  return localPlayer.Character
end

local function getHumanoidRootPart()
  while true do
    local character = getCharacter()
    return character and character:FindFirstChild("HumanoidRootPart")
  end
end

local function addCorner(p2, p3)
  Instance.new("UICorner", p2).CornerRadius = UDim.new(0, p3 or 6)
end

local function f3(instance, backgroundColor3, backgroundColor32)
  instance.MouseEnter:Connect(function()
    tweenService:Create(instance, TweenInfo.new(0.08), {
      BackgroundColor3 = backgroundColor32,
    }):Play()
  end)

  instance.MouseLeave:Connect(function()
    tweenService:Create(instance, TweenInfo.new(0.08), {
      BackgroundColor3 = backgroundColor3,
    }):Play()
  end)
end

local function getHumanoid()
  while true do
    local character2 = getCharacter()
    return character2 and character2:FindFirstChildOfClass("Humanoid")
  end
end

local function makeTextButton(instance2, text, backgroundColor33)
  local v5 = 0
  local textButton

  while true do
    if v5 == 2 then
      textButton.TextSize = 11
      textButton.AutoButtonColor = false
      textButton.Text = text

      v5 = 3
    end

    if 3 == v5 then
      textButton.Parent = instance2
      addCorner(textButton)
      return textButton
    end

    if v5 == 1 then
      textButton.Size = UDim2.new(1, 0, 0, 28)
      textButton.Font = Enum.Font.Gotham
      textButton.TextColor3 = v2.W

      v5 = 2
    end

    if v5 == 0 then
      textButton = Instance.new("TextButton")
      textButton.BackgroundColor3 = backgroundColor33 or v2.Ac
      textButton.BorderSizePixel = 0

      v5 = 1
    end
  end
end

local function makeTextLabel(parent, text2, layoutOrder)
  local v6 = 0
  local textLabel

  while true do
    if v6 == 2 then
      textLabel.Font = Enum.Font.GothamBold
      textLabel.TextColor3 = v2.D
      v6 = 3
    end

    if v6 == 1 then
      textLabel.BackgroundTransparency = 1
      textLabel.Size = UDim2.new(1, 0, 0, 18)
      v6 = 2
    end

    if v6 == 0 then
      textLabel = Instance.new("TextLabel")
      textLabel.Parent = parent
      v6 = 1
    end

    if v6 == 4 then
      textLabel.Text = "  " .. text2
      textLabel.LayoutOrder = layoutOrder
      break
    elseif v6 == 3 then
      textLabel.TextSize = 10
      textLabel.TextXAlignment = Enum.TextXAlignment.Left
      v6 = 4
    end
  end
end

local function makeScrollingFrame(parent2, udim, udim2)
  local v7 = 0
  local instance3, scrollingFrame, instance4

  while true do
    if v7 == 1 then
      scrollingFrame.BackgroundColor3 = v2.Bg2
      scrollingFrame.BorderSizePixel = 0
      scrollingFrame.Position = udim

      v7 = 2
    end

    if v7 == 6 then
      instance4.Padding = UDim.new(0, 2)

      instance4:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, instance4.AbsoluteContentSize.Y + 8)
      end)

      return scrollingFrame
    end

    if v7 == 0 then
      scrollingFrame = Instance.new("ScrollingFrame")
      scrollingFrame.Parent = parent2
      scrollingFrame.Active = true

      v7 = 1
    end

    if v7 == 3 then
      scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
      addCorner(scrollingFrame, 8)
      instance3 = Instance.new("UIPadding", scrollingFrame)
      v7 = 4
    end

    if v7 == 4 then
      instance3.PaddingTop = UDim.new(0, 4)
      instance3.PaddingBottom = UDim.new(0, 4)
      instance3.PaddingLeft = UDim.new(0, 4)

      v7 = 5
    end

    if v7 == 2 then
      scrollingFrame.Size = udim2
      scrollingFrame.ScrollBarThickness = 3
      scrollingFrame.ScrollBarImageColor3 = v2.Ac

      v7 = 3
    end

    if v7 == 5 then
      instance3.PaddingRight = UDim.new(0, 4)

      instance4 = Instance.new("UIListLayout", scrollingFrame)
      instance4.SortOrder = Enum.SortOrder.LayoutOrder

      v7 = 6
    end
  end
end

list = {}
list2 = {}

local function makeTextButton2(parent3, text3, layoutOrder2, key2)
  local frame = Instance.new("Frame")
  frame.Parent = parent3
  frame.BackgroundColor3 = v2.Bg
  frame.BorderSizePixel = 0
  frame.Size = UDim2.new(1, 0, 0, 26)
  frame.LayoutOrder = layoutOrder2

  addCorner(frame)

  local instance5 = Instance.new("TextLabel", frame)
  instance5.BackgroundTransparency = 1
  instance5.Position = UDim2.new(0, 8, 0, 0)
  instance5.Size = UDim2.new(1, -100, 1, 0)
  instance5.Font = Enum.Font.Gotham
  instance5.TextColor3 = v2.W
  instance5.TextSize = 11
  instance5.TextXAlignment = Enum.TextXAlignment.Left
  instance5.Text = text3

  local instance6 = Instance.new("TextLabel", frame)
  instance6.BackgroundTransparency = 1
  instance6.Position = UDim2.new(1, -96, 0, 0)
  instance6.Size = UDim2.new(0, 46, 1, 0)
  instance6.Font = Enum.Font.Gotham
  instance6.TextColor3 = v2.D
  instance6.TextSize = 8
  instance6.TextXAlignment = Enum.TextXAlignment.Right

  local v8 = key2 and jsonDecode2[key2] or ""
  instance6.Text = v8 ~= "" and "[" .. v8 .. "]" or ""

  local instance7 = Instance.new("TextButton", frame)
  instance7.BackgroundColor3 = v2.Bg2
  instance7.BorderSizePixel = 0
  instance7.Position = UDim2.new(1, -44, 0, 3)
  instance7.Size = UDim2.new(0, 36, 0, 20)
  instance7.Font = Enum.Font.GothamBold
  instance7.TextColor3 = v2.D
  instance7.TextSize = 9
  instance7.Text = "OFF"
  instance7.AutoButtonColor = false

  addCorner(instance7, 4)
  local flag = false
  local v9

  local function f4()
    local v10 = 0

    while true do
      if v10 == 2 then
        if v9 then
          v9(flag)
        end

        break
      end

      if v10 == 1 then
        tweenService:Create(instance7, TweenInfo.new(0.12), {
          BackgroundColor3 = flag and v2.Ac or v2.Bg2,
        }):Play()

        instance7.TextColor3 = flag and v2.W or v2.D
        v10 = 2
      end

      if v10 == 0 then
        flag = not flag
        instance7.Text = flag and "ON" or "OFF"
        v10 = 1
      end
    end
  end

  instance7.MouseButton1Click:Connect(f4)

  local v11 = {
    set = function(p4)
      if p4 ~= flag then
        f4()
      end
    end,
    get = function() return flag end,
    on = function(p5) v9 = p5 end,
    toggle = f4,
    cfgKey = key2,
    updateKeyLabel = function()
      do
        local v12 = key2 and jsonDecode2[key2] or ""
        instance6.Text = v12 ~= "" and "[" .. v12 .. "]" or ""
      end
    end,
  }

  table.insert(list2, v11)
  return v11
end

local function makeFrame(parent4, layoutOrder3)
  local v13 = 0
  local frame2

  while true do
    if v13 == 1 then
      frame2.BackgroundColor3 = v2.Ac
      frame2.BorderSizePixel = 0
      v13 = 2
    end

    if 2 == v13 then
      frame2.Size = UDim2.new(1, 0, 0, 1)
      frame2.LayoutOrder = layoutOrder3
      break
    elseif v13 == 0 then
      frame2 = Instance.new("Frame")
      frame2.Parent = parent4
      v13 = 1
    end
  end
end

local function makeTextLabel2(parent5, text4, p6, max, text5, layoutOrder4)
  local frame3 = Instance.new("Frame")
  frame3.Parent = parent5
  frame3.BackgroundColor3 = v2.Bg
  frame3.BorderSizePixel = 0
  frame3.Size = UDim2.new(1, 0, 0, 34)
  frame3.LayoutOrder = layoutOrder4

  addCorner(frame3)

  local instance8 = Instance.new("TextLabel", frame3)
  instance8.BackgroundTransparency = 1
  instance8.Position = UDim2.new(0, 8, 0, 0)
  instance8.Size = UDim2.new(1, -16, 0, 16)
  instance8.Font = Enum.Font.Gotham
  instance8.TextColor3 = v2.D
  instance8.TextSize = 10
  instance8.TextXAlignment = Enum.TextXAlignment.Left
  instance8.Text = text4 .. ": " .. text5

  local instance9 = Instance.new("Frame", frame3)
  instance9.BackgroundColor3 = v2.Bg2
  instance9.BorderSizePixel = 0
  instance9.Position = UDim2.new(0, 8, 0, 19)
  instance9.Size = UDim2.new(1, -16, 0, 10)

  addCorner(instance9, 4)

  local instance10 = Instance.new("Frame", instance9)
  instance10.BackgroundColor3 = v2.Ac
  instance10.BorderSizePixel = 0
  instance10.Size = UDim2.new(math.clamp((text5 - p6) / (max - p6), 0, 1), 0, 1, 0)

  addCorner(instance10, 4)

  local v14 = {
    bg = instance9,
    fill = instance10,
    label = instance8,
    name = text4,
    min = p6,
    max = max,
    val = text5,
    dragging = false,
    cb = nil,
  }

  instance9.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
      or input.UserInputType == Enum.UserInputType.Touch then
      v14.dragging = true
    end
  end)

  table.insert(list, v14)
  return v14
end

frame4 = Instance.new("Frame")
frame4.Parent = avocatHub
frame4.Active = true
frame4.BackgroundColor3 = v2.Bg
frame4.BorderSizePixel = 0
frame4.AnchorPoint = Vector2.new(0.5, 0.5)
frame4.Position = UDim2.new(0.5, 0, 0.5, 0)
frame4.Size = UDim2.new(0, 0, 0, 0)
frame4.ClipsDescendants = true

addCorner(frame4, 10)
Instance.new("UIStroke", frame4).Color = v2.Ac

tweenService:Create(frame4, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
  Size = UDim2.new(0, 380, 0, 470),
}):Play()

do
  task.wait(0.3)

  frame5 = Instance.new("Frame")
  frame5.Parent = frame4
  frame5.BackgroundColor3 = v2.Bg2
  frame5.BorderSizePixel = 0
  frame5.Size = UDim2.new(1, 0, 0, 30)

  addCorner(frame5, 10)

  local instance11 = Instance.new("TextLabel", frame5)
  instance11.BackgroundTransparency = 1
  instance11.Position = UDim2.new(0, 10, 0, 0)
  instance11.Size = UDim2.new(0.6, 0, 1, 0)
  instance11.Font = Enum.Font.GothamBold
  instance11.Text = "Avocat Hub"
  instance11.TextColor3 = v2.W
  instance11.TextSize = 13
  instance11.TextXAlignment = Enum.TextXAlignment.Left
end

do
  local instance12 = Instance.new("TextButton", frame5)
  instance12.BackgroundColor3 = v2.Bg2
  instance12.BorderSizePixel = 0
  instance12.Position = UDim2.new(1, -28, 0, 0)
  instance12.Size = UDim2.new(0, 28, 0, 30)
  instance12.Font = Enum.Font.GothamBold
  instance12.Text = "X"
  instance12.TextColor3 = v2.D
  instance12.TextSize = 11
  instance12.AutoButtonColor = false

  addCorner(instance12, 6)

  instance12.MouseButton1Click:Connect(function()
    local v15 = 0

    while true do
      if 0 == v15 then
        tweenService:Create(frame4, TweenInfo.new(
          0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In
        ), { Size = UDim2.new(0, 0, 0, 0) }):Play()

        task.wait(0.35)
        v15 = 1
      end

      if v15 == 1 then
        avocatHub:Destroy()
        break
      end
    end
  end)

  f3(instance12, v2.Bg2, v2.R)
end

do
  local instance13 = Instance.new("TextButton", frame5)
  instance13.BackgroundColor3 = v2.Bg2
  instance13.BorderSizePixel = 0
  instance13.Position = UDim2.new(1, -52, 0, 0)
  instance13.Size = UDim2.new(0, 24, 0, 30)
  instance13.Font = Enum.Font.GothamBold
  instance13.Text = "-"
  instance13.TextColor3 = v2.D
  instance13.TextSize = 14
  instance13.AutoButtonColor = false

  local flag2 = false

  instance13.MouseButton1Click:Connect(function()
    flag2 = not flag2

    tweenService:Create(frame4, TweenInfo.new(0.15), {
      Size = flag2 and UDim2.new(0, 380, 0, 30) or UDim2.new(0, 380, 0, 470),
    }):Play()

    instance13.Text = flag2 and "+" or "-"
  end)
end

local list3 = { "Move", "Combat", "Players", "Tools", "Ext", "Config" }
local map2 = {}

do
  map3 = {}

  local instance14 = Instance.new("Frame", frame4)
  instance14.BackgroundTransparency = 1
  instance14.Position = UDim2.new(0, 4, 0, 33)
  instance14.Size = UDim2.new(1, -8, 0, 22)

  for index, value2 in ipairs(list3) do
    local instance15
    local v16 = 0

    while true do
      if v16 == 3 then
        instance15.AutoButtonColor = false
        addCorner(instance15)
        map2[value2] = instance15
        break
      end

      if v16 == 0 then
        instance15 = Instance.new("TextButton", instance14)
        instance15.BackgroundColor3 = index == 1 and v2.Ac or v2.Bg2
        instance15.BorderSizePixel = 0

        v16 = 1
      end

      if v16 == 2 then
        instance15.Text = value2
        instance15.TextColor3 = index == 1 and v2.W or v2.D
        instance15.TextSize = 9

        v16 = 3
      end

      if v16 == 1 then
        instance15.Position = UDim2.new((index - 1) / #list3, 1, 0, 0)
        instance15.Size = UDim2.new(1 / #list3, -2, 1, 0)
        instance15.Font = Enum.Font.GothamBold

        v16 = 2
      end
    end
  end
end

local function f5(p7)
  for key3, value3 in pairs(map2) do
    local v17 = 0
    local v18

    while true do
      if v17 == 1 then
        value3.TextColor3 = v18 and v2.W or v2.D
        break
      elseif 0 == v17 then
        v18 = key3 == p7

        tweenService:Create(value3, TweenInfo.new(0.12), {
          BackgroundColor3 = v18 and v2.Ac or v2.Bg2,
        }):Play()

        v17 = 1
      end
    end
  end

  for key4, value4 in pairs(map3) do
    value4.Visible = key4 == p7
  end
end

do
  for key5, value5 in pairs(map2) do
    value5.MouseButton1Click:Connect(function() f5(key5) end)
  end

  local flag3 = false
  local inputBegan = frame4.InputBegan
  local position3, position4

  inputBegan:Connect(function(p8)
    if p8.UserInputType == Enum.UserInputType.MouseButton1
      or p8.UserInputType == Enum.UserInputType.Touch then
      flag3 = true
      position3 = p8.Position
      position4 = frame4.Position

      p8.Changed:Connect(function()
        if p8.UserInputState == Enum.UserInputState.End then
          flag3 = false
        end
      end)
    end
  end)

  userInputService.InputChanged:Connect(function(input2)
    if flag3
      and (input2.UserInputType == Enum.UserInputType.MouseMovement
        or input2.UserInputType == Enum.UserInputType.Touch) then
      do
        local v19 = input2.Position - position3

        frame4.Position = UDim2.new(
          position4.X.Scale, position4.X.Offset + v19.X, position4.Y.Scale,
          position4.Y.Offset + v19.Y
        )
      end
    end
  end)

  local instance16 = Instance.new("Frame", frame4)
  instance16.BackgroundTransparency = 1
  instance16.Position = UDim2.new(0, 0, 0, 58)
  instance16.Size = UDim2.new(1, 0, 1, -58)
  instance16.Visible = true

  map3.Move = instance16

  scrollingFrame2 = makeScrollingFrame(
    instance16, UDim2.new(0, 4, 0, 0), UDim2.new(1, -8, 1, -4)
  )
end

makeTextLabel(scrollingFrame2, "MOVEMENT", 1)
textButton2 = makeTextButton2(scrollingFrame2, "Fly", 2, "flyKey")
textLabel2 = makeTextLabel2(scrollingFrame2, "Fly Speed", 10, 300, 80, 3)
textButton3 = makeTextButton2(scrollingFrame2, "Noclip", 4, "noclipKey")
textButton4 = makeTextButton2(scrollingFrame2, "Infinite Jump", 5, "infJumpKey")
textLabel3 = makeTextLabel2(scrollingFrame2, "WalkSpeed", 16, 500, 16, 6)
textButton5 = makeTextButton2(scrollingFrame2, "Spin", 7)
textLabel4 = makeTextLabel2(scrollingFrame2, "Spin Speed", 1, 100, 20, 8)
makeFrame(scrollingFrame2, 9)
makeTextLabel(scrollingFrame2, "CAMERA", 10)
textButton6 = makeTextButton2(scrollingFrame2, "Freecam", 11, "freecamKey")
textLabel5 = makeTextLabel2(scrollingFrame2, "FOV", 70, 120, 70, 12)

do
  makeFrame(scrollingFrame2, 13)
  makeTextLabel(scrollingFrame2, "TELEPORT", 14)

  instance17 = Instance.new("Frame", scrollingFrame2)
  instance17.BackgroundColor3 = v2.Bg
  instance17.BorderSizePixel = 0
  instance17.Size = UDim2.new(1, 0, 0, 56)
  instance17.LayoutOrder = 15

  addCorner(instance17)

  local instance18 = Instance.new("UIPadding", instance17)
  instance18.PaddingLeft = UDim.new(0, 6)
  instance18.PaddingRight = UDim.new(0, 6)
  instance18.PaddingTop = UDim.new(0, 4)
end

do
  local instance19 = Instance.new("TextLabel", instance17)
  instance19.BackgroundTransparency = 1
  instance19.Size = UDim2.new(1, 0, 0, 14)
  instance19.Font = Enum.Font.Gotham
  instance19.TextColor3 = v2.D
  instance19.TextSize = 9
  instance19.TextXAlignment = Enum.TextXAlignment.Left
  instance19.Text = "Coordinates X Y Z"

  instance20 = Instance.new("TextBox", instance17)
  instance20.BackgroundColor3 = v2.Bg2
  instance20.BorderSizePixel = 0
  instance20.Position = UDim2.new(0, 0, 0, 18)
end

instance20.Size = UDim2.new(0.25, -4, 0, 26)
instance20.Font = Enum.Font.Gotham
instance20.PlaceholderText = "X"
instance20.PlaceholderColor3 = v2.D
instance20.Text = ""
instance20.TextColor3 = v2.W
instance20.TextSize = 11

addCorner(instance20, 4)

instance21 = Instance.new("TextBox", instance17)
instance21.BackgroundColor3 = v2.Bg2
instance21.BorderSizePixel = 0
instance21.Position = UDim2.new(0.25, 2, 0, 18)
instance21.Size = UDim2.new(0.25, -4, 0, 26)
instance21.Font = Enum.Font.Gotham
instance21.PlaceholderText = "Y"
instance21.PlaceholderColor3 = v2.D
instance21.Text = ""
instance21.TextColor3 = v2.W
instance21.TextSize = 11

addCorner(instance21, 4)

instance22 = Instance.new("TextBox", instance17)
instance22.BackgroundColor3 = v2.Bg2
instance22.BorderSizePixel = 0
instance22.Position = UDim2.new(0.5, 2, 0, 18)

do
  instance22.Size = UDim2.new(0.25, -4, 0, 26)
  instance22.Font = Enum.Font.Gotham
  instance22.PlaceholderText = "Z"
  instance22.PlaceholderColor3 = v2.D
  instance22.Text = ""
  instance22.TextColor3 = v2.W
  instance22.TextSize = 11

  addCorner(instance22, 4)

  local instance23 = Instance.new("TextButton", instance17)
  instance23.BackgroundColor3 = v2.Ac
  instance23.BorderSizePixel = 0
  instance23.Position = UDim2.new(0.75, 2, 0, 18)
  instance23.Size = UDim2.new(0.25, -2, 0, 26)
  instance23.Font = Enum.Font.GothamBold
  instance23.Text = "TP"
  instance23.TextColor3 = v2.W
  instance23.TextSize = 11
  instance23.AutoButtonColor = false

  addCorner(instance23, 4)
  f3(instance23, v2.Ac, v2.AcH)

  instance23.MouseButton1Click:Connect(function()
    pcall(function()
      local humanoidRootPart = getHumanoidRootPart()

      if humanoidRootPart then
        humanoidRootPart.CFrame = CFrame.new(
          tonumber(instance20.Text) or 0, tonumber(instance21.Text) or 0,
          tonumber(instance22.Text) or 0
        )
      end
    end)
  end)
end

do
  local textButton7 = makeTextButton(scrollingFrame2, "Copy Position", v2.Bg)
  textButton7.LayoutOrder = 16
  textButton7.Font = Enum.Font.Gotham
  textButton7.TextSize = 10

  f3(textButton7, v2.Bg, v2.Ac)

  textButton7.MouseButton1Click:Connect(function()
    pcall(function()
      do
        local humanoidRootPart2 = getHumanoidRootPart()

        if humanoidRootPart2 then
          local position5 = humanoidRootPart2.Position
          instance20.Text = tostring(math.floor(position5.X))
          instance21.Text = tostring(math.floor(position5.Y))
          instance22.Text = tostring(math.floor(position5.Z))
        end
      end
    end)
  end)

  local instance24 = Instance.new("Frame", frame4)
  instance24.BackgroundTransparency = 1
  instance24.Position = UDim2.new(0, 0, 0, 58)
  instance24.Size = UDim2.new(1, 0, 1, -58)
  instance24.Visible = false

  map3.Combat = instance24

  scrollingFrame3 = makeScrollingFrame(
    instance24, UDim2.new(0, 4, 0, 0), UDim2.new(1, -8, 1, -4)
  )
end

makeTextLabel(scrollingFrame3, "DEFENSE", 1)
textButton8 = makeTextButton2(scrollingFrame3, "God Mode", 2, "godKey")
textButton9 = makeTextButton2(scrollingFrame3, "Anti Void", 3, "antiVoidKey")
makeFrame(scrollingFrame3, 4)
makeTextLabel(scrollingFrame3, "HITBOX", 5)
textButton10 = makeTextButton2(scrollingFrame3, "Hitbox Expander", 6)
textLabel6 = makeTextLabel2(scrollingFrame3, "Hitbox Size", 1, 50, 5, 7)

do
  local customBoxFrame = Instance.new("Frame", scrollingFrame3)
  customBoxFrame.BackgroundColor3 = v2.Bg
  customBoxFrame.BorderSizePixel = 0
  customBoxFrame.Size = UDim2.new(1, 0, 0, 28)
  customBoxFrame.LayoutOrder = 8
  addCorner(customBoxFrame)

  local customBox = Instance.new("TextBox", customBoxFrame)
  customBox.BackgroundColor3 = v2.Bg2
  customBox.BorderSizePixel = 0
  customBox.Position = UDim2.new(0, 6, 0, 3)
  customBox.Size = UDim2.new(0.7, -8, 0, 22)
  customBox.Font = Enum.Font.Gotham
  customBox.PlaceholderText = "Custom size (e.g. 100)..."
  customBox.PlaceholderColor3 = v2.D
  customBox.Text = ""
  customBox.TextColor3 = v2.W
  customBox.TextSize = 10
  customBox.ClearTextOnFocus = false
  addCorner(customBox, 4)

  local applyBtn = Instance.new("TextButton", customBoxFrame)
  applyBtn.BackgroundColor3 = v2.Ac
  applyBtn.BorderSizePixel = 0
  applyBtn.Position = UDim2.new(0.7, 2, 0, 3)
  applyBtn.Size = UDim2.new(0.3, -8, 0, 22)
  applyBtn.Font = Enum.Font.GothamBold
  applyBtn.Text = "Set"
  applyBtn.TextColor3 = v2.W
  applyBtn.TextSize = 10
  applyBtn.AutoButtonColor = false
  addCorner(applyBtn, 4)
  f3(applyBtn, v2.Ac, v2.AcH)

  local function applyCustomHitboxSize()
    local num = tonumber(customBox.Text)
    if num and num > 0 then
      textLabel6.val = num
      textLabel6.label.Text = textLabel6.name .. ": " .. tostring(num)
      local ratio = math.clamp((num - textLabel6.min) / (textLabel6.max - textLabel6.min), 0, 1)
      textLabel6.fill.Size = UDim2.new(ratio, 0, 1, 0)
    end
  end

  applyBtn.MouseButton1Click:Connect(applyCustomHitboxSize)
  customBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
      applyCustomHitboxSize()
    end
  end)
end

makeFrame(scrollingFrame3, 9)
makeTextLabel(scrollingFrame3, "AIM & CLICK", 10)

textButton11 = makeTextButton(scrollingFrame3, "Aimbot Settings", v2.Bg)
textButton11.LayoutOrder = 11
textButton11.Font = Enum.Font.GothamBold

f3(textButton11, v2.Bg, v2.Ac)

textButton12 = makeTextButton(scrollingFrame3, "AutoClick Settings", v2.Bg)
textButton12.LayoutOrder = 12
textButton12.Font = Enum.Font.GothamBold

f3(textButton12, v2.Bg, v2.Ac)
makeFrame(scrollingFrame3, 13)
makeTextLabel(scrollingFrame3, "VISUALS", 14)
textButton13 = makeTextButton2(scrollingFrame3, "ESP", 15, "espKey")
textButton14 = makeTextButton2(scrollingFrame3, "Fullbright", 16, "fullbrightKey")
textButton15 = makeTextButton2(scrollingFrame3, "No Fog", 17, "noFogKey")
makeFrame(scrollingFrame3, 18)
makeTextLabel(scrollingFrame3, "AC BYPASS", 19)
textButton16 = makeTextButton2(scrollingFrame3, "AC Bypass", 20)
makeFrame(scrollingFrame3, 21)
makeTextLabel(scrollingFrame3, "MISC", 22)
textButton17 = makeTextButton2(scrollingFrame3, "Anti AFK", 23, "antiAfkKey")
textButton18 = makeTextButton2(scrollingFrame3, "Anti Slowdown", 24, "antiSlowKey")

frame6 = Instance.new("Frame")
frame6.Parent = avocatHub
frame6.BackgroundColor3 = v2.Bg
frame6.BorderSizePixel = 0
frame6.AnchorPoint = Vector2.new(0.5, 0.5)
frame6.Position = UDim2.new(0.5, 200, 0.5, -60)
frame6.Size = UDim2.new(0, 0, 0, 0)

do
  frame6.ClipsDescendants = true
  frame6.Visible = false
  frame6.Active = true

  addCorner(frame6, 10)
  Instance.new("UIStroke", frame6).Color = v2.Ac

  instance25 = Instance.new("Frame", frame6)
  instance25.BackgroundColor3 = v2.Bg2
  instance25.BorderSizePixel = 0
  instance25.Size = UDim2.new(1, 0, 0, 28)

  addCorner(instance25, 10)

  local instance26 = Instance.new("TextLabel", instance25)
  instance26.BackgroundTransparency = 1
  instance26.Position = UDim2.new(0, 10, 0, 0)
  instance26.Size = UDim2.new(1, -40, 1, 0)
  instance26.Font = Enum.Font.GothamBold
  instance26.Text = "Aimbot Settings"
  instance26.TextColor3 = v2.W
  instance26.TextSize = 11
  instance26.TextXAlignment = Enum.TextXAlignment.Left
end

instance27 = Instance.new("TextButton", instance25)
instance27.BackgroundColor3 = v2.Bg2
instance27.BorderSizePixel = 0
instance27.Position = UDim2.new(1, -26, 0, 0)
instance27.Size = UDim2.new(0, 26, 0, 28)
instance27.Font = Enum.Font.GothamBold
instance27.Text = "X"
instance27.TextColor3 = v2.D
instance27.TextSize = 10
instance27.AutoButtonColor = false

addCorner(instance27, 6)
f3(instance27, v2.Bg2, v2.R)

do
  local scrollingFrame4 = makeScrollingFrame(
    frame6, UDim2.new(0, 4, 0, 32), UDim2.new(1, -8, 1, -36)
  )

  textButton19 = makeTextButton2(scrollingFrame4, "Aimbot", 1)
  textButton20 = makeTextButton2(scrollingFrame4, "Show FOV Circle", 2)
  textButton21 = makeTextButton2(scrollingFrame4, "Smoothing", 3)
  textButton22 = makeTextButton2(scrollingFrame4, "Prediction", 4)
  textButton23 = makeTextButton2(scrollingFrame4, "Team Check", 5)
  textButton24 = makeTextButton2(scrollingFrame4, "Wall Check", 6)
  makeFrame(scrollingFrame4, 7)
  makeTextLabel(scrollingFrame4, "TARGETING", 8)
  local textButton25 = makeTextButton2(scrollingFrame4, "Target Players", 9)
  local textButton26 = makeTextButton2(scrollingFrame4, "Target NPCs", 10)
  makeFrame(scrollingFrame4, 11)
  makeTextLabel(scrollingFrame4, "VALUES", 12)
  local textLabel7 = makeTextLabel2(scrollingFrame4, "FOV", 10, 800, 150, 13)
  local textLabel8 = makeTextLabel2(scrollingFrame4, "Smoothing", 1, 100, 15, 14)
  local textLabel9 = makeTextLabel2(scrollingFrame4, "Prediction", 1, 100, 16, 15)

  local instance28 = Instance.new("TextLabel", scrollingFrame4)
  instance28.BackgroundColor3 = v2.Bg
  instance28.Size = UDim2.new(1, 0, 0, 20)
  instance28.LayoutOrder = 16
  instance28.Font = Enum.Font.Gotham
  instance28.TextColor3 = v2.D
  instance28.TextSize = 9
  instance28.Text = "  Right click = aim nearest head"
  instance28.TextXAlignment = Enum.TextXAlignment.Left

  addCorner(instance28)
  textButton25.set(true)

  textButton19.on(function(on)
    v3.on = on

    if circle then
      pcall(function() circle.Visible = v3.showFov and on end)
    end
  end)

  textButton20.on(function(showFov)
    v3.showFov = showFov

    if circle then
      pcall(function() circle.Visible = showFov and v3.on end)
    end
  end)

  textButton21.on(function(smooth) v3.smooth = smooth end)
  textButton22.on(function(pred) v3.pred = pred end)
  textButton23.on(function(team) v3.team = team end)
  textButton24.on(function(wall) v3.wall = wall end)
  textButton25.on(function(tgtP) v3.tgtP = tgtP end)
  textButton26.on(function(tgtN) v3.tgtN = tgtN end)

  function textLabel7.cb(p9)
    v3.fov = p9

    if circle then
      pcall(function() circle.Radius = p9 end)
    end
  end

  function textLabel8.cb(p10)
    v3.smoothV = p10 / 100
  end

  function textLabel9.cb(p11)
    v3.predV = p11 / 100
  end
end

do
  local flag4 = false

  local function f6()
    flag4 = not flag4

    if flag4 then
      frame6.Visible = true

      tweenService:Create(frame6, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
        Size = UDim2.new(0, 260, 0, 420),
      }):Play()
    else
      tweenService:Create(frame6, TweenInfo.new(
        0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In
      ), { Size = UDim2.new(0, 0, 0, 0) }):Play()

      task.wait(0.25)
      frame6.Visible = false
    end
  end

  textButton11.MouseButton1Click:Connect(f6)
  instance27.MouseButton1Click:Connect(f6)
  local flag5 = false
  local inputBegan2 = instance25.InputBegan
  local position6, position7

  inputBegan2:Connect(function(p12)
    if p12.UserInputType == Enum.UserInputType.MouseButton1
      or p12.UserInputType == Enum.UserInputType.Touch then
      flag5 = true
      position6 = p12.Position
      position7 = frame6.Position

      p12.Changed:Connect(function()
        if p12.UserInputState == Enum.UserInputState.End then
          flag5 = false
        end
      end)
    end
  end)

  userInputService.InputChanged:Connect(function(input3)
    if flag5
      and (input3.UserInputType == Enum.UserInputType.MouseMovement
        or input3.UserInputType == Enum.UserInputType.Touch) then
      do
        local v20 = input3.Position - position6

        frame6.Position = UDim2.new(
          position7.X.Scale, position7.X.Offset + v20.X, position7.Y.Scale,
          position7.Y.Offset + v20.Y
        )
      end
    end
  end)

  frame7 = Instance.new("Frame")
  frame7.Parent = avocatHub
  frame7.BackgroundColor3 = v2.Bg
end

frame7.BorderSizePixel = 0
frame7.AnchorPoint = Vector2.new(0.5, 0.5)
frame7.Position = UDim2.new(0.5, 200, 0.5, 120)
frame7.Size = UDim2.new(0, 0, 0, 0)
frame7.ClipsDescendants = true
frame7.Visible = false
frame7.Active = true

addCorner(frame7, 10)
Instance.new("UIStroke", frame7).Color = v2.Ac

instance29 = Instance.new("Frame", frame7)
instance29.BackgroundColor3 = v2.Bg2
instance29.BorderSizePixel = 0

do
  instance29.Size = UDim2.new(1, 0, 0, 28)
  addCorner(instance29, 10)

  local instance30 = Instance.new("TextLabel", instance29)
  instance30.BackgroundTransparency = 1
  instance30.Position = UDim2.new(0, 10, 0, 0)
  instance30.Size = UDim2.new(1, -40, 1, 0)
  instance30.Font = Enum.Font.GothamBold
  instance30.Text = "AutoClick Settings"
  instance30.TextColor3 = v2.W
  instance30.TextSize = 11
  instance30.TextXAlignment = Enum.TextXAlignment.Left

  instance31 = Instance.new("TextButton", instance29)
end

instance31.BackgroundColor3 = v2.Bg2
instance31.BorderSizePixel = 0
instance31.Position = UDim2.new(1, -26, 0, 0)
instance31.Size = UDim2.new(0, 26, 0, 28)
instance31.Font = Enum.Font.GothamBold
instance31.Text = "X"
instance31.TextColor3 = v2.D
instance31.TextSize = 10
instance31.AutoButtonColor = false

addCorner(instance31, 6)
f3(instance31, v2.Bg2, v2.R)
scrollingFrame5 = makeScrollingFrame(frame7, UDim2.new(0, 4, 0, 32), UDim2.new(1, -8, 1, -36))

do
  textButton27 = makeTextButton2(scrollingFrame5, "Auto Click", 1)
  textButton28 = makeTextButton2(scrollingFrame5, "Hold Mode", 2)
  textButton29 = makeTextButton2(scrollingFrame5, "Right Click", 3)
  textLabel10 = makeTextLabel2(scrollingFrame5, "Speed (CPS)", 1, 100, 10, 4)
  textLabel11 = makeTextLabel2(scrollingFrame5, "Jitter (%)", 0, 50, 0, 5)
  makeFrame(scrollingFrame5, 6)
  makeTextLabel(scrollingFrame5, "INFO", 7)

  local instance32 = Instance.new("TextLabel", scrollingFrame5)
  instance32.BackgroundColor3 = v2.Bg
  instance32.Size = UDim2.new(1, 0, 0, 20)
  instance32.LayoutOrder = 8
  instance32.Font = Enum.Font.Gotham
  instance32.TextColor3 = v2.D
  instance32.TextSize = 9
  instance32.Text = "  Auto = continuous clicking"
  instance32.TextXAlignment = Enum.TextXAlignment.Left

  addCorner(instance32)
end

do
  local instance33 = Instance.new("TextLabel", scrollingFrame5)
  instance33.BackgroundColor3 = v2.Bg
  instance33.Size = UDim2.new(1, 0, 0, 20)
  instance33.LayoutOrder = 9
  instance33.Font = Enum.Font.Gotham
  instance33.TextColor3 = v2.D
  instance33.TextSize = 9
  instance33.Text = "  Hold = click while mouse held"
  instance33.TextXAlignment = Enum.TextXAlignment.Left

  addCorner(instance33)

  local instance34 = Instance.new("TextLabel", scrollingFrame5)
  instance34.BackgroundColor3 = v2.Bg
  instance34.Size = UDim2.new(1, 0, 0, 20)
  instance34.LayoutOrder = 10
  instance34.Font = Enum.Font.Gotham
  instance34.TextColor3 = v2.D
  instance34.TextSize = 9
  instance34.Text = "  CPS = clicks per second"
  instance34.TextXAlignment = Enum.TextXAlignment.Left

  addCorner(instance34)
end

do
  local flag6 = false

  local function f7()
    flag6 = not flag6

    if flag6 then
      frame7.Visible = true

      tweenService:Create(frame7, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
        Size = UDim2.new(0, 260, 0, 310),
      }):Play()
    else
      local v21 = 0

      while true do
        if v21 == 1 then
          frame7.Visible = false
          break
        elseif v21 == 0 then
          tweenService:Create(frame7, TweenInfo.new(
            0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In
          ), { Size = UDim2.new(0, 0, 0, 0) }):Play()

          task.wait(0.25)
          v21 = 1
        end
      end
    end
  end

  textButton12.MouseButton1Click:Connect(f7)
  instance31.MouseButton1Click:Connect(f7)
  local flag7 = false
  local inputBegan3 = instance29.InputBegan
  local position8, position9

  inputBegan3:Connect(function(p13)
    if p13.UserInputType == Enum.UserInputType.MouseButton1
      or p13.UserInputType == Enum.UserInputType.Touch then
      local v22 = 0

      while true do
        if v22 == 0 then
          flag7 = true
          position8 = p13.Position
          v22 = 1
        end

        if v22 == 1 then
          position9 = frame7.Position

          p13.Changed:Connect(function()
            if p13.UserInputState == Enum.UserInputState.End then
              flag7 = false
            end
          end)

          break
        end
      end
    end
  end)

  userInputService.InputChanged:Connect(function(input4)
    if flag7
      and (input4.UserInputType == Enum.UserInputType.MouseMovement
        or input4.UserInputType == Enum.UserInputType.Touch) then
      local v23 = input4.Position - position8

      frame7.Position = UDim2.new(
        position9.X.Scale, position9.X.Offset + v23.X, position9.Y.Scale,
        position9.Y.Offset + v23.Y
      )
    end
  end)

  instance35 = Instance.new("Frame", frame4)
  instance35.BackgroundTransparency = 1
  instance35.Position = UDim2.new(0, 0, 0, 58)
end

instance35.Size = UDim2.new(1, 0, 1, -58)
instance35.Visible = false

map3.Players = instance35

instance36 = Instance.new("TextLabel", instance35)
instance36.BackgroundColor3 = v2.Bg2
instance36.BorderSizePixel = 0
instance36.Position = UDim2.new(0, 4, 0, 0)
instance36.Size = UDim2.new(1, -8, 0, 20)
instance36.Font = Enum.Font.GothamBold
instance36.Text = "Idle"
instance36.TextColor3 = v2.D
instance36.TextSize = 10

do
  addCorner(instance36)

  local instance37 = Instance.new("Frame", instance35)
  instance37.BackgroundTransparency = 1
  instance37.Position = UDim2.new(0, 4, 0, 24)
  instance37.Size = UDim2.new(1, -8, 0, 26)

  v24 = {}

  for index2, value6 in ipairs({ "Stop", "Fling All", "Touch", "Unspec" }) do
    local v25
    local v26 = 0
    local v27

    while true do
      if v26 == 3 then
        f3(v27, value6 == "Stop" and v2.R or v2.Ac, value6 == "Stop" and v2.RH or v2.AcH)
        v24[v25] = v27
        break
      end

      if v26 == 1 then
        v27.Position = UDim2.new((index2 - 1) / 4, 1, 0, 0)
        v27.Size = UDim2.new(0.25, -2, 1, 0)
        v26 = 2
      end

      if v26 == 0 then
        v25 = value6 == "Fling All" and "All" or value6
        v27 = makeTextButton(instance37, value6, value6 == "Stop" and v2.R or v2.Ac)
        v26 = 1
      end

      if v26 == 2 then
        v27.Font = Enum.Font.GothamBold
        v27.TextSize = 9
        v26 = 3
      end
    end
  end

  v24.Unspec.MouseButton1Click:Connect(function()
    local v28 = 0

    while true do
      if v28 == 1 then
        instance36.Text = "Idle"
        instance36.TextColor3 = v2.D
        break
      elseif v28 == 0 then
        pcall(function()
          currentCamera.CameraSubject = getCharacter():FindFirstChildOfClass("Humanoid")
        end)

        v28 = 1
      end
    end
  end)

  instance38 = Instance.new("TextBox", instance35)
  instance38.BackgroundColor3 = v2.Bg2
  instance38.BorderSizePixel = 0
  instance38.Position = UDim2.new(0, 4, 0, 54)
end

instance38.Size = UDim2.new(1, -8, 0, 22)
instance38.Font = Enum.Font.Gotham
instance38.PlaceholderText = "Search player..."
instance38.PlaceholderColor3 = v2.D
instance38.Text = ""
instance38.TextColor3 = v2.W
instance38.TextSize = 10
instance38.ClearTextOnFocus = false

addCorner(instance38)
parent6 = makeScrollingFrame(instance35, UDim2.new(0, 4, 0, 80), UDim2.new(1, -8, 1, -116))

textButton30 = makeTextButton(instance35, "Refresh", v2.Ac)
textButton30.Position = UDim2.new(0, 4, 1, -32)

do
  textButton30.Size = UDim2.new(1, -8, 0, 28)
  textButton30.Font = Enum.Font.GothamBold

  f3(textButton30, v2.Ac, v2.AcH)

  local instance39 = Instance.new("Frame", frame4)
  instance39.BackgroundTransparency = 1
  instance39.Position = UDim2.new(0, 0, 0, 58)
  instance39.Size = UDim2.new(1, 0, 1, -58)
  instance39.Visible = false

  map3.Tools = instance39

  instance40 = Instance.new("TextBox", instance39)
  instance40.BackgroundColor3 = v2.Bg2
  instance40.BorderSizePixel = 0
  instance40.Position = UDim2.new(0, 4, 0, 0)
  instance40.Size = UDim2.new(1, -8, 0, 24)
  instance40.Font = Enum.Font.Gotham
  instance40.PlaceholderText = "Search..."
  instance40.PlaceholderColor3 = v2.D
  instance40.Text = ""
  instance40.TextColor3 = v2.W
  instance40.TextSize = 11
  instance40.ClearTextOnFocus = false

  addCorner(instance40)

  scrollingFrame6 = makeScrollingFrame(
    instance39, UDim2.new(0, 4, 0, 28), UDim2.new(1, -8, 1, -64)
  )

  textButton31 = makeTextButton(instance39, "Refresh", v2.Ac)
end

do
  textButton31.Position = UDim2.new(0, 4, 1, -32)
  textButton31.Size = UDim2.new(1, -8, 0, 28)
  textButton31.Font = Enum.Font.GothamBold

  f3(textButton31, v2.Ac, v2.AcH)

  local instance41 = Instance.new("Frame", frame4)
  instance41.BackgroundTransparency = 1
  instance41.Position = UDim2.new(0, 0, 0, 58)
  instance41.Size = UDim2.new(1, 0, 1, -58)
  instance41.Visible = false

  map3.Ext = instance41

  scrollingFrame7 = makeScrollingFrame(
    instance41, UDim2.new(0, 4, 0, 0), UDim2.new(1, -8, 1, -4)
  )

  makeTextLabel(scrollingFrame7, "SCRIPTS", 1)
end

do
  local function f8(text6, text7, layoutOrder5)
    local v29 = 0
    local v30

    while true do
      if v29 == 2 then
        v30.MouseButton1Click:Connect(function()
          v30.Text = "..."

          task.spawn(function()
            local v31 = 0

            while true do
              if 0 == v31 then
                v30.Text = pcall(function() loadstring(game:HttpGet(text7))() end)
                    and text6 .. " [OK]"
                  or text6 .. " [FAIL]"

                v31 = 1
              end

              if v31 == 1 then
                task.wait(2)
                v30.Text = text6
                break
              end
            end
          end)
        end)

        break
      end

      if v29 == 1 then
        v30.Font = Enum.Font.GothamBold
        f3(v30, v2.Bg, v2.Ac)
        v29 = 2
      end

      if v29 == 0 then
        v30 = makeTextButton(scrollingFrame7, text6, v2.Bg)
        v30.LayoutOrder = layoutOrder5
        v29 = 1
      end
    end
  end

  f8(
    "Infinite Yield", "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source", 2
  )

  f8("Dex Explorer", "https://raw.githubusercontent.com/peyton2465/Dex/master/out.lua", 3)

  f8(
    "Simple Spy",
    "https://raw.githubusercontent.com/exxtremestuffs/SimpleSpySource/master/SimpleSpy.lua", 4
  )

  f8(
    "Dark Dex",
    "https://raw.githubusercontent.com/Babyhamsta/RBLX_Scripts/main/Universal/DarkDex.lua", 5
  )

  makeFrame(scrollingFrame7, 6)
  makeTextLabel(scrollingFrame7, "LOAD SCRIPT", 7)

  local instance42 = Instance.new("Frame", scrollingFrame7)
  instance42.BackgroundColor3 = v2.Bg
  instance42.BorderSizePixel = 0
  instance42.Size = UDim2.new(1, 0, 0, 34)
  instance42.LayoutOrder = 8

  addCorner(instance42)

  local instance43 = Instance.new("UIPadding", instance42)
  instance43.PaddingLeft = UDim.new(0, 4)
  instance43.PaddingRight = UDim.new(0, 4)
  instance43.PaddingTop = UDim.new(0, 4)

  local instance44 = Instance.new("TextBox", instance42)
  instance44.BackgroundColor3 = v2.Bg2
  instance44.BorderSizePixel = 0
  instance44.Size = UDim2.new(0.75, -4, 0, 26)
  instance44.Font = Enum.Font.Gotham
  instance44.PlaceholderText = "https://..."
  instance44.PlaceholderColor3 = v2.D
  instance44.Text = ""
  instance44.TextColor3 = v2.W
  instance44.TextSize = 10
  instance44.ClearTextOnFocus = false

  addCorner(instance44, 4)

  local instance45 = Instance.new("TextButton", instance42)
  instance45.BackgroundColor3 = v2.Ac
  instance45.BorderSizePixel = 0
  instance45.Position = UDim2.new(0.75, 2, 0, 0)
  instance45.Size = UDim2.new(0.25, -2, 0, 26)
  instance45.Font = Enum.Font.GothamBold
  instance45.Text = "Run"
  instance45.TextColor3 = v2.W
  instance45.TextSize = 11
  instance45.AutoButtonColor = false

  addCorner(instance45, 4)
  f3(instance45, v2.Ac, v2.AcH)

  instance45.MouseButton1Click:Connect(function()
    local v32 = 0
    local text8

    while true do
      if 1 == v32 then
        instance45.Text = "..."

        task.spawn(function()
          local v33 = 0

          while true do
            if v33 == 1 then
              task.wait(2)
              instance45.Text = "Run"
              break
            elseif v33 == 0 then
              instance45.Text = pcall(function() loadstring(game:HttpGet(text8))() end) and "OK"
                or "Fail"

              v33 = 1
            end
          end
        end)

        break
      elseif v32 == 0 then
        text8 = instance44.Text

        if text8 == "" then
          return
        end

        v32 = 1
      end
    end
  end)
end

do
  makeFrame(scrollingFrame7, 9)
  makeTextLabel(scrollingFrame7, "EXECUTE CODE", 10)

  instance46 = Instance.new("Frame", scrollingFrame7)
  instance46.BackgroundColor3 = v2.Bg
  instance46.BorderSizePixel = 0
  instance46.Size = UDim2.new(1, 0, 0, 86)
  instance46.LayoutOrder = 11

  addCorner(instance46)

  local instance47 = Instance.new("UIPadding", instance46)
  instance47.PaddingLeft = UDim.new(0, 4)
  instance47.PaddingRight = UDim.new(0, 4)
  instance47.PaddingTop = UDim.new(0, 4)
end

instance48 = Instance.new("TextBox", instance46)
instance48.BackgroundColor3 = v2.Bg2
instance48.BorderSizePixel = 0
instance48.Size = UDim2.new(1, 0, 0, 50)
instance48.Font = Enum.Font.Code
instance48.PlaceholderText = "code..."
instance48.PlaceholderColor3 = v2.D
instance48.Text = ""
instance48.TextColor3 = v2.W
instance48.TextSize = 10
instance48.ClearTextOnFocus = false
instance48.MultiLine = true

do
  instance48.TextWrapped = true
  instance48.TextYAlignment = Enum.TextYAlignment.Top

  addCorner(instance48, 4)

  local instance49 = Instance.new("TextButton", instance46)
  instance49.BackgroundColor3 = v2.Ac
  instance49.BorderSizePixel = 0
  instance49.Position = UDim2.new(0, 0, 0, 54)
  instance49.Size = UDim2.new(1, 0, 0, 26)
  instance49.Font = Enum.Font.GothamBold
  instance49.Text = "Execute"
  instance49.TextColor3 = v2.W
  instance49.TextSize = 11
  instance49.AutoButtonColor = false

  addCorner(instance49, 4)
  f3(instance49, v2.Ac, v2.AcH)

  instance49.MouseButton1Click:Connect(function()
    local v34 = 0
    local text9

    while true do
      if v34 == 0 then
        text9 = instance48.Text

        if text9 == "" then
          return
        end

        v34 = 1
      end

      if v34 == 1 then
        instance49.Text = "..."

        task.spawn(function()
          local v35 = 0

          while true do
            if v35 == 1 then
              task.wait(2)
              instance49.Text = "Execute"
              break
            elseif v35 == 0 then
              instance49.Text = pcall(function() loadstring(text9)() end) and "OK" or "Error"
              v35 = 1
            end
          end
        end)

        break
      end
    end
  end)
end

do
  local instance50 = Instance.new("Frame", frame4)
  instance50.BackgroundTransparency = 1
  instance50.Position = UDim2.new(0, 0, 0, 58)
  instance50.Size = UDim2.new(1, 0, 1, -58)
  instance50.Visible = false

  map3.Config = instance50

  local scrollingFrame8 = makeScrollingFrame(
    instance50, UDim2.new(0, 4, 0, 0), UDim2.new(1, -8, 1, -4)
  )

  makeTextLabel(scrollingFrame8, "KEYBINDS (Backspace = None)", 1)

  local function makeTextButton3(parent7, text10, key6, layoutOrder6)
    local frame8 = Instance.new("Frame")
    frame8.Parent = parent7
    frame8.BackgroundColor3 = v2.Bg
    frame8.BorderSizePixel = 0
    frame8.Size = UDim2.new(1, 0, 0, 26)
    frame8.LayoutOrder = layoutOrder6

    addCorner(frame8)

    local instance51 = Instance.new("TextLabel", frame8)
    instance51.BackgroundTransparency = 1
    instance51.Position = UDim2.new(0, 8, 0, 0)
    instance51.Size = UDim2.new(0.55, -8, 1, 0)
    instance51.Font = Enum.Font.Gotham
    instance51.TextColor3 = v2.W
    instance51.TextSize = 10
    instance51.TextXAlignment = Enum.TextXAlignment.Left
    instance51.Text = text10

    local instance52 = Instance.new("TextButton", frame8)
    instance52.BackgroundColor3 = v2.Bg2
    instance52.BorderSizePixel = 0
    instance52.Position = UDim2.new(0.55, 2, 0, 3)
    instance52.Size = UDim2.new(0.45, -10, 0, 20)
    instance52.Font = Enum.Font.GothamBold
    instance52.TextColor3 = v2.D
    instance52.TextSize = 9
    instance52.Text = jsonDecode2[key6] ~= "" and jsonDecode2[key6] or "None"
    instance52.AutoButtonColor = false

    addCorner(instance52, 4)
    local flag8 = false

    instance52.MouseButton1Click:Connect(function()
      if flag8 then
        return
      end

      flag8 = true

      instance52.Text = "..."
      instance52.TextColor3 = v2.W

      local connect

      connect = userInputService.InputBegan:Connect(function(input5, p14)
        if p14 then
          return
        end

        if input5.KeyCode == Enum.KeyCode.Backspace or input5.KeyCode == Enum.KeyCode.Delete then
          local v36 = 0

          while true do
            if v36 == 3 then
              connect:Disconnect()
              break
            end

            if v36 == 0 then
              jsonDecode2[key6] = ""
              instance52.Text = "None"
              v36 = 1
            end

            if v36 == 2 then
              for _, value7 in ipairs(list2) do
                value7.updateKeyLabel()
              end

              flag8 = false
              v36 = 3
            end

            if v36 == 1 then
              instance52.TextColor3 = v2.D
              f1(jsonDecode2)
              v36 = 2
            end
          end
        elseif input5.KeyCode and input5.KeyCode ~= Enum.KeyCode.Unknown then
          local v37 = 0

          while true do
            if v37 == 2 then
              for _, value8 in ipairs(list2) do
                value8.updateKeyLabel()
              end

              flag8 = false
              v37 = 3
            end

            if v37 == 1 then
              instance52.TextColor3 = v2.D
              f1(jsonDecode2)
              v37 = 2
            end

            if 0 == v37 then
              jsonDecode2[key6] = input5.KeyCode.Name
              instance52.Text = input5.KeyCode.Name
              v37 = 1
            end

            if v37 == 3 then
              connect:Disconnect()
              break
            end
          end
        end
      end)
    end)
  end

  makeTextButton3(scrollingFrame8, "Toggle GUI", "toggleKey", 2)
  makeTextButton3(scrollingFrame8, "Fly", "flyKey", 3)
  makeTextButton3(scrollingFrame8, "Noclip", "noclipKey", 4)
  makeTextButton3(scrollingFrame8, "Freecam", "freecamKey", 5)
  makeTextButton3(scrollingFrame8, "God Mode", "godKey", 6)
  makeTextButton3(scrollingFrame8, "ESP", "espKey", 7)
  makeTextButton3(scrollingFrame8, "Touch Fling", "touchFlingKey", 8)
  makeTextButton3(scrollingFrame8, "Fling All", "flingAllKey", 9)

  makeFrame(scrollingFrame8, 10)
  makeTextLabel(scrollingFrame8, "SETTINGS", 11)

  local textButton32 = makeTextButton2(scrollingFrame8, "Autoload on Rejoin", 12)

  textButton32.on(function(autoload)
    jsonDecode2.autoload = autoload
    f1(jsonDecode2)
  end)

  if jsonDecode2.autoload then
    textButton32.set(true)
  end

  makeFrame(scrollingFrame8, 13)
  makeTextLabel(scrollingFrame8, "ACTIONS", 14)

  local function f9(p15, layoutOrder7, r)
    local v38 = 0
    local v39

    while true do
      if v38 == 2 then
        return v39
      end

      if v38 == 0 then
        v39 = makeTextButton(scrollingFrame8, p15, r or v2.Bg)
        v39.Font = Enum.Font.GothamBold
        v38 = 1
      end

      if 1 == v38 then
        v39.LayoutOrder = layoutOrder7
        f3(v39, r or v2.Bg, v2.Ac)
        v38 = 2
      end
    end
  end

  f9("Rejoin", 15).MouseButton1Click:Connect(function()
    pcall(function()
      teleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
    end)
  end)

  f9("Reset Character", 16).MouseButton1Click:Connect(function()
    pcall(function() getHumanoid().Health = 0 end)
  end)

  f9("Server Hop", 17).MouseButton1Click:Connect(function()
    pcall(function()
      for _, value9 in ipairs(httpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"
        .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")).data) do
        if value9.id ~= game.JobId and value9.playing < value9.maxPlayers then
          teleportService:TeleportToPlaceInstance(game.PlaceId, value9.id, localPlayer)
          break
        end
      end
    end)
  end)

  f9("Copy Place ID", 18).MouseButton1Click:Connect(function()
    pcall(function() setclipboard(tostring(game.PlaceId)) end)
  end)

  f9("Anti Lag", 19).MouseButton1Click:Connect(function()
    pcall(function()
      local v40 = 0

      while true do
        if v40 == 2 then
          pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
          break
        end

        if v40 == 0 then
          for _, value10 in ipairs(workspaceService:GetDescendants()) do
            pcall(function()
              if value10:IsA("ParticleEmitter") or value10:IsA("Trail") or value10:IsA("Smoke")
                or value10:IsA("Fire") or value10:IsA("Sparkles") or value10:IsA("Explosion") then
                value10:Destroy()
              end
            end)
          end

          for _, value11 in ipairs(lighting:GetDescendants()) do
            pcall(function()
              if value11:IsA("BloomEffect") or value11:IsA("BlurEffect")
                or value11:IsA("SunRaysEffect") or value11:IsA("DepthOfFieldEffect") then
                value11:Destroy()
              end
            end)
          end

          v40 = 1
        end

        if v40 == 1 then
          lighting.GlobalShadows = false
          lighting.FogEnd = 1000000000
          v40 = 2
        end
      end
    end)
  end)

  f9("Destroy GUI", 20, v2.R).MouseButton1Click:Connect(function()
    local v41 = 0

    while true do
      if v41 == 1 then
        avocatHub:Destroy()
        break
      elseif v41 == 0 then
        tweenService:Create(frame4, TweenInfo.new(
          0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In
        ), { Size = UDim2.new(0, 0, 0, 0) }):Play()

        task.wait(0.35)
        v41 = 1
      end
    end
  end)
end

do
  local function f10()
    local v42 = 0
    local list4, seen, f11, v43

    while true do
      if v42 == 1 then
        function v43(instance53, p16)
          pcall(function()
            for _, value12 in ipairs(instance53:GetDescendants()) do
              pcall(function() f11(value12, p16) end)
            end
          end)
        end

        v43(workspaceService, "WS")
        v43(replicatedStorage, "RS")

        pcall(function() v43(replicatedFirst, "RF") end)
        v42 = 2
      end

      if v42 == 0 then
        list4 = {}
        seen = {}

        function f11(instance54, s)
          pcall(function()
            if not instance54:IsA("Tool") then
              return
            end

            if not instance54.Parent then
              return
            end

            local backpack = localPlayer:FindFirstChild("Backpack")
            local character3 = getCharacter()

            if backpack and instance54.Parent == backpack then
              return
            end

            if character3 and instance54.Parent == character3 then
              return
            end

            local v44 = instance54.Name .. "_" .. s .. "_" .. tostring(instance54:GetFullName())

            if seen[v44] then
              return
            end

            seen[v44] = true
            table.insert(list4, { T = instance54, S = s })
          end)
        end

        v42 = 1
        v43 = nil
      end

      if v42 == 2 then
        pcall(function() v43(starterPack, "SP") end)
        pcall(function() v43(starterPlayer, "SPl") end)
        pcall(function() v43(lighting, "LT") end)

        pcall(function()
          for _, value13 in ipairs(players:GetPlayers()) do
            if value13 ~= localPlayer then
              pcall(function()
                if value13.Backpack then
                  for _, value14 in ipairs(value13.Backpack:GetChildren()) do
                    f11(value14, "P:" .. value13.Name)
                  end
                end
              end)

              pcall(function()
                if value13.Character then
                  for _, value15 in ipairs(value13.Character:GetChildren()) do
                    f11(value15, "E:" .. value13.Name)
                  end
                end
              end)
            end
          end
        end)

        v42 = 3
      end

      if 3 == v42 then
        pcall(function()
          if getnilinstances then
            for _, value16 in ipairs(getnilinstances()) do
              pcall(function()
                if value16:IsA("Tool") then
                  local v45 = value16.Name .. "_nil_" .. tostring(value16)

                  if not seen[v45] then
                    seen[v45] = true
                    table.insert(list4, { T = value16, S = "Nil" })
                  end
                end
              end)
            end
          end
        end)

        pcall(function()
          for _, value17 in ipairs(game:GetDescendants()) do
            pcall(function()
              if value17:IsA("Tool") then
                f11(value17, "Game")
              end
            end)
          end
        end)

        return list4
      end
    end
  end

  local function f12()
    for _, value18 in ipairs(scrollingFrame6:GetChildren()) do
      if value18:IsA("TextButton") then
        value18:Destroy()
      end
    end

    local list5 = f10()
    local lower = instance40.Text:lower()
    local seen2 = {}
    table.sort(list5, function(p17, p18) return p17.T.Name:lower() < p18.T.Name:lower() end)

    for _, value19 in ipairs(list5) do
      pcall(function()
        local v46 = 0
        local v47, name, v48

        while true do
          if v46 == 0 then
            name = value19.T.Name
            v47 = name:lower() .. "_" .. value19.S
            v46 = 1
          end

          if v46 == 1 then
            if not seen2[v47] and (lower == "" or name:lower():find(lower, 1, true)) then
              local v49 = 0
              v48 = nil

              while true do
                if v49 == 1 then
                  f3(v48, v2.Bg, v2.Ac)

                  v48.MouseButton1Click:Connect(function()
                    local v50 = 0

                    while true do
                      if v50 == 1 then
                        task.wait(1.5)
                        v48.Text = name .. " [" .. value19.S .. "]"
                        v50 = 2
                      end

                      if v50 == 0 then
                        if pcall(function()
                          local t = value19.T
                          t:Clone().Parent = localPlayer.Backpack
                        end) then
                          v48.Text = name .. " [OK!]"
                          v48.TextColor3 = Color3.fromRGB(80, 200, 80)
                        else
                          v48.Text = name .. " [FAIL]"
                          v48.TextColor3 = v2.R
                        end

                        v50 = 1
                      end

                      if 2 == v50 then
                        v48.TextColor3 = v2.W
                        break
                      end
                    end
                  end)

                  break
                elseif v49 == 0 then
                  seen2[v47] = true
                  v48 = makeTextButton(scrollingFrame6, name .. " [" .. value19.S .. "]", v2.Bg)
                  v49 = 1
                end
              end
            end

            break
          end
        end
      end)
    end

    instance40.PlaceholderText = "Search... (" .. #list5 .. " tools)"
  end

  textButton31.MouseButton1Click:Connect(f12)
  instance40:GetPropertyChangedSignal("Text"):Connect(f12)

  textButton16.on(function(p19)
    local list6, list7, list8, f13, f14, f15

    if p19 then
      list6 = {
        "anticheat", "anti_cheat", "anti-cheat", "cheatdetect", "detection", "ac_", "exploit",
        "security", "checker", "monitor", "watchdog", "guard", "protect", "validate", "verify",
        "suspicious", "integrity", "shield", "adonis", "mainmodule", "hdadmin", "hd_admin",
        "kohls", "kohl", "basicadmin", "basic_admin", "serverguard", "server_guard", "cmdbar",
        "adminloader", "bsod", "antispeed", "anti_speed", "antifly", "anti_fly", "antinoclip",
        "anti_noclip", "antiteleport", "anti_teleport", "antifling", "anti_fling", "speedcheck",
        "flycheck", "noclipcheck", "tpcheck", "flingcheck", "prisonlife", "prison_life",
        "dahood", "da_hood", "stomp", "combatlogger", "combat_logger", "ragdolldetect",
        "speeddetect", "flingdetect", "exploitdetect", "noclipdetect", "combatlog",
        "teleportcheck", "velocitycheck", "heightcheck",
      }

      list7 = {
        "kick", "ban", "punish", "flag", "report", "detect", "violation", "security", "adonis",
        "hdadmin", "anticheat", "cuff", "tase", "arrest", "stomp", "combatlog", "ragdoll",
        "exploitlog", "speedlog", "flylog", "nocliplog", "teleportlog",
      }

      list8 = {
        "cheat", "kick", "ban", "detect", "flag", "security", "adonis", "hdadmin", "stomp",
        "combatlog", "exploit", "violation",
      }

      function f13(text11)
        while true do
          for _, value20 in ipairs(list6) do
            if text11:find(value20) then
              return true
            end
          end

          return false
        end
      end

      function f14(text12)
        while true do
          for _, value21 in ipairs(list7) do
            if text12:find(value21) then
              return true
            end
          end

          return false
        end
      end

      function f15(text13)
        while true do
          for _, value22 in ipairs(list8) do
            if text13:find(value22) then
              return true
            end
          end

          return false
        end
      end

      pcall(function()
        for _, value23 in ipairs(game:GetDescendants()) do
          pcall(function()
            local localScript = value23:IsA("LocalScript") or value23:IsA("ModuleScript")
            local lower2

            if localScript then
              local v51 = 0
              local lower3
              lower2 = nil

              while true do
                if v51 == 1 then
                  pcall(function() lower2 = value23:GetFullName():lower() end)

                  if f13(lower3) or f13(lower2) then
                    value23.Disabled = true
                  end

                  break
                elseif v51 == 0 then
                  lower3 = value23.Name:lower()
                  lower2 = ""
                  v51 = 1
                end
              end
            end
          end)
        end
      end)

      pcall(function()
        if getconnections then
          for _, value24 in ipairs(getconnections(localPlayer.Idled)) do
            pcall(function() value24:Disable() end)
          end
        end
      end)

      pcall(function()
        if getconnections then
          for _, value25 in ipairs(game:GetDescendants()) do
            pcall(function()
              if value25:IsA("RemoteEvent") or value25:IsA("RemoteFunction") then
                if f14((value25.Name:lower())) then
                  if value25:IsA("RemoteEvent") then
                    for _, value26 in ipairs(getconnections(value25.OnClientEvent)) do
                      pcall(function() value26:Disable() end)
                    end
                  end

                  if value25:IsA("RemoteFunction") and value25.OnClientInvoke then
                    pcall(function()
                      function value25.OnClientInvoke()
                      end
                    end)
                  end
                end
              end
            end)
          end
        end
      end)

      pcall(function()
        local v52 = getrawmetatable and newcclosure and getnamecallmethod
        local v53, namecall

        if v52 then
          v53 = nil
          v53 = getrawmetatable(game)

          if v53 then
            local v54 = 0
            namecall = nil

            while true do
              if 1 == v54 then
                v53.__namecall = newcclosure(function(p20, ...)
                  local v55 = 0

-- https://leakd.fr
                  while true do
                    if v55 == 0 then
                      local namecallmethod = getnamecallmethod()

                      if namecallmethod == "Kick" or namecallmethod == "kick" then
                        return
                      end

                      v55 = 1
                    end

                    if v55 == 1 then
                      return namecall(p20, ...)
                    end
                  end
                end)

                pcall(function() setreadonly(v53, true) end)
                break
              elseif v54 == 0 then
                namecall = v53.__namecall
                v54 = 1
              end
            end
          end
        end
      end)

      pcall(function()
        local v56 = hookmetamethod and newcclosure
        local v57

        if v56 then
          v57 = nil
          v57 = nil

          v57 = hookmetamethod(game, "__index", newcclosure(function(p21, p22)
            while true do
              if p21 == getHumanoid() then
                if p22 == "WalkSpeed" then
                  return 16
                end

                if p22 == "JumpPower" or p22 == "JumpHeight" then
                  return 50
                end
              end

              return v57(p21, p22)
            end
          end))
        end
      end)

      pcall(function()
        for _, value27 in ipairs(game:GetDescendants()) do
          pcall(function()
            if value27:IsA("BindableEvent") or value27:IsA("BindableFunction") then
              if f15(value27.Name:lower()) then
                value27:Destroy()
              end
            end
          end)
        end
      end)

      pcall(function() game.DescendantAdded:Connect(function(descendant) end) end)

      pcall(function()
        if game.PlaceId == 155615604 then
          for _, value28 in ipairs(game:GetDescendants()) do
            pcall(function()
              if value28:IsA("RemoteEvent") or value28:IsA("RemoteFunction") then
                do
                  local lower4 = value28.Name:lower()

                  if lower4:find("check") or lower4:find("verify") or lower4:find("valid")
                    or lower4:find("cuff") or lower4:find("tase") then
                    if value28:IsA("RemoteEvent") and getconnections then
                      for _, value29 in ipairs(getconnections(value28.OnClientEvent)) do
                        pcall(function() value29:Disable() end)
                      end
                    end
                  end
                end
              end
            end)
          end
        end
      end)

      pcall(function()
        local placeId = game.PlaceId

        if placeId == 2788229376 or placeId == 7213786345 or placeId == 12308081556 then
          for _, value30 in ipairs(game:GetDescendants()) do
            pcall(function()
              local moduleScript = value30:IsA("ModuleScript") or value30:IsA("LocalScript")
              local lower5

              if moduleScript then
                local v58 = 0
                local lower6
                lower5 = nil

                while true do
                  if v58 == 1 then
                    pcall(function() lower5 = value30:GetFullName():lower() end)
                    local anti = lower6:find("anti")
                    local v59 = anti

                    if not anti then
                      local detect = lower6:find("detect")

                      local combat = detect or lower6:find("combat") or lower6:find("stomp")
                        or lower6:find("ragdoll") or lower6:find("exploit")
                        or lower5:find("anti") or lower5:find("detect") or lower5:find("combat")

                      v59 = combat
                    end

                    if v59 then
                      value30.Disabled = true
                    end

                    break
                  elseif 0 == v58 then
                    lower6 = value30.Name:lower()
                    lower5 = ""
                    v58 = 1
                  end
                end
              end
            end)
          end

          if getconnections then
            for _, value31 in ipairs(game:GetDescendants()) do
              pcall(function()
                if value31:IsA("RemoteEvent") then
                  do
                    local lower7 = value31.Name:lower()
                    local detect2 = lower7:find("detect")

                    local flag9 = detect2 or lower7:find("flag") or lower7:find("report")
                      or lower7:find("kick") or lower7:find("ban") or lower7:find("combat")
                      or lower7:find("log") or lower7:find("stomp") or lower7:find("ragdoll")

                    if flag9 then
                      for _, value32 in ipairs(getconnections(value31.OnClientEvent)) do
                        pcall(function() value32:Disable() end)
                      end
                    end
                  end
                end
              end)
            end
          end
        end
      end)

      pcall(function()
        local v60 = hookmetamethod and newcclosure
        local v61

        if v60 then
          v61 = nil

          v61 = hookmetamethod(game, "__newindex", newcclosure(function(instance55, p23, p24)
            if instance55:IsA("Humanoid") then
              if p23 == "WalkSpeed" and p24 < 16 then
                return v61(instance55, p23, 16)
              end

              if p23 == "JumpPower" and p24 < 50 then
                return v61(instance55, p23, 50)
              end
            end

            return v61(instance55, p23, p24)
          end))
        end
      end)

      starterGui:SetCore("SendNotification", {
        Title = "AC Bypass",
        Text = "Advanced bypass active",
        Duration = 3,
      })
    end
  end)

  v62 = {
    busy = false,
    allOn = false,
    stopFlag = false,
    touchOn = false,
    followOn = false,
    followTarget = nil,
    savedFPDH = nil,
  }

  pcall(function() v62.savedFPDH = workspaceService.FallenPartsDestroyHeight end)

  local function makeBodyVelocity(instance56)
    if v62.busy or v62.stopFlag then
      return
    end

    local character4 = getCharacter()
    local humanoid = character4 and character4:FindFirstChildOfClass("Humanoid")
    local rootPart = humanoid and humanoid.RootPart

    if not character4 or not humanoid or not rootPart or humanoid.Health <= 0 then
      return
    end

    local character5 = instance56.Character

    if not character5 then
      return
    end

    local humanoid2 = character5:FindFirstChildOfClass("Humanoid")

    if not humanoid2 or humanoid2.Health <= 0 then
      return
    end

    local rootPart2 = humanoid2.RootPart
    local head = character5:FindFirstChild("Head")
    v62.busy = true
    local cframe = rootPart.CFrame

    local function f16(p25, cframe2, cframe3)
      local v63 = 0

      while true do
        if v63 == 2 then
          rootPart.RotVelocity = Vector3.new(900000000, 900000000, 900000000)
          break
        end

        if v63 == 0 then
          if v62.stopFlag then
            return
          end

          rootPart.CFrame = CFrame.new(p25.Position) * cframe2 * cframe3
          v63 = 1
        end

        if v63 == 1 then
          pcall(function()
            character4:SetPrimaryPartCFrame(CFrame.new(p25.Position) * cframe2 * cframe3)
          end)

          rootPart.Velocity = Vector3.new(90000000, 900000000, 90000000)
          v63 = 2
        end
      end
    end

    local function f17(instance57)
      local v64 = 0
      local v65, v66, sit

      while true do
        if v64 == 1 then
          if not v62.stopFlag then
            if not (instance57.Velocity.Magnitude > 500) then
              if instance57.Parent == instance56.Character then
                if instance56.Parent == players then
                  if not humanoid2.Sit then
                    local v67 = humanoid.Health <= 0 or tick() > v65 + 2
                  end
                end
              end
            end
          end

          repeat
            if v62.stopFlag or not rootPart or not rootPart.Parent or not humanoid2
              or not instance57 or not instance57.Parent then
              break
            end

            if instance57.Velocity.Magnitude < 50 then
              local v68 = 0
              local v69

              while true do
                if v68 == 1 then
                  f16(
                    instance57, CFrame.new(0, 1.5, 0) + v69, CFrame.Angles(math.rad(v66), 0, 0)
                  )

                  task.wait()
                  v68 = 2
                end

                if 0 == v68 then
                  v66 = v66 + 100
                  v69 = humanoid2.MoveDirection * instance57.Velocity.Magnitude / 1.25
                  v68 = 1
                end

                if v68 == 3 then
                  f16(
                    instance57, CFrame.new(2.25, 1.5, -2.25) + v69,
                    CFrame.Angles(math.rad(v66), 0, 0)
                  )

                  task.wait()
                  v68 = 4
                end

                if v68 == 2 then
                  f16(
                    instance57, CFrame.new(0, -1.5, 0) + v69, CFrame.Angles(math.rad(v66), 0, 0)
                  )

                  task.wait()
                  v68 = 3
                end

                if 4 == v68 then
                  f16(
                    instance57, CFrame.new(-2.25, -1.5, 2.25) + v69,
                    CFrame.Angles(math.rad(v66), 0, 0)
                  )

                  task.wait()
                  break
                end
              end
            else
              f16(
                instance57, CFrame.new(0, 1.5, humanoid2.WalkSpeed),
                CFrame.Angles(math.rad(90), 0, 0)
              )

              task.wait()
              f16(instance57, CFrame.new(0, -1.5, -humanoid2.WalkSpeed), CFrame.Angles(0, 0, 0))
              task.wait()
            end

            local stopFlag = v62.stopFlag

            sit = stopFlag

            sit = stopFlag or instance57.Velocity.Magnitude > 500
              or instance57.Parent ~= instance56.Character or instance56.Parent ~= players
              or humanoid2.Sit or humanoid.Health <= 0 or tick() > v65 + 2
          until sit

          break
        elseif 0 == v64 then
          v65 = tick()
          v66 = 0
          v64 = 1
        end
      end
    end

    local avf = Instance.new("BodyVelocity")
    avf.Name = "AVF"
    avf.Parent = rootPart
    avf.Velocity = Vector3.new(900000000, 900000000, 900000000)
    avf.MaxForce = Vector3.new(math.huge, math.huge, math.huge)

    humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

    if not v62.stopFlag then
      if rootPart2 and head then
        if (rootPart2.CFrame.p - head.CFrame.p).Magnitude > 5 then
          f17(head)
        else
          f17(rootPart2)
        end
      elseif rootPart2 then
        f17(rootPart2)
      elseif head then
        f17(head)
      end
    end

    pcall(function() avf:Destroy() end)
    pcall(function() humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true) end)
    pcall(function() currentCamera.CameraSubject = humanoid end)

    pcall(function()
      local parent8 = rootPart and rootPart.Parent
      local stopFlag2

      if parent8 then
        repeat
          rootPart.CFrame = cframe * CFrame.new(0, 0.5, 0)
          pcall(function() character4:SetPrimaryPartCFrame(cframe * CFrame.new(0, 0.5, 0)) end)
          humanoid:ChangeState("GettingUp")

          for _, value33 in ipairs(character4:GetChildren()) do
            if value33:IsA("BasePart") then
              value33.Velocity = Vector3.zero
              value33.RotVelocity = Vector3.zero
            end
          end

          task.wait()
          stopFlag2 = v62.stopFlag or (rootPart.Position - cframe.p).Magnitude < 25
        until stopFlag2
      end
    end)

    pcall(function()
      if v62.savedFPDH then
        workspaceService.FallenPartsDestroyHeight = v62.savedFPDH
      end
    end)

    v62.busy = false
  end

  function v62.flingOne(text14)
    if text14 == localPlayer then
      return
    end

    v62.stopFlag = false

    instance36.Text = "Fling: " .. text14.Name
    instance36.TextColor3 = v2.W

    task.spawn(function()
      makeBodyVelocity(text14)

      if not v62.allOn then
        instance36.Text = "Idle"
        instance36.TextColor3 = v2.D
      end
    end)
  end

  function v62.flingAll()
    if v62.allOn then
      local v70 = 0

      while true do
        if v70 == 3 then
          return
        end

        if v70 == 0 then
          v62.allOn = false
          v62.stopFlag = true
          v70 = 1
        end

        if v70 == 2 then
          instance36.Text = "Idle"
          instance36.TextColor3 = v2.D
          v70 = 3
        end

        if v70 == 1 then
          v24.All.Text = "Fling All"
          tweenService:Create(v24.All, TweenInfo.new(0.1), { BackgroundColor3 = v2.Ac }):Play()
          v70 = 2
        end
      end
    end

    v62.allOn = true
    v62.stopFlag = false

    v24.All.Text = "Stop"
    tweenService:Create(v24.All, TweenInfo.new(0.1), { BackgroundColor3 = v2.R }):Play()

    task.spawn(function()
      while v62.allOn and not v62.stopFlag do
        local v71 = 0
        local list9

        while true do
          if v71 == 1 then
            if #list9 == 0 then
              v62.allOn = false
              v24.All.Text = "Fling All"

              tweenService:Create(v24.All, TweenInfo.new(0.1), {
                BackgroundColor3 = v2.Ac,
              }):Play()

              instance36.Text = "Nobody"
              instance36.TextColor3 = v2.D

              return
            end

            for _, value34 in ipairs(list9) do
              local v72 = 0

              while true do
                if v72 == 2 then
                  if not v62.allOn or v62.stopFlag then
                    return
                  end

                  task.wait(0.5)
                  break
                end

                if v72 == 1 then
                  instance36.TextColor3 = v2.W
                  makeBodyVelocity(value34)
                  v72 = 2
                end

                if v72 == 0 then
                  if not v62.allOn or v62.stopFlag then
                    return
                  end

                  instance36.Text = "All: " .. value34.Name
                  v72 = 1
                end
              end
            end

            break
          elseif v71 == 0 then
            list9 = {}

            for _, value35 in ipairs(players:GetPlayers()) do
              if value35 ~= localPlayer and value35.Character
                and value35.Character:FindFirstChild("HumanoidRootPart") then
                do
                  local humanoid3 = value35.Character:FindFirstChildOfClass("Humanoid")

                  if humanoid3 and humanoid3.Health > 0 then
                    table.insert(list9, value35)
                  end
                end
              end
            end

            v71 = 1
          end
        end
      end
    end)
  end

  function v62.touchFling()
    local v73 = 0
    local v74

    while true do
      if v73 == 2 then
        v24.Touch.Text = "Stop"
        tweenService:Create(v24.Touch, TweenInfo.new(0.1), { BackgroundColor3 = v2.R }):Play()
        v73 = 3
      end

      if v73 == 3 then
        instance36.Text = "Touch Fling"
        instance36.TextColor3 = v2.W
        v73 = 4
      end

      if 4 == v73 then
        task.spawn(function()
          do
            local v75 = 0.1

            while v62.touchOn do
              local v76 = 0
              local instance58
              local humanoidRootPart3

              while true do
                if v76 == 0 then
                  runService.Heartbeat:Wait()
                  instance58 = getCharacter()
                  v76 = 1
                end

                if v76 == 1 then
                  humanoidRootPart3 = instance58
                    and instance58:FindFirstChild("HumanoidRootPart")

                  while v62.touchOn
                    and not (instance58 and instance58.Parent and humanoidRootPart3
                      and humanoidRootPart3.Parent) do
                    runService.Heartbeat:Wait()
                    instance58 = getCharacter()

                    humanoidRootPart3 = instance58
                      and instance58:FindFirstChild("HumanoidRootPart")
                  end

                  v76 = 2
                end

                if v76 == 2 then
                  if v62.touchOn and humanoidRootPart3 and humanoidRootPart3.Parent then
                    local velocity = humanoidRootPart3.Velocity
                    humanoidRootPart3.Velocity = velocity * 10000 + Vector3.new(0, 10000, 0)
                    runService.RenderStepped:Wait()

                    if instance58 and instance58.Parent and humanoidRootPart3
                      and humanoidRootPart3.Parent then
                      humanoidRootPart3.Velocity = velocity
                    end

                    runService.Stepped:Wait()

                    if instance58 and instance58.Parent and humanoidRootPart3
                      and humanoidRootPart3.Parent then
                      humanoidRootPart3.Velocity = velocity + Vector3.new(0, v75, 0)
                      v75 = v75 * -1
                    end
                  end

                  break
                end
              end
            end
          end
        end)

        break
      end

      if 0 == v73 then
        if v62.touchOn then
          v62.touchOn = false
          v24.Touch.Text = "Touch"
          tweenService:Create(v24.Touch, TweenInfo.new(0.1), { BackgroundColor3 = v2.Ac }):Play()

          instance36.Text = "Idle"
          instance36.TextColor3 = v2.D

          return
        end

        v74 = getHumanoidRootPart()
        v73 = 1
      end

      if v73 == 1 then
        if not v74 then
          return
        end

        v62.touchOn = true
        v73 = 2
      end
    end
  end

  function v62.follow(text15)
    local v77 = 0

    while true do
      if v77 == 2 then
        instance36.TextColor3 = v2.W

        task.spawn(function()
          while v62.followOn and v62.followTarget == text15 do
            local humanoidRootPart4 = getHumanoidRootPart()

            local humanoidRootPart5 = text15.Character
              and text15.Character:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart4 and humanoidRootPart5
              and (humanoidRootPart5.Position - humanoidRootPart4.Position).Magnitude > 5 then
              humanoidRootPart4.CFrame = CFrame.new(
                humanoidRootPart4.Position, humanoidRootPart5.Position
              ) * CFrame.new(0, 0, -3)

              pcall(function() getHumanoid():MoveTo(humanoidRootPart5.Position) end)
            end

            task.wait(0.1)
          end
        end)

        break
      end

      if 0 == v77 then
        if v62.followOn and v62.followTarget == text15 then
          local v78 = 0

          while true do
            if v78 == 1 then
              instance36.Text = "Idle"
              instance36.TextColor3 = v2.D
              v78 = 2
            end

            if v78 == 0 then
              v62.followOn = false
              v62.followTarget = nil
              v78 = 1
            end

            if v78 == 2 then
              return
            end
          end
        end

        v62.followOn = true
        v77 = 1
      end

      if v77 == 1 then
        v62.followTarget = text15
        instance36.Text = "Follow: " .. text15.Name
        v77 = 2
      end
    end
  end
end

do
  function v62.stop()
    local v79 = 0

    while true do
      if v79 == 0 then
        v62.allOn = false
        v62.stopFlag = true
        v62.touchOn = false
        v62.followOn = false

        v79 = 1
      end

      if v79 == 2 then
        v62.stopFlag = false

        instance36.Text = "Idle"
        instance36.TextColor3 = v2.D

        v24.All.Text = "Fling All"
        v79 = 3
      end

      if v79 == 3 then
        v24.Touch.Text = "Touch"

        tweenService:Create(v24.All, TweenInfo.new(0.1), { BackgroundColor3 = v2.Ac }):Play()
        tweenService:Create(v24.Touch, TweenInfo.new(0.1), { BackgroundColor3 = v2.Ac }):Play()

        break
      elseif v79 == 1 then
        v62.followTarget = nil

        pcall(function()
          local humanoidRootPart6 = getHumanoidRootPart()

          if humanoidRootPart6 then
            for _, value36 in ipairs(humanoidRootPart6:GetChildren()) do
              if value36:IsA("BodyMover") then
                value36:Destroy()
              end
            end

            humanoidRootPart6.Velocity = Vector3.zero
            humanoidRootPart6.RotVelocity = Vector3.zero
          end

          local humanoid4 = getHumanoid()

          if humanoid4 then
            humanoid4.PlatformStand = false
          end
        end)

        task.wait(0.3)
        v62.busy = false
        v79 = 2
      end
    end
  end

  v24.Stop.MouseButton1Click:Connect(function() v62.stop() end)
  v24.All.MouseButton1Click:Connect(function() v62.flingAll() end)
  v24.Touch.MouseButton1Click:Connect(function() v62.touchFling() end)

  local function makeTextButton4()
    local v80 = 0
    local lower8

    while true do
      if v80 == 1 then
        for _, value37 in ipairs(players:GetPlayers()) do
          if value37 ~= localPlayer then
            local v81 = 0
            local name2
            local displayName

            while true do
              if 0 == v81 then
                displayName = value37.DisplayName
                name2 = value37.Name
                v81 = 1
              end

              if v81 == 1 then
                if lower8 == "" or displayName:lower():find(lower8, 1, true)
                  or name2:lower():find(lower8, 1, true) then
                  local frame9
                  local v82 = 0
                  local instance59
                  local list10

                  while true do
                    if v82 == 6 then
                      for index3, value38 in ipairs(list10) do
                        local v83 = 0
                        local instance60

                        while true do
                          if 0 == v83 then
                            instance60 = Instance.new("TextButton", frame9)
                            instance60.BackgroundColor3 = v2.Ac
                            instance60.BorderSizePixel = 0

                            instance60.Position = UDim2.new(
                              1, -(#list10 - index3 + 1) * 40 + 2, 0, 3
                            )

                            v83 = 1
                          end

                          if v83 == 3 then
                            instance60.MouseButton1Click:Connect(value38[2])
                            break
                          end

                          if 2 == v83 then
                            instance60.Text = value38[1]
                            instance60.AutoButtonColor = false

                            addCorner(instance60, 4)
                            f3(instance60, v2.Ac, v2.AcH)
                            v83 = 3
                          end

                          if v83 == 1 then
                            instance60.Size = UDim2.new(0, 36, 0, 22)
                            instance60.Font = Enum.Font.GothamBold
                            instance60.TextColor3 = v2.W
                            instance60.TextSize = 9

                            v83 = 2
                          end
                        end
                      end

                      break
                    end

                    if 5 == v82 then
                      instance59.Text = displayName ~= name2 and displayName .. " @" .. name2
                        or name2

                      instance59.MouseButton1Click:Connect(function()
                        local v84 = 0

                        while true do
                          if v84 == 0 then
                            pcall(function()
                              currentCamera.CameraSubject = value37.Character:FindFirstChildOfClass("Humanoid")
                            end)

                            v84 = 1
                          end

                          if v84 == 1 then
                            instance36.Text = "Spec: " .. displayName
                            instance36.TextColor3 = v2.D
                            break
                          end
                        end
                      end)

                      v82 = 6

                      list10 = {
                        { "F", function() v62.flingOne(value37) end },
                        {
                          "TP",
                          function()
                            pcall(function()
                              local v85 = 0
                              local v86, humanoidRootPart7

                              while true do
                                if v85 == 1 then
                                  if v86 and humanoidRootPart7 then
                                    v86.CFrame = humanoidRootPart7.CFrame * CFrame.new(3, 0, 0)
                                  end

                                  break
                                elseif v85 == 0 then
                                  v86 = getHumanoidRootPart()

                                  humanoidRootPart7 = value37.Character
                                    and value37.Character:FindFirstChild("HumanoidRootPart")

                                  v85 = 1
                                end
                              end
                            end)
                          end,
                        },
                        { "Fw", function() v62.follow(value37) end },
                      }
                    end

                    if 2 == v82 then
                      instance59 = Instance.new("TextButton", frame9)
                      instance59.BackgroundTransparency = 1
                      instance59.Position = UDim2.new(0, 4, 0, 0)

                      v82 = 3
                    end

                    if v82 == 1 then
                      frame9.BorderSizePixel = 0
                      frame9.Size = UDim2.new(1, 0, 0, 28)

                      addCorner(frame9)
                      v82 = 2
                    end

                    if v82 == 0 then
                      frame9 = Instance.new("Frame")
                      frame9.Parent = parent6
                      frame9.BackgroundColor3 = v2.Bg

                      v82 = 1
                    end

                    if v82 == 4 then
                      instance59.TextSize = 10
                      instance59.TextXAlignment = Enum.TextXAlignment.Left
                      instance59.AutoButtonColor = false

                      v82 = 5
                    end

                    if v82 == 3 then
                      instance59.Size = UDim2.new(1, -134, 1, 0)
                      instance59.Font = Enum.Font.Gotham
                      instance59.TextColor3 = v2.W

                      v82 = 4
                    end
                  end
                end

                break
              end
            end
          end
        end

        break
      elseif v80 == 0 then
        for _, value39 in ipairs(parent6:GetChildren()) do
          if value39:IsA("Frame") then
            value39:Destroy()
          end
        end

        lower8 = instance38.Text:lower()
        v80 = 1
      end
    end
  end

  textButton30.MouseButton1Click:Connect(makeTextButton4)
  instance38:GetPropertyChangedSignal("Text"):Connect(makeTextButton4)
  task.defer(makeTextButton4)

  players.PlayerAdded:Connect(function()
    task.wait(1)
    makeTextButton4()
  end)

  players.PlayerRemoving:Connect(function()
    task.wait(0.5)
    makeTextButton4()
  end)

  flag10 = false
  v87 = false
end

do
  local v88 = {}
  v89 = false

  userInputService.InputBegan:Connect(function(input6, p26)
    if not p26 and input6.KeyCode then
      v88[input6.KeyCode] = true
      local name3 = input6.KeyCode.Name

      if name3 == jsonDecode2.toggleKey then
        frame4.Visible = not frame4.Visible
      end

      if jsonDecode2.flyKey ~= "" and name3 == jsonDecode2.flyKey then
        textButton2.toggle()
      end

      if jsonDecode2.noclipKey ~= "" and name3 == jsonDecode2.noclipKey then
        textButton3.toggle()
      end

      if jsonDecode2.freecamKey ~= "" and name3 == jsonDecode2.freecamKey then
        textButton6.toggle()
      end

      if jsonDecode2.godKey ~= "" and name3 == jsonDecode2.godKey then
        textButton8.toggle()
      end

      if jsonDecode2.espKey ~= "" and name3 == jsonDecode2.espKey then
        textButton13.toggle()
      end

      if jsonDecode2.touchFlingKey ~= "" and name3 == jsonDecode2.touchFlingKey then
        v62.touchFling()
      end

      if jsonDecode2.flingAllKey ~= "" and name3 == jsonDecode2.flingAllKey then
        v62.flingAll()
      end
    end
  end)

  userInputService.InputEnded:Connect(function(input7)
    if input7.KeyCode then
      v88[input7.KeyCode] = nil
    end

    if input7.UserInputType == Enum.UserInputType.MouseButton1
      or input7.UserInputType == Enum.UserInputType.Touch then
      for _, value40 in ipairs(list) do
        value40.dragging = false
      end
    end
  end)

  userInputService.InputChanged:Connect(function(input8)
    if input8.UserInputType == Enum.UserInputType.MouseMovement
      or input8.UserInputType == Enum.UserInputType.Touch then
      for _, value41 in ipairs(list) do
        if value41.dragging then
          local v90 = 0
          local clamped

          while true do
            if v90 == 1 then
              value41.val = math.floor(value41.min + clamped * (value41.max - value41.min))
              value41.label.Text = value41.name .. ": " .. value41.val
              v90 = 2
            end

            if 2 == v90 then
              if value41.cb then
                value41.cb(value41.val)
              end

              break
            elseif v90 == 0 then
              clamped = math.clamp((input8.Position.X - value41.bg.AbsolutePosition.X)
                / value41.bg.AbsoluteSize.X, 0, 1)

              value41.fill.Size = UDim2.new(clamped, 0, 1, 0)
              v90 = 1
            end
          end
        end
      end
    end
  end)

  local bodyVelocity, bodyGyro, connect2

  textButton2.on(function(p27)
    if p27 then
      local v91 = 0
      local parent9
      local v92

      while true do
        if v91 == 3 then
          bodyVelocity.P = 9000
          bodyVelocity.Parent = parent9

          bodyGyro = Instance.new("BodyGyro")
          v91 = 4
        end

        if v91 == 1 then
          flag10 = true

          if not v87 then
            textButton3.set(true)
          end

          v92.PlatformStand = true
          v91 = 2
        end

        if 2 == v91 then
          bodyVelocity = Instance.new("BodyVelocity")
          bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
          bodyVelocity.Velocity = Vector3.zero

          v91 = 3
        end

        if 0 == v91 then
          parent9 = getHumanoidRootPart()
          local v93 = not parent9
          v92 = getHumanoid()

          if v93 or not v92 then
            textButton2.set(false)
            return
          end

          v91 = 1
        end

        if 4 == v91 then
          bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
          bodyGyro.D = 200
          bodyGyro.P = 40000

          v91 = 5
        end

        if 5 == v91 then
          bodyGyro.Parent = parent9

          connect2 = runService.Heartbeat:Connect(function()
            if not flag10 then
              return
            end

            pcall(function()
              local cframe4 = currentCamera.CFrame
              local zero = Vector3.zero

              if v88[Enum.KeyCode.W] or v88[Enum.KeyCode.Z] then
                zero = zero + cframe4.LookVector
              end

              if v88[Enum.KeyCode.S] then
                zero = zero - cframe4.LookVector
              end

              if v88[Enum.KeyCode.A] or v88[Enum.KeyCode.Q] then
                zero = zero - cframe4.RightVector
              end

              if v88[Enum.KeyCode.D] then
                zero = zero + cframe4.RightVector
              end

              if v88[Enum.KeyCode.E] or v88[Enum.KeyCode.Space] then
                zero = zero + Vector3.yAxis
              end

              if v88[Enum.KeyCode.C] or v88[Enum.KeyCode.LeftShift] then
                zero = zero - Vector3.yAxis
              end

              bodyVelocity.Velocity = zero.Magnitude > 0 and zero.Unit * textLabel2.val
                or Vector3.zero

              bodyGyro.CFrame = cframe4
            end)
          end)

          break
        end
      end
    else
      local v94 = 0

      while true do
        if v94 == 2 then
          pcall(function() getHumanoid().PlatformStand = false end)

          if v87 then
            textButton3.set(false)
          end

          break
        end

        if v94 == 1 then
          pcall(function()
            if bodyVelocity then
              bodyVelocity:Destroy()
            end
          end)

          pcall(function()
            if bodyGyro then
              bodyGyro:Destroy()
            end
          end)

          v94 = 2
        end

        if v94 == 0 then
          flag10 = false

          if connect2 then
            connect2:Disconnect()
            connect2 = nil
          end

          v94 = 1
        end
      end
    end
  end)

  local connect3

  textButton3.on(function(p28)
    local v95 = 0

    while true do
      if v95 == 0 then
        v87 = p28

        if connect3 then
          connect3:Disconnect()
          connect3 = nil
        end

        v95 = 1
      end

      if v95 == 1 then
        if p28 then
          connect3 = runService.Stepped:Connect(function()
            pcall(function()
              local character6 = getCharacter()

              if not character6 then
                return
              end

              for _, value42 in ipairs(character6:GetDescendants()) do
                if value42:IsA("BasePart") then
                  value42.CanCollide = false
                end
              end
            end)
          end)
        end

        break
      end
    end
  end)

  userInputService.JumpRequest:Connect(function()
    if textButton4.get() then
      pcall(function() getHumanoid():ChangeState(Enum.HumanoidStateType.Jumping) end)
    end
  end)

  local connect4

  textButton8.on(function(p29)
    if connect4 then
      connect4:Disconnect()
      connect4 = nil
    end

    if p29 then
      connect4 = runService.Heartbeat:Connect(function()
        pcall(function()
          local humanoid5 = getHumanoid()

          if humanoid5 then
            humanoid5.Health = humanoid5.MaxHealth
          end

          local humanoidRootPart8 = getHumanoidRootPart()

          if humanoidRootPart8 then
            humanoidRootPart8.Velocity = Vector3.new(math.clamp(
              humanoidRootPart8.Velocity.X, -100, 100
            ), math.clamp(
              humanoidRootPart8.Velocity.Y, -100, 100
            ), math.clamp(
              humanoidRootPart8.Velocity.Z, -100, 100
            ))
          end
        end)
      end)
    end
  end)
end

do
  local connect5

  textButton9.on(function(p30)
    if connect5 then
      connect5:Disconnect()
      connect5 = nil
    end

    if p30 then
      connect5 = runService.Heartbeat:Connect(function()
        pcall(function()
          do
            local humanoidRootPart9 = getHumanoidRootPart()

            if humanoidRootPart9 and humanoidRootPart9.Position.Y < -50 then
              humanoidRootPart9.CFrame = CFrame.new(
                humanoidRootPart9.Position.X, 50, humanoidRootPart9.Position.Z
              )

              humanoidRootPart9.Velocity = Vector3.zero
            end
          end
        end)
      end)
    end
  end)

  local connect6

  textButton5.on(function(p31)
    if connect6 then
      connect6:Disconnect()
      connect6 = nil
    end

    pcall(function()
      local humanoidRootPart10 = getHumanoidRootPart()

      if humanoidRootPart10 then
        for _, value43 in ipairs(humanoidRootPart10:GetChildren()) do
          if value43.Name == "AVSPIN" then
            value43:Destroy()
          end
        end
      end
    end)

    if p31 then
      do
        local parent10 = getHumanoidRootPart()

        if parent10 then
          local avspin = Instance.new("BodyAngularVelocity")
          avspin.Name = "AVSPIN"
          avspin.MaxTorque = Vector3.new(0, math.huge, 0)
          avspin.AngularVelocity = Vector3.new(0, textLabel4.val, 0)
          avspin.P = 500
          avspin.Parent = parent10

          connect6 = runService.Heartbeat:Connect(function()
            pcall(function()
              do
                local avspin2 = getHumanoidRootPart()
                  and getHumanoidRootPart():FindFirstChild("AVSPIN")

                if avspin2 then
                  avspin2.AngularVelocity = Vector3.new(0, textLabel4.val, 0)
                end
              end
            end)
          end)
        end
      end
    end
  end)

  local connect7

  textButton10.on(function(p32)
    if connect7 then
      connect7:Disconnect()
      connect7 = nil
    end

    if p32 then
      connect7 = runService.Stepped:Connect(function()
        pcall(function()
          do
            local val = textLabel6.val

            for _, value44 in ipairs(players:GetPlayers()) do
              if value44 ~= localPlayer and value44.Character then
                do
                  local head2 = value44.Character:FindFirstChild("Head")

                  if head2 then
                    local v96 = 0
                    local specialMesh

                    while true do
                      if v96 == 3 then
                        if specialMesh then
                          specialMesh:Destroy()
                        end

                        break
                      end

                      if v96 == 1 then
                        head2.CanCollide = false
                        head2.Massless = true
                        v96 = 2
                      end

                      if v96 == 2 then
                        head2.Material = Enum.Material.ForceField
                        specialMesh = head2:FindFirstChildOfClass("SpecialMesh")
                        v96 = 3
                      end

                      if v96 == 0 then
                        head2.Size = Vector3.new(val, val, val)
                        head2.Transparency = 0.5
                        v96 = 1
                      end
                    end
                  end
                end
              end
            end
          end
        end)
      end)
    else
      pcall(function()
        for _, value45 in ipairs(players:GetPlayers()) do
          if value45 ~= localPlayer and value45.Character then
            do
              local head3 = value45.Character:FindFirstChild("Head")

              if head3 then
                local v97 = 0

                while true do
                  if v97 == 0 then
                    head3.Size = Vector3.new(2, 1, 1)
                    head3.Transparency = 0
                    v97 = 1
                  end

                  if v97 == 1 then
                    head3.Material = Enum.Material.Plastic
                    break
                  end
                end
              end
            end
          end
        end
      end)
    end
  end)

  local connect8

  textButton13.on(function(p33)
    if connect8 then
      connect8:Disconnect()
      connect8 = nil
    end

    local f18, f19

    if p33 then
      function f18(instance61)
        if instance61 then
          local avesp = instance61:FindFirstChild("AVESP")

          if avesp then
            avesp:Destroy()
          end

          local head4 = instance61:FindFirstChild("Head")

          if head4 then
            do
              local avespn = head4:FindFirstChild("AVESPN")

              if avespn then
                avespn:Destroy()
              end
            end
          end
        end
      end

      function f19(text16)
        pcall(function()
          if text16 == localPlayer then
            return
          end

          local character7 = text16.Character

          if not character7 then
            return
          end

          local w = v2.W

          pcall(function()
            if text16.Team and text16.TeamColor then
              w = text16.TeamColor.Color
            end
          end)

          local avesp2 = character7:FindFirstChild("AVESP")

          if not avesp2 then
            local v98 = 0

            while true do
              if v98 == 0 then
                avesp2 = Instance.new("Highlight")
                avesp2.Name = "AVESP"
                v98 = 1
              end

              if v98 == 1 then
                avesp2.FillTransparency = 0.8
                avesp2.Parent = character7
                break
              end
            end
          end

          avesp2.FillColor = w
          avesp2.OutlineColor = w

          local head5 = character7:FindFirstChild("Head")

          if not head5 then
            return
          end

          local avespn2 = head5:FindFirstChild("AVESPN")

          if not avespn2 then
            local v99 = 0
            local nameL
            local distL

            while true do
              if 6 == v99 then
                distL.Size = UDim2.new(1, 0, 0.5, 0)
                distL.Position = UDim2.new(0, 0, 0.5, 0)
                distL.Font = Enum.Font.Gotham

                v99 = 7
              end

              if v99 == 0 then
                avespn2 = Instance.new("BillboardGui")
                avespn2.Name = "AVESPN"
                avespn2.Parent = head5

                v99 = 1
              end

              if v99 == 5 then
                distL = Instance.new("TextLabel", avespn2)
                distL.Name = "DistL"
                distL.BackgroundTransparency = 1

                v99 = 6
              end

              if v99 == 8 then
                distL.TextSize = 10
                break
              end

              if v99 == 3 then
                nameL.BackgroundTransparency = 1
                nameL.Size = UDim2.new(1, 0, 0.5, 0)
                nameL.Font = Enum.Font.GothamBold

                v99 = 4
              end

              if 1 == v99 then
                avespn2.Size = UDim2.new(0, 200, 0, 30)
                avespn2.StudsOffset = Vector3.new(0, 2.5, 0)
                avespn2.AlwaysOnTop = true

                v99 = 2
              end

              if v99 == 7 then
                distL.TextColor3 = v2.D
                distL.TextStrokeTransparency = 0.5
                distL.TextStrokeColor3 = Color3.new(0, 0, 0)

                v99 = 8
              end

              if v99 == 4 then
                nameL.TextStrokeTransparency = 0.5
                nameL.TextStrokeColor3 = Color3.new(0, 0, 0)
                nameL.TextSize = 14

                v99 = 5
              end

              if v99 == 2 then
                avespn2.MaxDistance = 1000

                nameL = Instance.new("TextLabel", avespn2)
                nameL.Name = "NameL"

                v99 = 3
              end
            end
          end

          local nameL2 = avespn2:FindFirstChild("NameL")

          if nameL2 then
            nameL2.TextColor3 = w
            nameL2.Text = text16.DisplayName
          end

          if getHumanoidRootPart() and head5 then
            do
              local distL2 = avespn2:FindFirstChild("DistL")

              if distL2 then
                local rounded = math.floor((getHumanoidRootPart().Position
                  - head5.Position).Magnitude)

                local humanoid6 = character7:FindFirstChildOfClass("Humanoid")

                distL2.Text = "HP: " .. (humanoid6 and math.floor(humanoid6.Health) or 0)
                  .. " | " .. rounded .. "m"
              end
            end
          end
        end)
      end

      for _, value46 in ipairs(players:GetPlayers()) do
        if value46 ~= localPlayer then
          pcall(function()
            value46.CharacterAdded:Connect(function()
              task.wait(1)

              if textButton13.get() then
                f19(value46)
              end
            end)
          end)
        end
      end

      players.PlayerAdded:Connect(function(player)
        if player ~= localPlayer then
          task.wait(2)

          if textButton13.get() then
            f19(player)
          end

          player.CharacterAdded:Connect(function()
            task.wait(1)

            if textButton13.get() then
              f19(player)
            end
          end)
        end
      end)

      players.PlayerRemoving:Connect(function(player2)
        pcall(function() f18(player2.Character) end)
      end)

      connect8 = runService.Heartbeat:Connect(function()
        for _, value47 in ipairs(players:GetPlayers()) do
          if value47 ~= localPlayer then
            f19(value47)
          end
        end
      end)
    else
      for _, value48 in ipairs(players:GetPlayers()) do
        pcall(function()
          do
            local character8 = value48.Character

            if character8 then
              local v100 = 0

              while true do
                if v100 == 0 then
                  local avesp3 = character8:FindFirstChild("AVESP")

                  if avesp3 then
                    avesp3:Destroy()
                  end

                  v100 = 1
                end

                if 1 == v100 then
                  local head6 = character8:FindFirstChild("Head")

                  if head6 then
                    do
                      local avespn3 = head6:FindFirstChild("AVESPN")

                      if avespn3 then
                        avespn3:Destroy()
                      end
                    end
                  end

                  break
                end
              end
            end
          end
        end)
      end
    end
  end)

  local connect9, ambient

  textButton14.on(function(p34)
    if connect9 then
      connect9:Disconnect()
      connect9 = nil
    end

    if p34 then
      ambient = lighting.Ambient

      connect9 = runService.Heartbeat:Connect(function()
        pcall(function()
          local v101 = 0

          while true do
            if v101 == 1 then
              lighting.OutdoorAmbient = Color3.new(1, 1, 1)
              break
            elseif v101 == 0 then
              lighting.Ambient = Color3.new(1, 1, 1)
              lighting.Brightness = 2
              v101 = 1
            end
          end
        end)
      end)
    else
      pcall(function()
        if ambient then
          lighting.Ambient = ambient
        end

        lighting.Brightness = 1
      end)
    end
  end)

  local connect10, fogEnd

  textButton15.on(function(p35)
    if connect10 then
      connect10:Disconnect()
      connect10 = nil
    end

    if p35 then
      fogEnd = lighting.FogEnd

      connect10 = runService.Heartbeat:Connect(function()
        pcall(function() lighting.FogEnd = 1000000000 end)
      end)
    else
      pcall(function()
        if fogEnd then
          lighting.FogEnd = fogEnd
        end
      end)
    end
  end)
end

do
  local connect11

  textButton18.on(function(p36)
    if connect11 then
      connect11:Disconnect()
      connect11 = nil
    end

    if p36 then
      connect11 = runService.Heartbeat:Connect(function()
        pcall(function()
          do
            local humanoid7 = getHumanoid()

            if humanoid7 and humanoid7.WalkSpeed < 16 then
              humanoid7.WalkSpeed = v89 and textLabel3.val or 16
            end
          end
        end)
      end)
    end
  end)

  textButton17.on(function(p37)
    if p37 then
      pcall(function()
        if getconnections then
          for _, value49 in ipairs(getconnections(localPlayer.Idled)) do
            value49:Disable()
          end
        end
      end)
    end
  end)

  local connect12, v102

  textButton6.on(function(p38)
    if connect12 then
      connect12:Disconnect()
      connect12 = nil
    end

    if p38 then
      pcall(function()
        local v103 = 0
        local cframe5, v104

        while true do
          if 4 == v103 then
            if v104 then
              v104.WalkSpeed = 0
            end

            break
          end

          if v103 == 1 then
            local v105, v106
            v106, v102, v105 = cframe5:ToEulerAnglesYXZ()
            v103 = 2
          end

          if v103 == 2 then
            currentCamera.CameraType = Enum.CameraType.Scriptable
            v103 = 3
          end

          if v103 == 3 then
            userInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            v103 = 4
            v104 = getHumanoid()
          end

          if v103 == 0 then
            cframe5 = currentCamera.CFrame
            v103 = 1
          end
        end
      end)

      connect12 = runService.RenderStepped:Connect(function(delta) end)
    else
      pcall(function()
        local v107 = 0
        local v108

        while true do
          if v107 == 1 then
            currentCamera.CameraSubject = getCharacter():FindFirstChildOfClass("Humanoid")
            v108 = getHumanoid()
            v107 = 2
          end

          if 2 == v107 then
            if v108 then
              v108.WalkSpeed = v89 and textLabel3.val or 16
            end

            break
          elseif v107 == 0 then
            currentCamera.CameraType = Enum.CameraType.Custom
            userInputService.MouseBehavior = Enum.MouseBehavior.Default
            v107 = 1
          end
        end
      end)
    end
  end)

  local v109 = 0
  local instance62

  local function f20()
    local v110 = 0
    local v111, v112, v113, getMouseLocation

    while true do
      if v110 == 3 then
        if v3.tgtN then
          for _, value50 in ipairs(workspaceService:GetChildren()) do
            pcall(function()
              if value50:IsA("Model") and value50 ~= getCharacter()
                and not players:GetPlayerFromCharacter(value50) then
                do
                  local humanoid8 = value50:FindFirstChildOfClass("Humanoid")

                  if humanoid8 and humanoid8.Health > 0 then
                    do
                      local head7 = value50:FindFirstChild("Head")
                        or value50:FindFirstChild("HumanoidRootPart")

                      if head7 then
                        do
                          local screenPoint, onScreen = currentCamera:WorldToViewportPoint(head7.Position)

                          if onScreen then
                            local magnitude = (Vector2.new(
                              screenPoint.X, screenPoint.Y
                            ) - getMouseLocation).Magnitude

                            if magnitude < v113 then
                              local v114 = 0

                              while true do
                                if v114 == 0 then
                                  if v3.wall
                                    and not f2(currentCamera.CFrame.Position, head7.Position) then
                                    return
                                  end

                                  v114 = 1
                                  v112 = head7
                                end

                                if v114 == 1 then
                                  v113 = magnitude
                                  break
                                end
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
              end
            end)
          end
        end

        v110 = 4
        instance62 = v112
      end

      if 2 == v110 then
        getMouseLocation = userInputService:GetMouseLocation()

        if v3.tgtP then
          for _, value51 in ipairs(players:GetPlayers()) do
            if value51 ~= localPlayer and value51.Character then
              if not (v3.team and value51.Team and value51.Team == localPlayer.Team) then
                pcall(function()
                  local humanoid9 = value51.Character:FindFirstChildOfClass("Humanoid")

                  if not humanoid9 or humanoid9.Health <= 0 then
                    return
                  end

                  local head8 = value51.Character:FindFirstChild("Head")

                  if not head8 then
                    return
                  end

                  local screenPoint2, onScreen2 = currentCamera:WorldToViewportPoint(head8.Position)

                  if not onScreen2 then
                    return
                  end

                  local magnitude2 = (Vector2.new(screenPoint2.X, screenPoint2.Y)
                    - getMouseLocation).Magnitude

                  if magnitude2 < v113 then
                    local v115 = 0

                    while true do
                      if v115 == 1 then
                        v113 = magnitude2
                        break
                      elseif v115 == 0 then
                        if v3.wall and not f2(currentCamera.CFrame.Position, head8.Position) then
                          return
                        end

                        v115 = 1
                        v112 = head8
                      end
                    end
                  end
                end)
              end
            end
          end
        end

        v110 = 3
      end

      if v110 == 4 then
        return v112
      end

      if v110 == 0 then
        v111 = tick()

        if v111 - v109 < 0.05 and instance62 and instance62.Parent then
          return instance62
        end

        v110 = 1
      end

      if v110 == 1 then
        v109 = v111
        local fov = v3.fov
        v112 = nil
        v110 = 2
        v113 = fov
      end
    end
  end

  runService.RenderStepped:Connect(function()
    if circle then
      pcall(function()
        local getMouseLocation2 = userInputService:GetMouseLocation()
        circle.Visible = v3.showFov and v3.on

        if circle.Visible then
          circle.Position = Vector2.new(getMouseLocation2.X, getMouseLocation2.Y)
          circle.Radius = v3.fov
        end
      end)
    end

    if v3.on then
      pcall(function()
        if userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
          do
            local instance63 = f20()

            if instance63 and instance63.Parent then
              local v116 = 0
              local position10

              while true do
                if v116 == 0 then
                  position10 = instance63.Position

                  if v3.pred then
                    do
                      local assemblyLinearVelocity = instance63.AssemblyLinearVelocity

                      if assemblyLinearVelocity then
                        position10 = position10 + assemblyLinearVelocity * v3.predV
                      end
                    end
                  end

                  v116 = 1
                end

                if v116 == 1 then
                  if v3.smooth then
                    currentCamera.CFrame = currentCamera.CFrame:Lerp(CFrame.new(
                      currentCamera.CFrame.Position, position10
                    ), v3.smoothV)
                  else
                    currentCamera.CFrame = CFrame.new(currentCamera.CFrame.Position, position10)
                  end

                  break
                end
              end
            end
          end
        end
      end)
    end
  end)

  local v117 = false

  textButton27.on(function(p39)
    v117 = p39

    if p39 then
      task.spawn(function()
        local v118 = 0
        local virtualInputManager2

        while true do
          if v118 == 2 then
            local v119 = virtualInputManager2 ~= nil

            while v117 do
              local isMouseButtonPressed = true

              if textButton28.get() then
                isMouseButtonPressed = userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
              end

              if isMouseButtonPressed then
                local x = getMouse.X
                local y = getMouse.Y
                local v120 = textButton29.get() and 1 or 0

                if v119 then
                  local v121 = 0

                  while true do
                    if v121 == 0 then
                      pcall(function()
                        virtualInputManager2:SendMouseButtonEvent(x, y, v120, true, game, 0)
                      end)

                      task.wait(0.016)
                      v121 = 1
                    end

                    if v121 == 1 then
                      pcall(function()
                        virtualInputManager2:SendMouseButtonEvent(x, y, v120, false, game, 0)
                      end)

                      break
                    end
                  end
                else
                  pcall(function()
                    if mouse1click then
                      mouse1click()
                    end
                  end)
                end
              end

              local highest = 1 / math.max(textLabel10.val, 1)
              local v122 = textLabel11.val / 100

              if v122 > 0 then
                do
                  local v123 = highest + (math.random() - 0.5) * 2 * highest * v122
                  highest = math.max(v123, 0.01)
                end
              end

              task.wait(highest)
            end

            break
          end

          if v118 == 1 then
            if not virtualInputManager2 then
              pcall(function() virtualInputManager2 = game:FindService("VirtualInputManager") end)
            end

            if not virtualInputManager2 then
              pcall(function()
                if cloneref then
                  virtualInputManager2 = cloneref(virtualInputManager)
                end
              end)
            end

            v118 = 2
          end

          if v118 == 0 then
            virtualInputManager2 = nil
            v118 = 1
          end
        end
      end)
    end
  end)

  function textLabel3.cb(p40)
    v89 = p40 ~= 16
  end
end

function textLabel5.cb(p41)
end

runService.Heartbeat:Connect(function()
  pcall(function()
    do
      local humanoid10 = getHumanoid()

      if humanoid10 and not textButton6.get() then
        if v89 then
          humanoid10.WalkSpeed = textLabel3.val
        end
      end
    end
  end)
end)

localPlayer.CharacterAdded:Connect(function()
  local v124 = 0

  while true do
    if v124 == 2 then
      v62.stop()
      task.wait(2)
      v124 = 3
    end

    if v124 == 1 then
      if textButton6.get() then
        textButton6.set(false)
      end

      if textButton5.get() then
        textButton5.set(false)
      end

      v124 = 2
    end

    if v124 == 0 then
      if flag10 then
        textButton2.set(false)
      end

      if v87 then
        textButton3.set(false)
      end

      v124 = 1
    end

    if v124 == 3 then
      v62.busy = false
      break
    end
  end
end)

f5("Move")

starterGui:SetCore("SendNotification", {
  Title = "Avocat Hub",
  Text = "V1.0 loaded",
  Duration = 3,
})

-- https://leakd.fr
