package game;

import openfl.display.Sprite;

class Bullet  extends  Sprite{
    public function new() {
        super();

        this.graphics.beginFill(0xff0000);
        this.graphics.drawRect(-5, -20, 10, 40);
        this.graphics.endFill();
    }
}