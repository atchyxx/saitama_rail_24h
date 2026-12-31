// アプリのアイコンを描く   swift icon.swift <府県> <出力png> [full]
import Cocoa
let key = CommandLine.arguments[1]
let r = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: 1024, pixelsHigh: 1024, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: r)
func c(_ h: Int) -> NSColor { NSColor(red: CGFloat(h >> 16 & 255) / 255, green: CGFloat(h >> 8 & 255) / 255, blue: CGFloat(h & 255) / 255, alpha: 1) }
let full = CommandLine.arguments.count > 3   // 余白と角丸のない版（スマホ用）
if full { let t = NSAffineTransform(); t.scale(by: 1024.0 / 824); t.translateX(by: -100, yBy: -100); t.concat() }
let frame = NSRect(x: 100, y: 100, width: 824, height: 824)
let box = full ? NSBezierPath(rect: frame) : NSBezierPath(roundedRect: frame, xRadius: 185, yRadius: 185)
let sky: [String: (Int, Int)] = ["ibaraki": (0x2F8FCB, 0xBFE6F5), "gunma": (0xE58A4E, 0xFBE3B8), "saitama": (0x4B78C9, 0xCFE0FA), "osaka": (0x2F9FB0, 0xCDF0EC), "kyoto": (0x7A4FA3, 0xF6C9C0)]
NSGradient(starting: c(sky[key]!.0), ending: c(sky[key]!.1))!.draw(in: box, angle: -90); box.addClip()
func poly(_ p: [(Double, Double)], _ h: Int) { let b = NSBezierPath(); b.move(to: NSPoint(x: p[0].0, y: p[0].1)); for q in p.dropFirst() { b.line(to: NSPoint(x: q.0, y: q.1)) }; b.close(); b.lineJoinStyle = .round; b.lineWidth = 10; c(h).setFill(); c(h).setStroke(); b.fill(); b.stroke() }
func rect(_ x: Double, _ y: Double, _ w: Double, _ h: Double, _ col: Int, _ rad: Double = 0) { c(col).setFill(); NSBezierPath(roundedRect: NSRect(x: x, y: y, width: w, height: h), xRadius: rad, yRadius: rad).fill() }
func oval(_ x: Double, _ y: Double, _ w: Double, _ h: Double, _ col: Int) { c(col).setFill(); NSBezierPath(ovalIn: NSRect(x: x, y: y, width: w, height: h)).fill() }
func roof(_ y: Double, _ half: Double, _ top: Double, _ h: Double, _ col: Int) { poly([(512 - half, y), (512 + half, y), (512 + top, y + h), (512 - top, y + h)], col) }
switch key {
case "ibaraki":   // 筑波山と海
  poly([(60, 430), (330, 720), (420, 640), (520, 760), (640, 640), (900, 430)], 0x3C7D5C)
  rect(60, 60, 920, 400, 0x1F6FA8); for (x, y) in [(150.0, 420.0), (700.0, 415.0)] { rect(x, y, 170, 14, 0xDDF3FB, 7) }
case "gunma":   // 山なみとだるま
  poly([(40, 430), (240, 690), (330, 610), (460, 770), (590, 620), (740, 710), (1000, 430)], 0x6B5B95)
  poly([(415, 715), (460, 770), (507, 715), (470, 738), (450, 700)], 0xFFFFFF)
  rect(60, 60, 920, 390, 0x3F8A55)
  oval(690, 380, 190, 200, 0xD8262C); oval(716, 420, 138, 104, 0xFFF3DF); oval(738, 456, 34, 34, 0x1B1B1B); oval(798, 456, 34, 34, 0x1B1B1B)
case "saitama":   // 川越の時の鐘
  rect(60, 60, 920, 370, 0x4E9A5B)
  poly([(400, 420), (624, 420), (592, 700), (432, 700)], 0x7A4B2E); rect(440, 560, 144, 16, 0x4A2C1A); rect(425, 480, 174, 16, 0x4A2C1A)
  roof(700, 150, 96, 34, 0x3A3F4B); rect(436, 734, 152, 62, 0x4A2C1A); oval(486, 738, 52, 54, 0xE8B84A); roof(796, 150, 24, 80, 0x3A3F4B)
case "osaka":   // 大阪城
  poly([(230, 400), (794, 400), (740, 520), (284, 520)], 0x8C93A0); rect(60, 60, 920, 350, 0x4B9A63)
  for (y, w, h) in [(520.0, 190.0, 60.0), (620.0, 145.0, 54.0), (712.0, 100.0, 50.0)] { rect(512 - w, y, 2 * w, h, 0xFBFBF6); for k in 0..<4 { rect(512 - w + 2 * w * (Double(k) + 0.5) / 4 - 13, y + 14, 26, 26, 0x2B3440) }; roof(y + h, w + 44, w - 36, 42, 0x2F8F7B) }
  poly([(440, 800), (584, 800), (512, 862)], 0x2F8F7B); rect(434, 800, 156, 10, 0xE8B84A)
default:   // 五重塔と山
  poly([(40, 430), (260, 610), (430, 520), (700, 640), (1000, 430)], 0x5B4B8A); rect(60, 60, 920, 380, 0x3E7A56)
  var y = 440.0
  for k in 0..<5 { let w = 92.0 - 8 * Double(k); rect(512 - w, y, 2 * w, 40, 0x8E3B2E); roof(y + 40, w + 72, w - 14, 26, 0x2C2A38); y += 68 }
  rect(505, y, 14, 88, 0xE8B84A)
}
let col: [String: Int] = ["ibaraki": 0x1E88E5, "gunma": 0xF28C28, "saitama": 0xE4572E, "osaka": 0xE5353F, "kyoto": 0x7C3AA0]
rect(60, 60, 920, 116, 0x26313F); rect(60, 160, 920, 20, 0xAEB9C6)          // 線路
rect(170, 196, 684, 250, 0xF7F9FC, 46); rect(170, 262, 684, 46, col[key]!)   // 電車
rect(204, 330, 90, 80, 0x16202E, 14); rect(730, 330, 90, 80, 0x16202E, 14)
for x in [322.0, 526.0] { rect(x, 330, 176, 80, 0x16202E, 14) }
for x in [250.0, 640.0] { oval(x, 152, 62, 62, 0x111820); oval(x + 80, 152, 62, 62, 0x111820) }
try! r.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[2]))
