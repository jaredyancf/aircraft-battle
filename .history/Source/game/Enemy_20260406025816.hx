package game;



import openfl.display.Sprite;

class Enemy extends Sprite {
    public function new() {
        super();
        this.graphics.beginFill(0xFF070707);
        this.graphics.drawCircle(0, 0, 10, 10);
        this.graphics.endFill();
    }
}