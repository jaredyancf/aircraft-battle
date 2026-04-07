package game;

import openfl.display.Sprite;

class Bullet  extends  Sprite{

    var speed:Int = 6;
    public function new() {
        super();

        this.graphics.beginFill(0xffffee03);
        this.graphics.drawRect(-5, -20, 10, 40);
        this.graphics.endFill();
    }

    public function onFrame() {
        this.y -=  speed;
    }
}