package game;

import openfl.display.Sprite;

class Bullet  extends  Sprite{
    public function new() {
        super();

        this.graphics.beginFill(0xf3eb0f);
        this.graphics.drawRect(-5, -20, 10, 40);
        this.graphics.endFill();
    }
}