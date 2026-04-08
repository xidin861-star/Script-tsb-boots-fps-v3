-- 🔻 FLOATING BUTTON UI 🔻
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "FloatingHub"
gui.ResetOnSpawn = false

-- 🔘 ปุ่มวงกลม
local openBtn = Instance.new("TextButton", gui)
openBtn.Size = UDim2.new(0,60,0,60)
openBtn.Position = UDim2.new(0,20,0.5,-30)
openBtn.BackgroundColor3 = Color3.fromRGB(0,170,255)
openBtn.Text = ""
openBtn.AutoButtonColor = true
openBtn.Draggable = true
Instance.new("UICorner", openBtn).CornerRadius = UDim.new(1,0)

-- ✨ เงานิดๆ
local stroke = Instance.new("UIStroke", openBtn)
stroke.Thickness = 2
stroke.Color = Color3.fromRGB(255,255,255)

-- 📦 เฟรมสคริปจริง
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,300,0,200)
main.Position = UDim2.new(0.5,-150,0.5,-100)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)
main.Visible = false
main.Active = true
main.Draggable = true
Instance.new("UICorner", main)

-- ❌ ปุ่มปิด
local close = Instance.new("TextButton", main)
close.Size = UDim2.new(0,30,0,30)
close.Position = UDim2.new(1,-35,0,5)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(255,80,80)
close.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", close)

-- 🧠 สถานะ
local opened = false

-- 🔘 กดวงกลม → เปิด UI + โหลดสคริปจริง
openBtn.MouseButton1Click:Connect(function()
	if not opened then
		opened = true
		main.Visible = true
		openBtn.Visible = false

		-- 🔥 โหลดสคริปจริงของมึง
		loadstring(game:HttpGet("https://raw.githubusercontent.com/xidin861-star/All-one-script-tsb-fps/main/Script.lua"))()
	end
end)

-- ❌ กดปิด → กลับเป็นวงกลม
close.MouseButton1Click:Connect(function()
	main.Visible = false
	openBtn.Visible = true
end)
