const rl = @import("raylib");

const Pos = struct {
    x: i32,
    y: i32,
};

pub fn main() anyerror!void {
    const screenWidth = 800;
    const screenHeight = 450;

    rl.initWindow(screenWidth, screenHeight, "raylib-zig [core] example - basic window");
    defer rl.closeWindow();

    rl.setTargetFPS(60);

    var pos: Pos = .{ .x = 200, .y = 200 };
    while (!rl.windowShouldClose()) {
        rl.clearBackground(.black);
        rl.beginDrawing();
        defer rl.endDrawing();

        if (rl.isKeyDown(.w)) {
            pos.y -= 2;
        }
        if (rl.isKeyDown(.a)) {
            pos.x -= 2;
        }
        if (rl.isKeyDown(.s)) {
            pos.y += 2;
        }
        if (rl.isKeyDown(.d)) {
            pos.x += 2;
        }

        rl.drawRectangle(pos.x, pos.y, 20, 20, .light_gray);
    }
}
