package game;

import openfl.display.Sprite;

class Plane extends Sprite {
    public function new() {
        super();

        this.graphics.beginFill(0xFF0000);
        this.graphics.drawRect(0, 0, 100, 100);
        this.graphics.endFill();
    }
}