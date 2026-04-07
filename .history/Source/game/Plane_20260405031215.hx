package game;

import openfl.display.Sprite;

class Plane extends Sprite {
    var  delay:Int = 0;

    var bullets:Array<Bullet> = [];
    public function new() {
        super();

        this.graphics.beginFill(0xFF0000);
        this.graphics.drawRect(0, 0, 50, 50);
        this.graphics.endFill();
    }

    public  function onFrame() {

        if (delay <=0) {
			this.sendBullet();
            delay--;
            return;
        }
       
        for (bullet in bullets) {
            bullet.onFrame();
        }
    }


    public function sendBullet() {
        var bullet:Bullet = new Bullet();
  
        this.parent.addChild(bullet);
        bullet.x = this.x+25;
        bullet.y = this.y;

        bullets.push(bullet);
    }
}