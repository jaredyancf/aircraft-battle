package game;

import openfl.display.Sprite;

class Plane extends Sprite {


    var bullets:Array<Bullet> = [];
    public function new() {
        super();

        this.graphics.beginFill(0xFF0000);
        this.graphics.drawRect(0, 0, 50, 50);
        this.graphics.endFill();
    }

    public  function onFrame() {
        this.sendBullet();
    }


    public function sendBullet() {
        var bullet:Bullet = new Bullet();
       // bullet.x = this.x;
       // bullet.y = this.y;
        this.parent.addChild(bullet);
        bullet.x = this.x;
        bullet.y = this.y;
    }
}